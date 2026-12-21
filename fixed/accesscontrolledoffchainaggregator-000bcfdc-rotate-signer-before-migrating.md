---
id: accesscontrolledoffchainaggregator-000bcfdc-rotate-signer-before-migrating
format: 2
title: ARB price feed signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the owner can replace signer keys with setConfig
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc#code
  copies: 280
  family: 6b45b05e1d7332651cf9d689f15ce9d6
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any oracle signer key with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 666
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 668
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the stored signer role
  for:
  - evidence-1
  - justification
  - what
- id: unique
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 669
  has: require(!signed[o.index], "non-unique signature");
  says: each signer counts once
  for:
  - evidence-1
  - what
- id: enough
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 625
  has: require(_rs.length > r.hotVars.threshold, "not enough signatures");
  says: a report needs more signatures than the threshold
  for:
  - evidence-1
  - what
- id: hot
  storage: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  slot: '0x2b'
  is: '0x000000000000000001b1050002fcc205900b335202c19fc4386f9db0ca129de6'
  says: slot 43 holds the packed config digest, epoch and round, threshold byte 05 and round 0x1b1
  for:
  - what
- id: nsig
  storage: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  slot: '0x29'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: slot 41 holds 16
  for:
  - what
- id: setcfg
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 177
  has: delete s_oracles[signer];
  says: setConfig deletes each old signer's role
  for:
  - action
  - evidence-2
- id: store
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores each new signer with the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  file: contract/Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: owner() returns 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner answers getThreshold with 4
  for:
  - what
- id: desc
  call: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  fn: description()(string)
  is: ARB / USD
  says: description() returns ARB / USD
  for:
  - what
- id: round
  call: '0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc'
  fn: latestTimestamp()(uint256)
  is: '1772240831'
  says: latestTimestamp() returns 1772240831 (2026-02-28)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000bcfdc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Chainlink ARB/USD OCR aggregator needs 6 of 16 stored ECDSA signers; owner
    Safe 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca can replace them with setConfig. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d8db2151b224922c80c68750855087ae8b51cae685b0de69b3ab4b332eac5eec"
related: []
---

## What happens

This ARB / USD feed accepts a report only with ecrecover signatures from 6 of its 16 stored signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its last report is from 2026-02-28. Its owner, a Safe needing 4 signatures, can replace the signers.

## Evidence

- [transmit](https://etherscan.io/address/0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc#code) recovers each signature with ecrecover and requires more than the threshold of distinct stored signers.
- [setConfig](https://etherscan.io/address/0x000bcfdc448754b25f8e8afd5fc1fcc259d7e1bc#code) lets the owner delete the old signer list and store a new one.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 576-) requires msg.sender to be a registered transmitter (649-654), requires more signatures than the threshold f (625), recovers each with the ecrecover builtin (666), requires the recovered address to hold Role.Signer (668) and each signer to be distinct (669). Slot 43 (s_hotVars) holds threshold 5 and round 433; slot 41 (s_signers) has length 16, so the fewest distinct keys on the report path are 6 of the 16 signers plus one registered transmitter as sender. The transmitter is checked by msg.sender, not by a signature. setConfig (161-170, onlyOwner) deletes the old signers and transmitters (177) and stores new ones (188). owner() is 0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca, a Gnosis Safe 1.1.1 with threshold 4. A signer that moves to real code stops counting; the feed stops only when 11 of the 16 signers do so without being replaced. latestTimestamp is 1772240831 (2026-02-28); the dossier lists no call to the address in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 280 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: transmit calls only ecrecover (666-668).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a path that writes a report without signatures: transmit is the only writer of s_transmissions and requires the signatures; the owner cannot post an answer.
- Ruled out: a rated sender-gas-limit issue: the dossier records no replay for this address, so none is cited.
- Ruled out: other copies: the dossier lists 280 addresses with this code; this card is this address only (ARB / USD).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
