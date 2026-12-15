---
id: version-3c11e08e-entry-by-own-signature-only
format: 2
title: Fund setup needs the caller's own ECDSA signature
status: confirmed
severity: INFORMATIONAL
justification: Entry rests on an ECDSA recovery that must equal the caller; a caller whose account takes real code
  could not pass it.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  name: Version
  code: verified
  code_url: https://etherscan.io/address/0x3c11e08e5f391872dac90d43c4812a2aae595e68#code
  copies: 1
  admin: '0x0d580ae50b58fe08514deab4e38c0dfdb0d30adc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2729
  has: contract Version is DBC, Owned, VersionInterface {
  says: the contract is named Version
  for:
  - name
  - what
- id: setup
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2805
  has: require(termsAndConditionsAreSigned(v, r, s));
  says: setupFund requires the terms signature check to pass
  for:
  - justification
  - what
- id: recover
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2846
  has: return ecrecover(
  says: the check recovers an address with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: eq
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2858
  has: ) == msg.sender; // Has sender signed TERMS_AND_CONDITIONS
  says: the recovered address must equal the caller
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2806
  has: require(CompetitionCompliance(COMPLIANCE).isCompetitionAllowed(msg.sender));
  says: setupFund also requires the compliance module to allow the caller
  for:
  - what
- id: shut
  call: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  fn: isShutDown()(bool)
  is: false
  says: the shutdown flag reads false
  for:
  - what
- id: comp
  call: '0x6b3521005ddc38a6b57750b85f1c9753e304ac5d'
  fn: competitionAddress()(address)
  is: '0xae5a801527695745d42034eb236662927ab1f95b'
  says: the compliance module's competition address
  for:
  - what
- id: active
  call: '0xae5a801527695745d42034eb236662927ab1f95b'
  fn: isCompetitionActive()(bool)
  is: false
  says: the competition reports it is not active
  for:
  - what
- id: compl
  call: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  fn: COMPLIANCE()(address)
  is: '0x6b3521005ddc38a6b57750b85f1c9753e304ac5d'
  says: Version's compliance module is the address read
  for:
  - what
- id: allowed-active
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 1529
  has: isCompetitionActive()
  says: isCompetitionAllowed also requires the competition to be active
  for:
  - what
- id: fn
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2791
  has: function setupFund(
  says: the function is named setupFund
  for:
  - what
- id: newfund
  source: '0x3c11e08e5f391872dac90d43c4812a2aae595e68'
  file: Version.sol
  line: 2810
  has: address ofFund = new Fund(
  says: setupFund deploys a new Fund
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-3c11e08e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: Entry rests on an ECDSA recovery that must equal the caller; a caller whose
    account takes real code could not pass it.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setupFund requires termsAndConditionsAreSigned (Version.sol:2805), whose ecrecover must equal msg.sender (2846-2858); competition inactive and shutdown false read at block."
  claims: "fbbc2cbdc73dc93601a848417bb692bfdd482bf01221199adbf4a8bb5617ce7c"
related: []
---

## What happens

Version's setupFund creates a fund only if a signature over the terms hash recovers to the caller. At the block the shutdown flag reads false and the competition, which setupFund's compliance check requires to be active, is not active.

## Evidence

- [termsAndConditionsAreSigned](https://etherscan.io/address/0x3c11e08e5f391872dac90d43c4812a2aae595e68#code) compares the recovered address with msg.sender.

## Reviewer notes

### Mechanism

setup, recover and eq show setupFund requiring termsAndConditionsAreSigned, which compares the ecrecover result with msg.sender. allowed shows setupFund also calls the compliance module's isCompetitionAllowed; shut, comp and active are the values read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch is claimed: the card states only what setup, recover and eq show.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
