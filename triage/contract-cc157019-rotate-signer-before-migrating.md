---
id: contract-cc157019-rotate-signer-before-migrating
format: 2
title: "Account's signed path stops when its owner's account takes code"
status: candidate
severity: INFORMATIONAL
justification: "The owner can still withdraw its tokens and ETH directly; only the signed path stops if the owner takes real code."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/b3ab632d63c9bf5ee161c5e0a603aa6f9349929c95a63847a8b7b0abbd24686f.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Use the direct emergencyWithdraw call, or move to logic whose key can be rotated, before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  has: "eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "the runtime code carries the signer address eb4c1fe541e5361340f10b5c712d82aa6e441319"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: direct-owner
  call: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  is: "0x"
  says: "the owner's direct emergencyWithdraw call succeeds at the block"
  for: [what, evidence-2, justification, action]
- id: direct-stranger
  call: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x23295f0e"
  says: "the same emergencyWithdraw call from a stranger reverts with 0x23295f0e"
  for: [what, justification]
- id: key-compare
  bytecode: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  has: "6001600160a01b03807f000000000000000000000000eb4c1fe541e5361340f10b5c712d82aa6e441319169116149056"
  says: "the validation comparison helper compares the recovered address with the embedded 0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  for: [what, evidence-1, justification, notes]
- id: key-compare-other
  bytecode: "0xcc157019dc8cb9b0636ad801d247312d51ff3c6e"
  has: "6001600160a01b03807f0000000000000000000000003ba2699d331c7ea2f26b80a52df39ec2a86444a0169116149056"
  absent: true
  says: "the same comparison helper with 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0 is absent"
  for: [what, evidence-1, notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts only the embedded owner key 0xeb4c…1319. The owner can call emergencyWithdraw to move the account's tokens and ETH out directly; if the owner's account takes real code, only the signed path stops.

## Evidence

- [validateUserOp](code/b3ab632d63c9bf5ee161c5e0a603aa6f9349929c95a63847a8b7b0abbd24686f.sol) recovers the signature with ecrecover and compares it with the embedded owner key 0xeb4c…1319; the embedded 0x3ba2699d…44a0 is a claim payout.
- owner() returns the fixed key [0xeb4c…1319](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) at the block; the owner's emergencyWithdraw call succeeds.
- [The owner account](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 embedded in the runtime code; owner() returns the same address. The comparison is the helper at 0x33e6, called from 0x07d2, which validateUserOp calls: it pushes the embedded 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 and compares; the same helper with 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0 is absent. The 0x3ba2699d address appears in the code as the payout recipient of the claim functions, not in validation. The owner can call emergencyWithdraw(address,address) at selector 0x6382d9ad directly to transfer the account's token balance and ETH to a recipient; a call from the owner succeeds and the same call from a stranger reverts with 0x23295f0e. Under EIP-8151 the recovery returns no address once the owner's account has real code, so the signed ERC-4337 path stops; the direct withdrawal stays open, so nothing locks. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key and getter were read at the block.
- The validation comparison helper at 0x33e6 uses the embedded 0xeb4c…1319; the same helper with 0x3ba2699d…44a0 is absent.
- The owner 0xeb4c…1319's emergencyWithdraw call succeeds and a stranger's call reverts with 0x23295f0e.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: re-read under "Choosing between patterns" step 3; the owner can act by a direct call, so the card is PQ-19.
- 2026-12-20: #3850: settled the validation key; the comparison helper uses the embedded 0xeb4c…1319, not the 0x3ba2699d… payout address, and the PQ-19 path holds through the owner's emergencyWithdraw.
