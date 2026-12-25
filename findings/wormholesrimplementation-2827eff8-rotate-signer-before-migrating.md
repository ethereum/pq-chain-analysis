---
id: wormholesrimplementation-2827eff8-rotate-signer-before-migrating
format: 2
title: Superform broadcasts stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: "If seven guardians' accounts take real code, Superform's settings messages stop; no user's money moves on them."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2827eff89affacf9e80d671bca6decf7dbdccaca"
  name: "WormholeSRImplementation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2827eff89affacf9e80d671bca6decf7dbdccaca#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a successor before any Wormhole guardian account takes real code; the one-time setter is already spent.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: It carries only Superform's settings messages: role removals, pauses, new token contracts. No user money moves on them, and nothing here replaces the verifier: INFORMATIONAL, liveness."
  claims: "a9c7f08e09a2c9684cfe0e8210f04391947c8e8a07011dae9e4fc4d279f894f8"
related: []
unfixed: third-party
checks:
- id: core
  call: '0x2827eff89affacf9e80d671bca6decf7dbdccaca'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x2827eff89affacf9e80d671bca6decf7dbdccaca'
  file: src/crosschain-data/adapters/wormhole/specialized-relayer/WormholeSRImplementation.sol
  line: 190
  has: '(IWormhole.VM memory wormholeMessage, bool valid,) = wormhole.parseAndVerifyVM(encodedMessage_);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: one-time
  source: '0x2827eff89affacf9e80d671bca6decf7dbdccaca'
  file: src/crosschain-data/adapters/wormhole/specialized-relayer/WormholeSRImplementation.sol
  line: 99
  has: 'if (address(wormhole) == address(0)) {'
  says: 'the Wormhole setter only works while the verifier is the zero address'
  for:
  - evidence-3
  - action
  - justification
  - evidence-2
- id: already-set
  call: '0x2827eff89affacf9e80d671bca6decf7dbdccaca'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the one-time setter has already stored Wormhole core'
  for:
  - evidence-3
  - justification
  - evidence-2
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
  - notes
- id: registry
  call: '0x17a332dc7b40ae701485023b219e9d6f493a2514'
  fn: getStateRegistry(uint8)(address)
  args:
  - '2'
  is: '0x856ddf6348fff6b774566cd63f2e8db3796a0965'
  says: Superform's broadcast registry, which stores the messages this contract accepts
  for:
  - notes
- id: roles
  source: '0x480bec236e3d3ae33789908bf024850b2fe71258'
  file: SuperRBAC.sol
  line: 198
  has: 'if (rolesPayload.messageType != SYNC_REVOKE) {'
  says: the role contract takes only role removals from these messages
  for:
  - what
  - justification
  - notes
- id: pauses
  source: '0xd85ec15a9f814d6173bf1a89273bfb3964aadaec'
  file: SuperformFactory.sol
  line: 312
  has: 'formImplementationPaused[formImplementationId] = paused;'
  says: the vault factory takes only pause settings from them
  for:
  - what
  - justification
  - notes
- id: tokens
  source: '0x01df6fb6a28a89d6bfa53b2b3f20644abf417678'
  file: SuperPositions.sol
  line: 311
  has: 'if (transmuterPayload.messageType != DEPLOY_NEW_AERC20) {'
  says: the position token takes only requests to deploy a token contract from them
  for:
  - what
  - justification
  - notes
---

## What happens

This contract brings Superform's settings messages from other chains: role removals, vault pauses and new token contracts. Superform's relayer sends them and can't make a Wormhole guardian vouch. Once seven of the 19 guardians' accounts take real code, they stop; nothing here replaces the verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x2827eff89affacf9e80d671bca6decf7dbdccaca#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x2827eff89affacf9e80d671bca6decf7dbdccaca#code) is a one-time setter that has already stored Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The one-time Wormhole setter is already spent. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The one-time Wormhole setter is already spent.
- Who loses (R3, the owner, 2026-12-25): nobody's money. The registry hands each message to one of three Superform contracts, and each accepts one kind of settings message only.
- Coverage: the sender is Superform's relayer and the signers are Wormhole's guardians, so the sender can't make them vouch: third-party.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate on whether a sender gate held by the app (not the signers) is covered.
- 2026-12-25: #5326: confirmed. `impact` was funds-locked; the messages carry settings only, so liveness, and INFORMATIONAL stays.
