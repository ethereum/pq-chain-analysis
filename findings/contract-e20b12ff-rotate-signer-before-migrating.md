---
id: contract-e20b12ff-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code first, its signatures stop counting."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/3f9b8c65378b0aa2c65ded69578cc743553c5f9b3f4a5f4f7c0c9d2fedcd7a61.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Rotate the owner with transferOwnership before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000006a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  says: "the owner stored at slot 0 is 0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000006a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: rotate
  selector: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  fn: "transferOwnership(address)"
  says: "the code has transferOwnership, which the owner uses to replace the owner key"
  for: [action, justification]
- id: owner-direct
  call: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  from: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  data: "0x3ccfd60b"
  reverts_with: "not owner"
  says: "the owner calling withdraw() directly is refused with not owner at the block"
  for: [what, evidence-2]
- id: rotate-direct
  call: "0xe20b12fff67086d17f0af67b91cbf592f8804e39"
  from: "0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  reverts_with: "not owner"
  says: "the owner calling transferOwnership directly is refused with not owner at the block, so it runs only through the EntryPoint"
  for: [action, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: owner slot and getter pass, owner has no code; the owner's direct withdraw() and transferOwnership are refused, so rotation runs only through the EntryPoint: no-vouch holds"
  claims: "87f6ae614d789f1b4a3312303775c345c23f334cc3347e8dcd51dadae79397fe"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting; the owner replaces the key first.

## Evidence

- [validateUserOp](code/3f9b8c65378b0aa2c65ded69578cc743553c5f9b3f4a5f4f7c0c9d2fedcd7a61.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x6a6d…f3d5](https://etherscan.io/address/0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5) at the block; the owner can replace it with transferOwnership; called directly by the owner, withdraw() is refused.
- [The owner account](https://etherscan.io/address/0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x6a6d4c13780405b8ed4995b9b928241e0c34f3d5. The transferOwnership function lets the owner replace that key through the EntryPoint. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails; the owner's own direct calls to withdraw() and transferOwnership are refused with "not owner", so the owner rotates only before its account takes real code. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block; the owner's direct calls to withdraw() and transferOwnership were simulated at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
