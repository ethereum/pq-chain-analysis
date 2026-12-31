---
id: safeproxy-b0e0cda7-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 79920809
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
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x281cdcba7efaf9ee6583f4e5727c0deeff735856", "0x13c26c96d12d31c8e050e77594ddc854bf0a3e20", "0x95a187ddc45cfb5a0bc2451f3fe1685d5ffcc93c", "0x4c927a13d5ec4d8851bc8cb006205beddb8ed849", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc9180ff81675b86a73a02e61233e6145658f4488"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x281cdcba7efaf9ee6583f4e5727c0deeff735856"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x13c26c96d12d31c8e050e77594ddc854bf0a3e20"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x95a187ddc45cfb5a0bc2451f3fe1685d5ffcc93c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4c927a13d5ec4d8851bc8cb006205beddb8ed849"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x84fd60540cab330011812cb5e342a6db45095fa1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x859003b39a165bb775b04657826c397ad84fe208"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"]
  is: 80000008906000
  says: "the Safe holds 80,000,009 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000048c2741ce51000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014518632b8f2c63e21c21b9650f373cf347fb9fa204b4af95ab18ffebc557d9b1a22ba65dfdbecd917737853dc8105db3a55ba0f6626da0cb43fba25fb34c4e6c1b1b86a10c97e6ef74d9c763685b1e382eb99fd811b8c529723e99381cff260ad04e26e02a41a7117306fbf304bea1d93d48b205fe64d4cac983816ac3ea7185a7c91b34dfe4f7659c1184562ff739b9ce368b3b9512f4bf0d61c66de1d1f92d2dab89364855219d918bb5552b2018902151dc1fc5d3aac9951fa67c283950f9fd95bb1b02d84a19fa0ea5c507d5955a6103f60dd276140739b04c1c7625937c8479f5b824f4e4aede96bc1c85437b3b0df7387541f77615fa45b4e52187ee7bd54a98701c0bf60500c460e573720bbf4a4c1f190a960dd4ac112ab133fd038070dc0428207b2a7bce5efb7b5b691892264e735f42266e2fa9b4f997ab9700a05d0bd4ed011c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9":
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
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000048c2741ce51000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014518632b8f2c63e21c21b9650f373cf347fb9fa204b4af95ab18ffebc557d9b1a22ba65dfdbecd917737853dc8105db3a55ba0f6626da0cb43fba25fb34c4e6c1b1b86a10c97e6ef74d9c763685b1e382eb99fd811b8c529723e99381cff260ad04e26e02a41a7117306fbf304bea1d93d48b205fe64d4cac983816ac3ea7185a7c91b34dfe4f7659c1184562ff739b9ce368b3b9512f4bf0d61c66de1d1f92d2dab89364855219d918bb5552b2018902151dc1fc5d3aac9951fa67c283950f9fd95bb1b02d84a19fa0ea5c507d5955a6103f60dd276140739b04c1c7625937c8479f5b824f4e4aede96bc1c85437b3b0df7387541f77615fa45b4e52187ee7bd54a98701c0bf60500c460e573720bbf4a4c1f190a960dd4ac112ab133fd038070dc0428207b2a7bce5efb7b5b691892264e735f42266e2fa9b4f997ab9700a05d0bd4ed011c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000048c2741ce51000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014518632b8f2c63e21c21b9650f373cf347fb9fa204b4af95ab18ffebc557d9b1a22ba65dfdbecd917737853dc8105db3a55ba0f6626da0cb43fba25fb34c4e6c1b1b86a10c97e6ef74d9c763685b1e382eb99fd811b8c529723e99381cff260ad04e26e02a41a7117306fbf304bea1d93d48b205fe64d4cac983816ac3ea7185a7c91b34dfe4f7659c1184562ff739b9ce368b3b9512f4bf0d61c66de1d1f92d2dab89364855219d918bb5552b2018902151dc1fc5d3aac9951fa67c283950f9fd95bb1b02d84a19fa0ea5c507d5955a6103f60dd276140739b04c1c7625937c8479f5b824f4e4aede96bc1c85437b3b0df7387541f77615fa45b4e52187ee7bd54a98701c0bf60500c460e573720bbf4a4c1f190a960dd4ac112ab133fd038070dc0428207b2a7bce5efb7b5b691892264e735f42266e2fa9b4f997ab9700a05d0bd4ed011c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9180ff81675b86a73a02e61233e6145658f4488000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9180ff81675b86a73a02e61233e6145658f4488000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that five of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 80,000,009 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9#readProxyContract) needs five of its eight owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb0e0cda794cf6215b229dc6d2f9958ea7ad270d9: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 1 priced token = $79,920,809
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $79,920,809.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $79.9M, the largest 0xd67f25ef with $79.9M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
