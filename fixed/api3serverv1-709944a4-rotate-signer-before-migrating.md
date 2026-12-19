---
id: api3serverv1-709944a4-rotate-signer-before-migrating
format: 2
title: API3 Beacons stop updating if their Airnode account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: An Airnode key that moves to real code stops updating its Beacons; the manager can repoint dAPI names
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x709944a48caf83535e43471680fda4905fb3920a'
  name: Api3ServerV1
  project: api3
  code: verified
  code_url: https://etherscan.io/address/0x709944a48caf83535e43471680fda4905fb3920a#code
  copies: 2
  family: 0fcfb15c3ee0c219fbb9f10fe9eacf7c
value:
  usd: 9
  basis: held
activity:
  txs_90d: 6863
impact: liveness
action: Point dAPI names with setDapiName to Beacons of a new Airnode key before an Airnode moves its account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/BeaconUpdatesWithSignedData.sol
  line: 37
  has: ).recover(signature) == airnode,
  says: the signed data must be signed, by ECDSA, by the airnode named in the call
  for:
  - evidence-1
  - justification
  - what
- id: beacon-id
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/BeaconUpdatesWithSignedData.sol
  line: 40
  has: beaconId = deriveBeaconId(airnode, templateId);
  says: the Beacon updated is derived from the airnode address
  for:
  - evidence-1
  - justification
  - what
- id: derive
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/DataFeedServer.sol
  line: 91
  has: beaconId = keccak256(abi.encodePacked(airnode, templateId));
  says: a Beacon id is the hash of the airnode address and template id
  for:
  - evidence-1
  - what
- id: oev
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/OevDataFeedServer.sol
  line: 199
  has: ).recover(signature) == airnode,
  says: OEV updates check each airnode signature by ECDSA the same way
  for:
  - what
- id: setdapi
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/DapiServer.sol
  lines:
  - 58
  - 75
  has: msg.sender == manager ||
  says: setDapiName, callable by the manager or a dAPI name setter, points a dAPI name to any data feed id
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager
  call: '0x709944a48caf83535e43471680fda4905fb3920a'
  fn: manager()(address)
  is: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  says: the manager at the block
  for:
  - action
  - evidence-2
  - justification
- id: forward
  selector: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  fn: forwardCall(address,bytes)
  says: the manager is a call forwarder that can make the call
  for:
  - action
- id: mgr-owner
  call: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  fn: owner()(address)
  is: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  says: the forwarder's owner
  for:
  - action
- id: safe
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getThreshold()(uint256)
  is: 4
  says: the owner is a Safe with threshold 4
  for:
  - action
- id: airnode-key
  code: '0xc52eea00154b4ff1ebbf8ba39fde37f1ac3b9fd4'
  is: empty
  says: an airnode key recovered in recent updates has no code
  for:
  - notes
- id: team
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/Api3ServerV1.sol
  line: 8
  has: First version of the contract that API3 uses to serve data feeds
  says: the verified source names API3
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-709944a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''breaks only if an Airnode key moves to real code'' is false: a real signed update
    with a tight sender gas limit fails under EIP-8151 with no migration (replay 0xb1941e16 OutOfGas); breaks-by-itself:
    a LOW finding for the updaters'' gas limits (fix: raise the sender gas limit) is missing; the notice should
    not claim it is the only effect (the card was edited after this answer)'
- who: reader-56, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x709944a4 is API3''s Api3ServerV1 (verified): a Beacon accepts a signed update only when OpenZeppelin
    ECDSA recovers the Airnode named in the call, and the Beacon id is derived from that Airnode''s address, so
    an Airnode whose account takes real code stops updating its Beacons. The manager (a call forwarder owned by
    a 4-of-8 Safe) can point dAPI names to a new key''s Beacons with setDapiName. PQ-17, INFORMATIONAL (re-rated
    from LOW). Refuter objected that the justification said it breaks only if a key migrates, while a real update
    fails at its sender''s gas limit under EIP-8151 alone; that failure is this address''s own sender-gas-limits
    card (LOW). Reader''s correction: the justification no longer says only.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks confirm updateBeaconWithSignedData recovers ECDSA to the airnode in the beacon id with no ERC-1271 path, and setDapiName lets the manager repoint dAPI names first"
  claims: "5abdd0f474867abe22888f50fa9ad80f5807a75335161b6327461ee68adc57bc"
related: [api3serverv1-709944a4-sender-gas-limits]
---

## What happens

API3's data feed server updates a Beacon only with data signed by the Airnode whose address, with a template, makes up the Beacon's id. If an Airnode's account takes real code, its Beacons stop updating; an EIP-7702 delegation keeps working. dAPI names can be pointed to Beacons of a new key.

## Evidence

- [updateBeaconWithSignedData](https://etherscan.io/address/0x709944a48caf83535e43471680fda4905fb3920a#code) requires the ECDSA signer to be the Airnode named in the call, whose address sets the Beacon id.
- [setDapiName](https://etherscan.io/address/0x709944a48caf83535e43471680fda4905fb3920a#code) lets the manager or a dAPI name setter point a dAPI name to another data feed.

## Reviewer notes

### Mechanism

updateBeaconWithSignedData (BeaconUpdatesWithSignedData.sol, lines 33-40) recovers the signer of templateId, timestamp and data with ECDSA, requires it to equal the airnode argument, and writes the Beacon keccak(airnode, templateId) (DataFeedServer.sol line 91). updateOevProxyDataFeedWithSignedData checks each packed signature the same way (OevDataFeedServer.sol line 199). So each Beacon trusts one fixed key: a new Airnode key means new Beacon ids. Readers that use a dAPI name follow dapiNameHashToDataFeedId, which setDapiName (DapiServer.sol lines 58-75) changes when called by the manager or a holder of the dAPI name setter role. At block 26,438,999 the manager is 0x81bc85f3...f9a6, a contract with forwardCall(address,bytes) whose owner is 0x2aae699e...c9e8, a Safe 1.3.0 with threshold 4. Readers that read a Beacon or Beacon set by its id directly cannot be moved by the manager.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an Airnode with code: the checks at BeaconUpdatesWithSignedData.sol line 37 and OevDataFeedServer.sol line 199 compare the ECDSA recovery only.
- Ruled out: the Airnode keys seen recovering in the study window (for example 0xc52eea00154b4ff1ebbf8ba39fde37f1ac3b9fd4) have no code at the block, so the path is live.
- Ruled out: breaks-by-itself: transaction 0xb1941e160413ed1bda637668527e160e95db3a9e2a512f4b0e53115c2e136b74 calls this contract directly with a gas limit of 37,561 (37,197 used) and runs out of gas under EIP-8151 alone; that is a separate sender-gas-limits issue of this contract for the reader to file and link, not part of this notice.
- Ruled out: replay 0x41c26f66c38ddfedccc9ee9bd3ca1a16991283f5c2a4e5ae050cbd60605cbd68 succeeds under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
