---
id: safe-9ae130d9-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ae130d9a0c0355d3363c05ad7273ad9610b3045#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3607670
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
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  fn: "getOwners()(address[])"
  is: ["0x88a495729454ab4b0d77fffeead07cac89410268", "0xb0dc0a2cbce9493de9e92cce5ad345fd286eefc3", "0xa6ce0e4eead1b410530aa962b120779043362371", "0xe3fb328991598047d7147a825770fcf0aba2969f", "0xd1f4e205252901d2589dd75f3afe4d385988f0d9", "0xb00d772872ea0a6d49c51b9c1c1488b9eaf96875", "0xe0570a4bd445c2161487e1dc689c3de7489996f5", "0x9a2b4ab6a74d790fd9154586b8382aad89dbb8b7"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x88a495729454ab4b0d77fffeead07cac89410268"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb0dc0a2cbce9493de9e92cce5ad345fd286eefc3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa6ce0e4eead1b410530aa962b120779043362371"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe3fb328991598047d7147a825770fcf0aba2969f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd1f4e205252901d2589dd75f3afe4d385988f0d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xb00d772872ea0a6d49c51b9c1c1488b9eaf96875"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xe0570a4bd445c2161487e1dc689c3de7489996f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x9a2b4ab6a74d790fd9154586b8382aad89dbb8b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  fn: "nonce()(uint256)"
  is: 35
  says: "the Safe has run 35 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"]
  is: 2352117493753617855584
  says: "the Safe holds 2,352 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007f822ffe842e783460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c3f1a2788011bec8225a20804ecfef3772263cc0a6b86a3d9af8480c22c860f048fbd3b25427b4810c701563fe788df531f1484a47119342835c1f3ef3cd66b01b3708dbc301ddd8afff2568d3fc8e603ddd1170732a03f35c261bb9dc353d9654205b7a8bcdabf146fe5b60fc25232897cce0598519182e10ed3eab57bea75dcc1becb492890ba476e61ab6139bdea7acdff8204b22cc33c60e43473676dc7a6ae350519a95d415be2f3775d838afc22b9d0ef752f2e5ed664dbf6aa3ea31ed3ba61c18c9335921808be4f4bf16042b4a6370b9dc8625687f9c7d18284512605843ef455c6c56182a3c2649ea795831e4a589c8e5a2919991775a028688409db370041b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007f822ffe842e783460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c3f1a2788011bec8225a20804ecfef3772263cc0a6b86a3d9af8480c22c860f048fbd3b25427b4810c701563fe788df531f1484a47119342835c1f3ef3cd66b01b3708dbc301ddd8afff2568d3fc8e603ddd1170732a03f35c261bb9dc353d9654205b7a8bcdabf146fe5b60fc25232897cce0598519182e10ed3eab57bea75dcc1becb492890ba476e61ab6139bdea7acdff8204b22cc33c60e43473676dc7a6ae350519a95d415be2f3775d838afc22b9d0ef752f2e5ed664dbf6aa3ea31ed3ba61c18c9335921808be4f4bf16042b4a6370b9dc8625687f9c7d18284512605843ef455c6c56182a3c2649ea795831e4a589c8e5a2919991775a028688409db370041b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007f822ffe842e783460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c3f1a2788011bec8225a20804ecfef3772263cc0a6b86a3d9af8480c22c860f048fbd3b25427b4810c701563fe788df531f1484a47119342835c1f3ef3cd66b01b3708dbc301ddd8afff2568d3fc8e603ddd1170732a03f35c261bb9dc353d9654205b7a8bcdabf146fe5b60fc25232897cce0598519182e10ed3eab57bea75dcc1becb492890ba476e61ab6139bdea7acdff8204b22cc33c60e43473676dc7a6ae350519a95d415be2f3775d838afc22b9d0ef752f2e5ed664dbf6aa3ea31ed3ba61c18c9335921808be4f4bf16042b4a6370b9dc8625687f9c7d18284512605843ef455c6c56182a3c2649ea795831e4a589c8e5a2919991775a028688409db370041b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088a495729454ab4b0d77fffeead07cac89410268000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9ae130d9a0c0355d3363c05ad7273ad9610b3045"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088a495729454ab4b0d77fffeead07cac89410268000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,352 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9ae130d9a0c0355d3363c05ad7273ad9610b3045#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x9ae130d9a0c0355d3363c05ad7273ad9610b3045) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x9ae130d9a0c0355d3363c05ad7273ad9610b3045: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 2.52 ETH + 2 priced tokens = $3,607,670
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $3.6M, ETH $4k; $3.6M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Four former owners count as owners. None of what it holds today is the owners' by three ways of counting. It came from other accounts. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
