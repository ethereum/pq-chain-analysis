---
id: accesscontrolledoffchainaggregator-b82a0803-rotate-signer-before-migrating
format: 2
title: LON / ETH feed refuses reports once a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner Safe can replace signer keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0xb82a0803df982412daee9d82826395e3f0bed1a2#code
  copies: 193
  family: d46e2adff8be0c64894de459cac3c0a5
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
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: OffchainAggregator.sol
  line: 598
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: OffchainAggregator.sol
  line: 600
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setcfg
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: OffchainAggregator.sol
  lines:
  - 149
  - 158
  has: onlyOwner()
  says: setConfig is callable by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: loop
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: OffchainAggregator.sol
  line: 176
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores the new signer list
  for:
  - action
  - evidence-2
- id: txcheck
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: OffchainAggregator.sol
  lines:
  - 581
  - 586
  has: unauthorized transmitter
  says: only a registered transmitter can send a report
  for:
  - what
- id: onlyowner
  source: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  file: Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: the owner is the Safe 0x21f7…73ca
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe that needs 4 signatures
  for:
  - action
  - what
- id: safenonce
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: nonce()(uint256)
  is: '2252'
  says: the owner Safe has executed 2,252 transactions, so it is in use
  for:
  - action
- id: tmit
  call: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  data: '0x81411834'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  says: the transmitters are placeholder addresses 0x05 to 0x08
  for:
  - what
- id: last
  call: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  fn: latestTimestamp()(uint256)
  is: '1695911015'
  says: the last report is from 2023-09-28
  for:
  - what
- id: desc
  call: '0xb82a0803df982412daee9d82826395e3f0bed1a2'
  fn: description()(string)
  is: LON / ETH
  says: the feed is LON / ETH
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
- who: r-b82a0803, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Chainlink LON/ETH AccessControlledOffchainAggregator (verified): reports need signatures recovered
    by plain ecrecover to the stored signers, which the owner Safe (4 of 9, nonce 2,252) replaces with setConfig.
    Dormant: signers and transmitters are placeholders since 2023 (setConfig at block 18,236,578), last report 2023-09-28;
    the owner Safe can restart it. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Chainlink LON/ETH AccessControlledOffchainAggregator (verified): reports need signatures recovered by plain ecrecover to the stored signers, which the owner Safe (4 of 9, nonce 2,252) replaces with..."
  claims: "b3a4fc79084ea4b2f66a8e47a3fcc2a94af57f0bda759a8801efcd1d76936ed6"
related: []
---

## What happens

This LON / ETH feed accepts a report only if each signature recovers to a stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its transmitters are placeholders and its last report is from September 2023; the owner Safe can restart it.

## Evidence

- [transmit](https://etherscan.io/address/0xb82a0803df982412daee9d82826395e3f0bed1a2#code) recovers each signature with ecrecover and requires a stored signer role.
- [setConfig](https://etherscan.io/address/0xb82a0803df982412daee9d82826395e3f0bed1a2#code) lets the owner replace the signer and transmitter lists.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 508-) requires msg.sender to be a registered transmitter (581-586), then recovers each report signature with plain ecrecover (598) and requires the recovered address to hold Role.Signer (600), each signer once. setConfig (149-158, onlyOwner; Owned.sol 57-58) deletes the old signers and transmitters and stores new ones (176, 182). owner() is a Gnosis Safe 1.1.1, 4 of 9 owners, Safe nonce 2,252. At the block transmitters() returns the placeholders 0x05..0x08, so transmit cannot run (the path is dormant); latestTimestamp is 1695911015 (2023-09-28), round 4917. The owner Safe can reopen it with setConfig, and can rotate signer keys the same way.

### Checks

- Header facts: this address alone, at block 26,438,999; 193 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: transmit calls only ecrecover and checks the stored role (598-600).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a direct path without signatures: no other function writes s_transmissions (only transmit, line 615); requestNewRound only emits an event, and the owner cannot write an answer, only replace the oracle set with setConfig.
- Ruled out: a closed path: the dormancy is the placeholder transmitter set, which the live owner Safe can replace with setConfig.
- Ruled out: an implementation used only behind proxies: the address has its own state (owner, 4,917 rounds, description).
- Ruled out: value: the address holds no ETH or priced tokens at the block; the old row's 180 USD is not what the tool read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
