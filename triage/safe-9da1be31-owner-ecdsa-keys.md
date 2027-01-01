---
id: safe-9da1be31-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9da1be317f399f891a7ca5077a3e3041617a40f0#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4379047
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
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  fn: "getOwners()(address[])"
  is: ["0x4a21e7462fa31a3943227270937472b5bead909d", "0x664ae8ff4d42c19ee477cc145f7eb0128f6d69cf", "0x7be1d93394d462edb4964600692e01d81db581e3", "0x6905de4998376a434172bf4e854b62f609e4d391", "0x6e7ecc923e06a676c60c149c908cb36b27402eba", "0xbf735bf2566893192caca386dffe7cbb27300b77"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4a21e7462fa31a3943227270937472b5bead909d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x664ae8ff4d42c19ee477cc145f7eb0128f6d69cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7be1d93394d462edb4964600692e01d81db581e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6905de4998376a434172bf4e854b62f609e4d391"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6e7ecc923e06a676c60c149c908cb36b27402eba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xbf735bf2566893192caca386dffe7cbb27300b77"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9da1be317f399f891a7ca5077a3e3041617a40f0"]
  is: 4383386350000
  says: "the Safe holds 4,383,386 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003fc962fb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145337499d63f32041aac0912c9ad881f03c3bd57f478f56c7c4632d5786ab97e4031d40ad73d4e01f9a09fbf0148c8ac8149828ddf68f59926315bea4a80dc999d1b07939bb0d42f459cc013466ed8071c3853f2c77a51c82538ed12ae2eeb6955b053f1fb1181f2afde1c1c2675db412cd8da416207a4276eebd44df4ddc94311581c459f17e2a9b3940f5dcae117eb49656733933f570cbf3202b8d22f3e24927a732a3d5843f4b01ff8068096ecb2ca884f5b12b851e0d3369810fc7ced86898b6e1b1323e8f0dde2e67bea9b1f619c78c12626947373c64d76f604c237a39c3297bd467a5e942c8ce6d26b7c66bb34e3b4b981fda6f1114f18c2e21a30478156b48c1b22453aec51f629b6c9d9c43b37addda56957f137de789b23f7b81d73bda7ba0a6044dba21a6dbca40614eae7c215dbbf12f6ac375d6e82f19c8b047a51b4007a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9da1be317f399f891a7ca5077a3e3041617a40f0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003fc962fb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145337499d63f32041aac0912c9ad881f03c3bd57f478f56c7c4632d5786ab97e4031d40ad73d4e01f9a09fbf0148c8ac8149828ddf68f59926315bea4a80dc999d1b07939bb0d42f459cc013466ed8071c3853f2c77a51c82538ed12ae2eeb6955b053f1fb1181f2afde1c1c2675db412cd8da416207a4276eebd44df4ddc94311581c459f17e2a9b3940f5dcae117eb49656733933f570cbf3202b8d22f3e24927a732a3d5843f4b01ff8068096ecb2ca884f5b12b851e0d3369810fc7ced86898b6e1b1323e8f0dde2e67bea9b1f619c78c12626947373c64d76f604c237a39c3297bd467a5e942c8ce6d26b7c66bb34e3b4b981fda6f1114f18c2e21a30478156b48c1b22453aec51f629b6c9d9c43b37addda56957f137de789b23f7b81d73bda7ba0a6044dba21a6dbca40614eae7c215dbbf12f6ac375d6e82f19c8b047a51b4007a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003fc962fb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145337499d63f32041aac0912c9ad881f03c3bd57f478f56c7c4632d5786ab97e4031d40ad73d4e01f9a09fbf0148c8ac8149828ddf68f59926315bea4a80dc999d1b07939bb0d42f459cc013466ed8071c3853f2c77a51c82538ed12ae2eeb6955b053f1fb1181f2afde1c1c2675db412cd8da416207a4276eebd44df4ddc94311581c459f17e2a9b3940f5dcae117eb49656733933f570cbf3202b8d22f3e24927a732a3d5843f4b01ff8068096ecb2ca884f5b12b851e0d3369810fc7ced86898b6e1b1323e8f0dde2e67bea9b1f619c78c12626947373c64d76f604c237a39c3297bd467a5e942c8ce6d26b7c66bb34e3b4b981fda6f1114f18c2e21a30478156b48c1b22453aec51f629b6c9d9c43b37addda56957f137de789b23f7b81d73bda7ba0a6044dba21a6dbca40614eae7c215dbbf12f6ac375d6e82f19c8b047a51b4007a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9da1be317f399f891a7ca5077a3e3041617a40f0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a21e7462fa31a3943227270937472b5bead909d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9da1be317f399f891a7ca5077a3e3041617a40f0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a21e7462fa31a3943227270937472b5bead909d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that five of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 4,383,386 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9da1be317f399f891a7ca5077a3e3041617a40f0#readProxyContract) needs five of its six owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x9da1be317f399f891a7ca5077a3e3041617a40f0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- Sourcify for 0x9da1be317f399f891a7ca5077a3e3041617a40f0: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $4,379,047
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $4.4M; $4.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x7f3e0029 ($3.1M), 0xf9b5adbe ($655k), 0x92e6f7ad ($373k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
