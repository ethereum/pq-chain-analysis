---
id: oxideportal-2ebfee28-rotate-signer-before-migrating
format: 2
title: zk.money portal needs TEE keys without real code for withdrawals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a registered TEE key's account takes real code; the TEE registry can hold other keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  name: OxidePortal
  code: verified
  code_url: https://etherscan.io/address/0x2ebfee284babf94869fac44bc85edb3c34e536d8#code
  copies: 1
value:
  usd: 16738
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep at least one registered TEE key whose account has no real code before any key moves to code.
evidence_level: source
checks:
- id: recover
  source: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  file: src/core/OxidePortal.sol
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: a withdrawal's TEE signature is recovered with ECDSA
  lines:
  - 469
  - 470
  for:
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  file: src/core/OxidePortal.sol
  has: require(TEE_REGISTRY.isTeeRegistered(_tee), Errors.OxidePortal__UnregisteredTEE());
  says: the recovered key must be registered in the TEE registry
  line: 426
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  file: src/core/OxidePortal.sol
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: withdraw needs that TEE signature
  lines:
  - 127
  - 148
  for:
  - what
  - whose
- id: refunds
  source: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  file: src/core/OxidePortal.sol
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refunds of frozen notes need a TEE signature too
  line: 241
  for:
  - what
- id: reg
  call: '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  fn: TEE_REGISTRY()(address)
  is: '0x8b705C3519169F29850D156574ec377B686bd9CD'
  says: the portal's TEE registry
  for:
  - action
  - justification
- id: bal
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ebfee284babf94869fac44bc85edb3c34e536d8'
  is: 14988636582505937724199
  says: the portal holds 14,989 sUSDS of users' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ebfee28, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: zk.money portal needs TEE keys without real code for withdrawals. This zk.money portal releases withdrawals
    and refunds only with an ECDSA signature from a TEE key registered in its TEE registry. A TEE key whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. Keep at least one registered TEE key whose
    account has no real code before any key moves to code. INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

This zk.money portal releases withdrawals and refunds only with an ECDSA signature from a TEE key registered in its TEE registry. A TEE key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [OxidePortal](https://etherscan.io/address/0x2ebfee284babf94869fac44bc85edb3c34e536d8#code) recovers the TEE signature with ECDSA and requires the key to be registered.

## Reviewer notes

### Mechanism

withdraw (lines 127-148) and the refund paths (lines 241, 292, 365) hash the request with sha256 and recover a TEE signature with ECDSA.recover, then require TEE_REGISTRY.isTeeRegistered(signer) (line 426). There is no ERC-1271 path. The registry is 0x8b70...d9cd.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a TEE key with code: none (lines 454-470).

### Questions

- Which TEE keys are registered in 0x8b705c3519169f29850d156574ec377b686bd9cd at block 26,438,999, and who may register new ones (its registration events and verified source)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
