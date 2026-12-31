---
id: safeproxy-62e0c874-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62e0c8742641c5fddf0574b36f7fd648b7669c12#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10464514
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  fn: "getOwners()(address[])"
  is: ["0x935220f48acd915666bc5361417e43decb6429f6", "0xba9add8aba681b79423fbc184be607fc6389c4e8", "0xe3702a363ad13ece5c0d1811c2f9f1519cf95c39", "0xd4aa6a8abf856b261fd74f2323d8c38213796761", "0xbcc551f0fca34c1294d681b03b835b16c0cfb2e4", "0x636ef29acd2094325448eb7fc31ee76e1e83cace", "0xba8db751030aee5606d5490371dcf0ebddc6aeb9", "0x960bd7bb9df3a680ae6e9353abea053e7ae25e77", "0x8dfa101584fcfebdfb6e4a0bc504a20a35080054"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x935220f48acd915666bc5361417e43decb6429f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xba9add8aba681b79423fbc184be607fc6389c4e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe3702a363ad13ece5c0d1811c2f9f1519cf95c39"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd4aa6a8abf856b261fd74f2323d8c38213796761"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbcc551f0fca34c1294d681b03b835b16c0cfb2e4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x636ef29acd2094325448eb7fc31ee76e1e83cace"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xba8db751030aee5606d5490371dcf0ebddc6aeb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x960bd7bb9df3a680ae6e9353abea053e7ae25e77"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x8dfa101584fcfebdfb6e4a0bc504a20a35080054"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x62e0c8742641c5fddf0574b36f7fd648b7669c12"]
  is: 10474883970734
  says: "the Safe holds 10,474,884 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000986dfbcf6ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea1e4f1fe2f82b7dc8ab1c6f31ab11604e10e48021a8a9a1bc6f705c51c4bac35aaf8a80e7b84e8c4f380f73ebd654b33570f04f140551b492fcc822ab5386ae1c3789b4d18fb2d132fb02f91ce0c8373f4f031598496aed9240bb18620ec663424ab3791ce39ea5d92a4fddb8f932cfde5e08fea44ac482d6074a94d21917530a1c7cc7ebfed9833e8aa0e7f847d13b6ba531f129f5b029c2c1d88627773f3d71d0680c9b1c2cae8038423aae9a5fb6f83025c4c412b29056b684bb84feb8fa0d011cca739361e4405ad000d6b274af72db42a4656855524b1ed805efbb1375cd640677e4ec9df704f79a513ad7e4fbef775b0d538bc46bab0acfc4a874f667b2ffa71b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x62e0c8742641c5fddf0574b36f7fd648b7669c12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000986dfbcf6ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea1e4f1fe2f82b7dc8ab1c6f31ab11604e10e48021a8a9a1bc6f705c51c4bac35aaf8a80e7b84e8c4f380f73ebd654b33570f04f140551b492fcc822ab5386ae1c3789b4d18fb2d132fb02f91ce0c8373f4f031598496aed9240bb18620ec663424ab3791ce39ea5d92a4fddb8f932cfde5e08fea44ac482d6074a94d21917530a1c7cc7ebfed9833e8aa0e7f847d13b6ba531f129f5b029c2c1d88627773f3d71d0680c9b1c2cae8038423aae9a5fb6f83025c4c412b29056b684bb84feb8fa0d011cca739361e4405ad000d6b274af72db42a4656855524b1ed805efbb1375cd640677e4ec9df704f79a513ad7e4fbef775b0d538bc46bab0acfc4a874f667b2ffa71b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000986dfbcf6ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea1e4f1fe2f82b7dc8ab1c6f31ab11604e10e48021a8a9a1bc6f705c51c4bac35aaf8a80e7b84e8c4f380f73ebd654b33570f04f140551b492fcc822ab5386ae1c3789b4d18fb2d132fb02f91ce0c8373f4f031598496aed9240bb18620ec663424ab3791ce39ea5d92a4fddb8f932cfde5e08fea44ac482d6074a94d21917530a1c7cc7ebfed9833e8aa0e7f847d13b6ba531f129f5b029c2c1d88627773f3d71d0680c9b1c2cae8038423aae9a5fb6f83025c4c412b29056b684bb84feb8fa0d011cca739361e4405ad000d6b274af72db42a4656855524b1ed805efbb1375cd640677e4ec9df704f79a513ad7e4fbef775b0d538bc46bab0acfc4a874f667b2ffa71b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x62e0c8742641c5fddf0574b36f7fd648b7669c12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000935220f48acd915666bc5361417e43decb6429f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x62e0c8742641c5fddf0574b36f7fd648b7669c12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000935220f48acd915666bc5361417e43decb6429f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 10,474,884 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x62e0c8742641c5fddf0574b36f7fd648b7669c12#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x62e0c8742641c5fddf0574b36f7fd648b7669c12) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x62e0c8742641c5fddf0574b36f7fd648b7669c12: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 1 priced token = $10,464,514
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $10,464,514.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $11.2M, the largest 0x583230f8 with $11.2M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
