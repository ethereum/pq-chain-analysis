---
id: accesscontrolledoffchainaggregator-a6a6bd29-rotate-signer-before-migrating
format: 2
title: Vesper TVL feed refuses reports once a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace signer keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0xa6a6bd29e86e5da201ce98da758d23d0c7902191#code
  copies: 3
  family: 1be7359b2ed39def2866ad4d17496f57
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any oracle signer key with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/OffchainAggregator.sol
  line: 622
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/OffchainAggregator.sol
  line: 624
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setcfg
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig is callable by the owner
  for:
  - action
  - evidence-2
  - justification
- id: loop
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores the new signer list
  for:
  - action
  - evidence-2
- id: txcheck
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/OffchainAggregator.sol
  lines:
  - 606
  - 610
  has: unauthorized transmitter
  says: only a registered transmitter can send a report
  for:
  - what
- id: onlyowner
  source: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  file: contracts/ocr/src/Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: the owner is a Safe
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner Safe needs 4 signatures
  for:
  - what
- id: tmit
  call: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  says: the transmitters are placeholder addresses 0x05 to 0x08
  data: '0x81411834'
  for:
  - what
- id: desc
  call: '0xa6a6bd29e86e5da201ce98da758d23d0c7902191'
  fn: description()(string)
  is: Vesper Finance TVL
  says: the feed is Vesper Finance TVL
  for:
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
- who: r-a6a6bd29, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chainlink AccessControlledOffchainAggregator (Vesper Finance TVL feed, verified): transmit accepts
    a report only if each signature recovers to a stored signer (plain ecrecover, no ERC-1271, no fixed gas); the
    owner Safe (4 of 9, 2,252 transactions) can replace signers with setConfig. Dormant: placeholder transmitters,
    last round in 2022. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit recovers each report signature with plain ecrecover and requires a stored signer, and the owner Safe can replace signers via setConfig, so PQ-17 INFORMATIONAL with liveness impact fits; every claim is backed by passing checks, and the dormant state (placeholder transmitters) is stated with a check."
  claims: "85a78bd1c2090c34179e113d8d5c074eeba4b6e4488041d297610075b3290e6a"
related: []
---

## What happens

This feed accepts a report only when each signature recovers to a stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its transmitters are placeholders 0x05 to 0x08, so no report is sent until the owner, a Safe, sets a new config.

## Evidence

- [transmit](https://etherscan.io/address/0xa6a6bd29e86e5da201ce98da758d23d0c7902191#code) recovers each signature with ecrecover and requires a stored signer role.
- [setConfig](https://etherscan.io/address/0xa6a6bd29e86e5da201ce98da758d23d0c7902191#code) lets the owner replace the signer list.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 532-) requires msg.sender to be a registered transmitter (606-610), then recovers each signature with plain ecrecover (622) and requires the recovered address to hold Role.Signer (624). setConfig (161-170, onlyOwner) deletes the old signers and transmitters and stores new ones (188). owner() is a Gnosis Safe 1.1.1 with threshold 4. At the block transmitters() returns 0x05..0x08, so transmit cannot run; latestTimestamp is 1660972401 (August 2022). The owner can reopen it with setConfig.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: transmit calls only ecrecover (622-624).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a direct path without signatures: transmit requires the signatures, and no other function writes a report.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
