---
id: safe-2d994f6b-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1098466
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  fn: "getOwners()(address[])"
  is: ["0x6a735510c0bca67b36af0ca05e381778fb699657", "0xc706a269a72e9498c1544414ecf6a81edbbf1d0f", "0xa2bf1b0a7e079767b4701b5a1d9d5700eb42d1d1", "0x0459f41c5f09bf678d9c07331894de31d8c22255", "0x3645c29fce2bc5fa852c331aefe03a2dd240c843", "0xbb7752790b08154836dd8fd2b531d564f4c3f276", "0x96855185279b526d7ad7e4a21b3f8d4f8ca859da"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6a735510c0bca67b36af0ca05e381778fb699657"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc706a269a72e9498c1544414ecf6a81edbbf1d0f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa2bf1b0a7e079767b4701b5a1d9d5700eb42d1d1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0459f41c5f09bf678d9c07331894de31d8c22255"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3645c29fce2bc5fa852c331aefe03a2dd240c843"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xbb7752790b08154836dd8fd2b531d564f4c3f276"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x96855185279b526d7ad7e4a21b3f8d4f8ca859da"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"]
  is: 241296922920084130126527
  says: "the Safe holds 241,297 UNI"
  for: [what, evidence-3]
- id: taken
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000003318bb7eb5ed5ae65abf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104904f12edfa5d4181b61571a4684ae6e35f9a6beb91edc2223afed53cf342852a4f250813d650e04f73c6cf491da4ba5ab0fb0de3a5151c5aeb7229ed2531ebe91b9a6c27c01caf0fafbe35e4a8f2c62e8b0bed1a785f601c5ddb07c089ca76510951067f64024e91efe0cde185717b772b2a322545ce47fdae7ae6f7f570e537041b6d6e63e043e2255ecab4795c8bf473a0258de9be9397577489f369e3869291b84bb557304c58b10ffc1c184a9ef580c3bedcb8018a6465f753a06bb926efc6be1c60ff3ad6a3809e015054cd4990d9a1f2cdf17598e9f0af93b7f6cfc7a5fef68c1c46bf11484f9338f791d01e9fc600872df9490933ec41cb62ad0fc0ce359c671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the UNI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000003318bb7eb5ed5ae65abf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104904f12edfa5d4181b61571a4684ae6e35f9a6beb91edc2223afed53cf342852a4f250813d650e04f73c6cf491da4ba5ab0fb0de3a5151c5aeb7229ed2531ebe91b9a6c27c01caf0fafbe35e4a8f2c62e8b0bed1a785f601c5ddb07c089ca76510951067f64024e91efe0cde185717b772b2a322545ce47fdae7ae6f7f570e537041b6d6e63e043e2255ecab4795c8bf473a0258de9be9397577489f369e3869291b84bb557304c58b10ffc1c184a9ef580c3bedcb8018a6465f753a06bb926efc6be1c60ff3ad6a3809e015054cd4990d9a1f2cdf17598e9f0af93b7f6cfc7a5fef68c1c46bf11484f9338f791d01e9fc600872df9490933ec41cb62ad0fc0ce359c671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000003318bb7eb5ed5ae65abf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104904f12edfa5d4181b61571a4684ae6e35f9a6beb91edc2223afed53cf342852a4f250813d650e04f73c6cf491da4ba5ab0fb0de3a5151c5aeb7229ed2531ebe91b9a6c27c01caf0fafbe35e4a8f2c62e8b0bed1a785f601c5ddb07c089ca76510951067f64024e91efe0cde185717b772b2a322545ce47fdae7ae6f7f570e537041b6d6e63e043e2255ecab4795c8bf473a0258de9be9397577489f369e3869291b84bb557304c58b10ffc1c184a9ef580c3bedcb8018a6465f753a06bb926efc6be1c60ff3ad6a3809e015054cd4990d9a1f2cdf17598e9f0af93b7f6cfc7a5fef68c1c46bf11484f9338f791d01e9fc600872df9490933ec41cb62ad0fc0ce359c671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006a735510c0bca67b36af0ca05e381778fb699657000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006a735510c0bca67b36af0ca05e381778fb699657000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 241,297 UNI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [UNI](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984?a=0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x2d994f6bcb8165eee9e711af3ea9e92863e35a7a: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,098,466
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: UNI $1.1M; $1.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
