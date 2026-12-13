---
id: attestationchecker-88eb0e6a-rotate-signer-before-migrating
format: 2
title: Attestation checker signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one accepted signer's account takes real code; its owner-run, delayed key change
  must come first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9'
  name: AttestationChecker
  code: verified
  code_url: https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Add a new attester and remove the old key through the registry before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9'
  file: src/helpers/AttestationChecker.sol
  line: 55
  has: ECDSA.tryRecover(digest(consumer, a), signature)
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isatt
  source: '0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9'
  file: src/helpers/AttestationChecker.sol
  line: 56
  has: '!registry.isAttester(signer)) return 5;'
  says: the recovered signer must be listed by the registry, else 5
  for:
  - evidence-1
  - what
- id: reg
  call: '0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9'
  fn: registry()(address)
  is: '0x25576e455a87b92836ea901e89e6b26e59306be9'
  says: the checker's registry
  for:
  - what
- id: count
  call: '0x25576e455a87b92836ea901e89e6b26e59306be9'
  fn: attesterCount()(uint256)
  is: '1'
  says: the registry lists one attester
  for:
  - action
  - justification
  - what
- id: signer-attester
  call: '0x25576e455a87b92836ea901e89e6b26e59306be9'
  fn: isAttester(address)(bool)
  args:
  - '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: 'true'
  says: the signer recovered in the latest call is listed
  for:
  - action
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: that signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: 0
  says: that signer has sent no transaction
  for:
  - what
- id: propose
  call: '0x25576e455a87b92836ea901e89e6b26e59306be9'
  fn: proposeAttester(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0x3c587eff6c96eacf7e3dcc2cff6416161386e48c'
  is: ''
  says: the registry owner can propose an attester change
  for:
  - action
  - justification
- id: propose-other
  call: '0x25576e455a87b92836ea901e89e6b26e59306be9'
  fn: proposeAttester(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: another address cannot
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88eb0e6a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the checker accepts a signature only if ECDSA-recovered
    to an address its registry lists (one signer, no code, no transactions); rotation and removal are owner-run
    with a delay.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: check()/isAttester recover+registry gate (recover, isatt) match source; owner-run 48h-delayed rotate/remove and the last-attester-cannot-be-removed-first rule are confirmed in ParamsRegistry.sol's proposeAttester/executeAttester (TIMELOCK, LastAttester revert); propose/propose-other confirm the onlyOwner gate (revert selector 0x118cdaa7 = OwnableUnauthorizedAccount); no ERC-1271 or direct path exists; EIP-7702-keeps-working is the pattern's own stated rule, not contract-specific."
  claims: "5fed54680ac0fa7acf3d2d5907e34ea2334e1b1a423f8db0527ac0cd809eae3a"
related: []
---

## What happens

The checker accepts a signature that recovers with ECDSA to an address its registry lists. The registry lists one signer: no code, no transactions sent. An account that takes real code stops recovering; an EIP-7702 delegation keeps working.

## Evidence

- [check](https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code) recovers the signer and returns 5 unless the registry lists it.

## Reviewer notes

### Mechanism

recover: the checker recovers the signer with tryRecover and returns 5 unless the registry's isAttester lists it (isatt). reg: registry address. count: one attester listed; signer-attester, signer-code, signer-nonce: the recovered signer in the latest call is listed, has no code and no transactions. propose/propose-other: proposeAttester runs for the registry owner and reverts for another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the checker's only signer check is the recover line (recover).
- Ruled out: The count check shows a single attester, so the last attester cannot be removed before another is added; the source of the registry is not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
