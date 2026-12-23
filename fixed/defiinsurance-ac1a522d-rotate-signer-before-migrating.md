---
id: defiinsurance-ac1a522d-rotate-signer-before-migrating
format: 2
title: Insurance module's TEE signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the timelock can then replace that key between incidents.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac1a522d0fdc1c39d455d1688ad54615de5b48b9'
  name: DefiInsurance
  code: verified
  code_url: https://etherscan.io/address/0x4568febce6bc02ab8f88610fbd81d6ec5373cccf#code
  proxy_of: '0x4568febce6bc02ab8f88610fbd81d6ec5373cccf'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setTeeSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xac1a522d0fdc1c39d455d1688ad54615de5b48b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004568febce6bc02ab8f88610fbd81d6ec5373cccf'
  says: the proxy runs the DefiInsurance implementation
  for:
  - notes
- id: ecdsa-open
  source: '0x4568febce6bc02ab8f88610fbd81d6ec5373cccf'
  file: src/DefiInsurance.sol
  lines:
  - 529
  - 531
  has: ECDSA.recover(_incidentOpenDigest
  says: the open signature is recovered with ECDSA and must come from an authorised signer
  for:
  - justification
  - what
- id: ecdsa-settle
  source: '0x4568febce6bc02ab8f88610fbd81d6ec5373cccf'
  file: src/DefiInsurance.sol
  lines:
  - 683
  - 684
  has: ECDSA.recover(_hashTypedDataV4(structHash), signature)
  says: the settlement signature is recovered with ECDSA and must come from an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4568febce6bc02ab8f88610fbd81d6ec5373cccf'
  file: src/DefiInsurance.sol
  lines:
  - 916
  - 921
  has: function setTeeSigner(address signer, bool authorized) external {
  says: setTeeSigner changes the authorised set; timelock only, between incidents
  for:
  - action
  - justification
  - what
- id: signer-set
  call: '0xac1a522d0fdc1c39d455d1688ad54615de5b48b9'
  fn: isTeeSigner(address)(bool)
  args:
  - '0x4c4460f02fa04861aff9563503fc617f715321dd'
  is: 'true'
  says: a signer is authorised at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x4c4460f02fa04861aff9563503fc617f715321dd'
  is: empty
  says: that signer is a plain account with no code
  for:
  - what
- id: timelock
  call: '0x9bff24a44bb20f8d1f1de86eca56295c5bb46430'
  fn: timelock()(address)
  is: '0xB2E999D531D45a9115dA7706adFc651999f3c1F1'
  says: the registry names the timelock that can change signers
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ac1a522d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of the removed bare implementation 0x4568febc, named by the study''s
    copies data.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Open and settle recover with ECDSA.recover then isTeeSigner (DefiInsurance.sol:529-531, 683-684); no ERC-1271 path; setTeeSigner is timelock-only (916-921), so rotation fixes it."
  claims: "97a4f8e1424a4446bd6d74e034ac6f0bf579ec133703a961ed4c87e38828bdde"
related: []
---

## What happens

The insurance module opens and settles incidents on an ECDSA signature from an authorised TEE signer. A signer account that moves to real code stops counting; an EIP-7702 delegation keeps working. The timelock can replace signers between incidents.

## Evidence

- [settleIncident](https://etherscan.io/address/0x4568febce6bc02ab8f88610fbd81d6ec5373cccf#code) recovers the signer with ECDSA and requires it to be in the authorised set.

## Reviewer notes

### Mechanism

fileClaim (when no incident is active) and settleIncident recover the signer with OpenZeppelin 5.x ECDSA.recover, which has no ERC-1271 path, and require isTeeSigner[recovered]. setTeeSigner is timelock-only and only between incidents. The proxy was deployed between blocks 26,200,000 and 26,400,000; its TeeSignerSet log at block 26,212,138 authorised 0x4c4460f02fa04861aff9563503fc617f715321dd, a plain account that has sent no transaction. The timelock is also a plain account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call shortcut for the signed acts: openClaimIncident is admin-only and opens an incident without a claim; settleIncident has no direct path (adminCorrectSettlement only corrects an existing root, in beta mode).
- Ruled out: an ERC-1271 path: both recoveries use ECDSA.recover only (lines 529-531, 683-684).

### Questions

- The implementation's own upgradeability was not read by the tool; the proxy upgrade is timelock-only in beta mode (_authorizeUpgrade, lines 351-355).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
