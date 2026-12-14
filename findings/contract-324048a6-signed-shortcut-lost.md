---
id: contract-324048a6-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x324048a600de0cb831ef359e15c671c113f9255c'
  code: bytecode
  code_url: https://etherscan.io/address/0x324048a600de0cb831ef359e15c671c113f9255c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52e0cf8a46d3531fdb57efcba2f12ccf48271753'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: bysig-fn
  selector: '0x324048a600de0cb831ef359e15c671c113f9255c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - justification
  - what
- id: delegate-fn
  selector: '0x324048a600de0cb831ef359e15c671c113f9255c'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code pushes the Delegation typehash for the signed message
  for:
  - what
- id: recover
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 60019261024280840193601f198301929081900390910190855afa158015610e2e57
  says: delegateBySig calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-sig
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 4b4152543a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: a zero recovered address reverts with an invalid signature message
  for:
  - evidence-1
  - what
- id: bysig-acts
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 5b610f27818b61163656
  says: delegateBySig delegates through the shared routine with the recovered signer
  for:
  - evidence-1
  - what
- id: delegate-body
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 5b610863338261163656
  says: delegate calls the same routine with the caller as delegator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x324048a600de0cb831ef359e15c671c113f9255c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x324048a600de0cb831ef359e15c671c113f9255c'
  fn: totalSupply()(uint256)
  is: 535605500000000000000000000
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-324048a6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vote token code, read from its bytes: delegateBySig reverts on a zero recovery and
    delegates for the signer, beside delegate for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig reverts on a zero recovery and delegates for the signer (recover, zero-sig, bysig-acts); delegate does the same for the caller (delegate-body); no ERC-1271 (no-1271)"
  claims: "80cc3f11a1e5e506492563c3e03bca1c69560f86d1ce0a8744b673b2d7926a78"
related: []
---

## What happens

This token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x324048a600de0cb831ef359e15c671c113f9255c#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x324048a600de0cb831ef359e15c671c113f9255c#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. delegateBySig (selector 0xc3cda520, dispatched to 0x0cc1) hashes the Delegation typehash (PUSH32 at 0x0d38) into an EIP-712 digest and calls the ecrecover precompile (0x01) with all gas by STATICCALL at 0x0e1d. It reverts with 'KART::delegateBySig: invalid signature' when the result is zero (0x0e46), then requires the nonce to equal the signer's stored nonce and increments it (0x0ea2), and requires the expiry not to have passed (0x0ee0). It then jumps to the shared delegation routine at 0x1636 with the recovered signer as delegator (0x0f1d). delegate (selector 0x5c19a95c) jumps to the same routine with CALLER as delegator (0x0859) and has no other guard. No pause flag or role guards either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: neither isValidSignature selector is in the code, and the only STATICCALL is the recovery.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS (0x0e1c), so the 6,100-gas cost breaks nothing by itself.
- Ruled out: a permit: the code holds no permit selector, so vote delegation is the only signed path.
- Ruled out: being set aside unreviewed: the address had calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
