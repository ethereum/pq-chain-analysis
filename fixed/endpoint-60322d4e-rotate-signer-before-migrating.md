---
id: endpoint-60322d4e-rotate-signer-before-migrating
format: 2
title: Transmitter keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A recovered key counts when it is an allowed transmitter; addTransmitters and removeTransmitters
  replace the list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  name: EndPoint
  code: verified
  code_url: https://etherscan.io/address/0x72c60041657e3815f670990760c8936897a53dbe#code
  proxy_of: '0x72c60041657e3815f670990760c8936897a53dbe'
  copies: 2
  family: 35877683d3861decbb320c822a0e7215
  upgradeable: 'yes'
  admin: '0xebced22fe8d77cea776b15261a3cb453c2d21c78'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 18
  has: contract EndPoint is
  says: the implementation contract is named EndPoint
  for:
  - name
- id: impl
  storage: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000072c60041657e3815f670990760c8936897a53dbe'
  says: the proxy holds this implementation in its EIP-1967 slot
  for:
  - proxy_of
- id: exec
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 392
  has: function executeOperation(
  says: the signed function's header
  for:
  - evidence-1
  - what
- id: exec-gate
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 395
  has: ) external payable isAllowedExecutor(opData.protocolAddr) {
  says: executeOperation carries the isAllowedExecutor modifier
  for:
  - what
- id: exec-mod
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 115
  has: modifier isAllowedExecutor(
  says: the isAllowedExecutor modifier header
  for:
  - what
- id: recover
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 441
  has: address signer = ecrecover(
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 447
  has: if (signer != address(0) && allowedTransmitters[protocolId][signer]) {
  says: the recovered address is looked up in allowedTransmitters
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 324
  has: function addTransmitters(
  says: addTransmitters header
  for:
  - evidence-2
  - justification
- id: add-guard
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 327
  has: ) external payable onlyRole(GOV) {
  says: addTransmitters carries the GOV role guard
  for:
  - notes
- id: remove
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 346
  has: function removeTransmitters(
  says: removeTransmitters header
  for:
  - evidence-2
  - justification
- id: remove-guard
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 349
  has: ) external payable onlyRole(GOV) {
  says: removeTransmitters carries the GOV role guard
  for:
  - notes
- id: govid
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: govProtocolId()(bytes32)
  is: '0x70686f746f6e2d676f7600000000000000000000000000000000000000000000'
  says: the photon-gov protocol id reads this value (ASCII photon-gov)
  for:
  - what
- id: count
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: numberOfAllowedTransmitters(bytes32)(uint256)
  args:
  - '0x70686f746f6e2d676f7600000000000000000000000000000000000000000000'
  is: 5
  says: the allowed-transmitter count of photon-gov reads 5
  for:
  - what
- id: rate
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: allowedProtocolInfo(bytes32)(bool,uint256)
  args:
  - '0x70686f746f6e2d676f7600000000000000000000000000000000000000000000'
  is:
  - true
  - 6000
  says: photon-gov reads created true with target rate 6000
  for:
  - what
- id: noerc1271
  bytecode: '0x72c60041657e3815f670990760c8936897a53dbe'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code does not contain the selector 1626ba7e
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x60322d4e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A recovered key counts when it is an allowed transmitter; addTransmitters
    and removeTransmitters replace the list. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOperation (EndPoint.sol:392) recovers via ecrecover (441) and counts signers in allowedTransmitters (447); GOV-guarded add/removeTransmitters (324-349); photon-gov rate 6000, 5 transmitters read."
  claims: "24b6c265264ddd29d0ad5cca72e700a114776e42f4dcfd43a716d8765cfbe02b"
related: []
---

## What happens

executeOperation recovers each transmitter signature with ecrecover and counts it if the recovered address is an allowed transmitter. photon-gov reads rate 6000 and 5 transmitters. executeOperation is gated by isAllowedExecutor (line 395); which executors are set was not read here.

## Evidence

- [executeOperation](https://etherscan.io/address/0x72c60041657e3815f670990760c8936897a53dbe#code) recovers each signature and matches it against allowedTransmitters.
- [addTransmitters and removeTransmitters](https://etherscan.io/address/0x72c60041657e3815f670990760c8936897a53dbe#code) change the list.

## Reviewer notes

### Mechanism

exec is the signed function's header; recover and compare show the ecrecover call and the comparison with allowedTransmitters; whole shows ecrecover in the whole function; add, remove and their guards show the list setters. rate, count and govid read the photon-gov values through the proxy; impl shows the proxy's implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: noerc1271: the implementation's bytecode does not contain the selector 1626ba7e.

### Questions

- Who holds the GOV role that calls addTransmitters and removeTransmitters is not read.
- Which addresses are the allowed transmitters, whether their accounts hold code, and which executors may call executeOperation are not read (mappings, no list).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
