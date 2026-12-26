---
id: wormholesrimplementation-99a4db76-rotate-signer-before-migrating
format: 2
title: Superform broadcasts stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: "If seven guardians' accounts take real code, Superform's settings messages stop; no user's money moves on them."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x99a4db767bd389fbef3072a9ec7789f668de3fe3"
  name: "WormholeSRImplementation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99a4db767bd389fbef3072a9ec7789f668de3fe3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: Deploy a successor before any Wormhole guardian account takes real code; the one-time setter is already spent.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Part B holds: relayer can't make 7 of 19 guardians vouch (19 keys, quorum 13 read at block 26660000); targets take only role removals, pauses and token deploys, so no money moves."
  claims: "55081a2b076dcc58ecd498d7ae745f888af1d747c868f0d51eb2cc1de3992047"
related: []
unfixed: third-party
checks:
- id: core
  call: '0x99a4db767bd389fbef3072a9ec7789f668de3fe3'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
  - justification
- id: verify
  source: '0x99a4db767bd389fbef3072a9ec7789f668de3fe3'
  file: src/crosschain-data/adapters/wormhole/specialized-relayer/WormholeSRImplementation.sol
  line: 189
  has: '(IWormhole.VM memory wormholeMessage, bool valid,) = wormhole.parseAndVerifyVM(encodedMessage_);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
  - justification
- id: one-time
  source: '0x99a4db767bd389fbef3072a9ec7789f668de3fe3'
  file: src/crosschain-data/adapters/wormhole/specialized-relayer/WormholeSRImplementation.sol
  line: 98
  has: 'if (address(wormhole) == address(0)) {'
  says: 'the Wormhole setter only works while the verifier is the zero address'
  for:
  - justification
  - evidence-2
  - evidence-3
  - action
- id: already-set
  call: '0x99a4db767bd389fbef3072a9ec7789f668de3fe3'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the one-time setter has already stored Wormhole core'
  for:
  - justification
  - evidence-2
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes- id: registry
  call: '0x38594203fb14f85af738ec1bafe2a82a16bb48cb'
  fn: getStateRegistry(uint8)(address)
  args:
  - '3'
  is: '0xdded3e0fc2472ef3f1f262dbef5dbedf7ba11cd1'
  says: Superform's broadcast registry, which stores the messages this contract accepts
  for:
  - notes
  - what
  - justification
- id: relayer
  call: '0x99a4db767bd389fbef3072a9ec7789f668de3fe3'
  fn: relayer()(address)
  is: '0x48ab8adf869ba9902ad483fb1ca2efdab6eabe92'
  says: Superform's relayer sends these messages
  for:
  - notes
  - justification
- id: process
  source: '0xdded3e0fc2472ef3f1f262dbef5dbedf7ba11cd1'
  file: src/crosschain-data/BroadcastRegistry.sol
  line: 149
  has: Target(superRegistry.getAddress(targetId)).stateSyncBroadcast(payload_);
  says: the registry calls stateSyncBroadcast on the target contract each message names
  for:
  - what
  - justification
  - notes
- id: roles
  source: '0x2e639444763e402f80a9ec9d03361be351b9d40c'
  file: src/settings/SuperRBAC.sol
  line: 198
  has: if (rolesPayload.messageType != SYNC_REVOKE) {
  says: the role contract takes only role removals from these messages
  for:
  - what
  - justification
  - notes
- id: pauses
  source: '0x9bc1de324709d8ca71ee78fa6859c50d96d4391c'
  file: src/SuperformFactory.sol
  line: 312
  has: formImplementationPaused[formImplementationId] = paused;
  says: the vault factory takes only pause settings from them
  for:
  - what
  - justification
  - notes
- id: tokens
  source: '0x4ccdca3266cf83420c9cc63b39a14b93b25cda10'
  file: src/SuperPositions.sol
  line: 304
  has: if (transmuterPayload.messageType != DEPLOY_NEW_AERC20) {
  says: the position token takes only requests to deploy a token contract from them
  for:
  - what
  - justification
  - notes
---

## What happens

This contract brings Superform's settings messages from other chains: role removals, vault pauses and new token contracts. Superform's relayer sends them and can't make a Wormhole guardian vouch. Once seven of the 19 guardians' accounts take real code, they stop; nothing here replaces the verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x99a4db767bd389fbef3072a9ec7789f668de3fe3#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x99a4db767bd389fbef3072a9ec7789f668de3fe3#code) is a one-time setter that has already stored Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The one-time Wormhole setter is already spent. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops; with six or fewer, the rest can still rotate the set. The registry (getStateRegistry(3) = 0xdded3e0f) stores each message and its processor calls stateSyncBroadcast on the target contract the message names (BroadcastRegistry.sol line 149). The three Superform contracts these messages name accept one kind of settings each: SuperRBAC (0x2e6394) takes only role removals (line 198), SuperformFactory (0x9bc1de) only vault pauses (line 312), and SuperPositions (0x4ccdca) only token deployments (line 304). The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The one-time Wormhole setter is already spent.
- Who loses (R3, the owner, 2026-12-25): nobody's money. The registry calls stateSyncBroadcast on the target contract each message names, and the three Superform contracts these messages name accept one kind of settings message only.
- Coverage: the sender is Superform's relayer and the signers are Wormhole's guardians, so the sender can't make them vouch: third-party.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate on whether a sender gate held by the app (not the signers) is covered.
- 2026-12-26: #5535: `impact` was funds-locked; the messages carry settings only, so liveness, and INFORMATIONAL stays.
