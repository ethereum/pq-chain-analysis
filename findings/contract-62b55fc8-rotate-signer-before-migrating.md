---
id: contract-62b55fc8-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/2bd988c9c8d8fa6c0fdbd6497d8c8ab736ff36a34ccbf594d2502ecf4443124f.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xa9513d7215734623c45d70b8f1a1a14bbb21544c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Move any funds out before the owner's account takes real code; the code has no transferOwnership."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000a9513d7215734623c45d70b8f1a1a14bbb21544c"
  says: "the owner stored at slot 0 is 0xa9513d7215734623c45d70b8f1a1a14bbb21544c at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000a9513d7215734623c45d70b8f1a1a14bbb21544c"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0xa9513d7215734623c45d70b8f1a1a14bbb21544c"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: no-rotate
  selector: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  fn: "transferOwnership(address)"
  absent: true
  says: "the code has no transferOwnership function"
  for: [action, evidence-2]
- id: owner-direct
  call: "0x62b55fc8b5629d11db6b942a0310d65a545f157e"
  from: "0xa9513d7215734623c45d70b8f1a1a14bbb21544c"
  data: "0x163810900000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "not owner"
  says: "the owner calling the batch function 0x16381090 directly, with empty lists, is refused with not owner at the block"
  for: [what, evidence-2, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares ecrecover with the stored owner (slot and getter pass), the owner has no code, and the owner's direct batch call is refused with not owner, so only the EntryPoint path moves funds: no-vouch holds"
  claims: "f30b30801ce1d69777dd9a21499b3e7d4819d3ef4e8b5faf3883a64d1c4c2b15"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/2bd988c9c8d8fa6c0fdbd6497d8c8ab736ff36a34ccbf594d2502ecf4443124f.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0xa951…544c](https://etherscan.io/address/0xa9513d7215734623c45d70b8f1a1a14bbb21544c) at the block, and the code has no transferOwnership function; called directly by the owner, the batch function 0x16381090 is refused.
- [The owner account](https://etherscan.io/address/0xa9513d7215734623c45d70b8f1a1a14bbb21544c) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0xa9513d7215734623c45d70b8f1a1a14bbb21544c. The code has no transferOwnership function, and the owner's own direct call to the batch function at selector 0x16381090 is refused with "not owner". Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block; the owner's direct call to the batch function was simulated at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
