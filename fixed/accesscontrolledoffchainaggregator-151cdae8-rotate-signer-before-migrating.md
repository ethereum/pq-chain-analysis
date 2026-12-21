---
id: accesscontrolledoffchainaggregator-151cdae8-rotate-signer-before-migrating
format: 2
title: APE / ETH feed refuses reports once a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace signer keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0x151cdae89a90ba09d74122bcc82c4f3c3c04826a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe860d18528def30f6351308e71629e37fdbea70c'
value:
  usd: 917
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace any oracle signer key with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/OffchainAggregator.sol
  line: 625
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/OffchainAggregator.sol
  line: 627
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setcfg
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig is callable by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores the new signer list
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  fn: owner()(address)
  is: '0xe860d18528def30f6351308e71629e37fdbea70c'
  says: the owner is 0xe860...a70c
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xe860d18528def30f6351308e71629e37fdbea70c'
  is: 1302
  says: the owner account has sent 1,302 transactions, so its key is live
  for:
  - action
- id: desc
  call: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  fn: description()(string)
  is: APE / ETH
  says: the feed is APE / ETH
  for:
  - what
- id: cfg
  call: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  data: '0x81ff7048'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000dcf857ee57d1e000dfa6e369b47a05f4c8a97000000000000000000000000000000000'
  says: 'latestConfigDetails: one config, set at block 14,481,495 (2022-03-29)'
  for:
  - what
- id: round
  call: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  fn: latestRound()(uint256)
  is: '0'
  says: no report has ever been accepted
  for:
  - what
- id: withdraw
  source: '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  file: contract/src/OffchainAggregatorBilling.sol
  lines:
  - 559
  - 563
  has: Only owner&billingAdmin can call
  says: the owner or billing admin withdraws the LINK not owed to oracles
  for:
  - whose
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x151cdae89a90ba09d74122bcc82c4f3c3c04826a'
  is: '100002810000000000000'
  says: the feed holds about 100 LINK
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-151cdae8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chainlink AccessControlledOffchainAggregator, the APE / ETH feed, the in-use parent of code family
    7e64ca1f under the lead''s ruling on #874 (a feed with a real config is in use). transmit reverts unless every
    signature ecrecovers to a configured signer (16 signers, none with code). The owner 0xe860a70c, a live account
    with no code, can replace them with setConfig. The feed is dormant: its only config was set at block 14,481,495
    and latestRound is 0. The card says so. Re-rated LOW -> INFORMATIONAL PQ-17. The 100 LINK is the operator''s
    billing money (all of it is available for payment, so none is owed to oracles). project left empty: Chainlink
    appears only in a code comment. The refuter agreed. No corrections.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: transmit recovers signers with plain ecrecover (OffchainAggregator.sol:625-627), no ERC-1271 path exists, and the live owner EOA can rotate signers with onlyOwner setConfig (161-170); no duplicate."
  claims: "6a5df897fa58c8fbd70b7b5cf9bfa304e6b3d98608fbd4023f14d7582590ae96"
related: []
---

## What happens

This APE / ETH feed accepts a report only if each signature recovers to a stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its oracles were set in March 2022 and it has never received a report; the owner can change them.

## Evidence

- [transmit](https://etherscan.io/address/0x151cdae89a90ba09d74122bcc82c4f3c3c04826a#code) recovers each signature with ecrecover and requires a stored signer role.
- [setConfig](https://etherscan.io/address/0x151cdae89a90ba09d74122bcc82c4f3c3c04826a#code) lets the owner replace the signer and transmitter lists.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol 535-) requires msg.sender to be a registered transmitter (608-613), then recovers each report signature with plain ecrecover (625) and requires the recovered address to hold Role.Signer (627), each signer once. setConfig (161-170, onlyOwner; Owned.sol 57-58) deletes the old signers and transmitters and stores new ones (188, 194). owner() is an EOA 0xe860...a70c with nonce 1,302 at the block (1,151 at block 22,000,000), so it is live. Config count 1, set at block 14,481,495 (2022-03-29) with 16 real transmitters; latestRound and latestTimestamp are 0: no report has ever been accepted. The 100 LINK it holds is the billing balance the owner or billing admin can withdraw (withdrawFunds, OffchainAggregatorBilling.sol 559-568).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: transmit calls only ecrecover and checks the stored role (625-627).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a direct path without signatures: s_transmissions is written only in transmit (line 642); requestNewRound only emits an event.
- Ruled out: a closed path: the feed is dormant (no report ever), but its config holds real transmitters and the live owner EOA can reconfigure it with setConfig.
- Ruled out: an implementation used only behind proxies: the address has its own state (owner, config, description, LINK balance).
- Ruled out: copies: other addresses running this code are separate rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
