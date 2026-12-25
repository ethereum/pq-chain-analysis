---
id: contract-ad6b278c-rotate-signer-before-migrating
format: 2
title: USDC gateway messages stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: "It stops if seven guardians' accounts take real code, but it holds no money: the Safe behind it is moved by its owner."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab"
  name:
  project:
  label:
  code: decompiled
  code_url: code/6f1e0ebc4ff9118f4619c907b71a80ccc45a9030ecee27e8e1bdb728b2c35400.sol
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
action: "Pay open requests from the Safe by hand, and deploy a successor before seven guardians' accounts take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the decompiled path verifies its messages through Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "71bd10d4af39e5b50bf90f18b83dd4b3583a457b22a38af1a38cb4d930f7b61b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL on reading: a message moves no money that only it can move; it sits in a Safe that one owner moves directly (safe-owner, safe-threshold). Impact corrected to liveness. Checks re-ran."
  claims: "8d994ec57816afc22699dc06a18b457d6c9abbcfdc4a2aa2877a147cff2ddf6c"
related: []
unfixed: third-party
checks:
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for:
  - notes
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - notes
- id: core
  call: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  has: 'c0fd8bde'
  says: 'the runtime code calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: no-upgrade
  selector: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: upgradeTo(address)
  absent: true
  says: 'there is no upgrade function'
  for:
  - justification
  - evidence-2
- id: no-upgrade2
  selector: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: 'there is no upgrade-and-call function'
  for:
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
  - evidence-2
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
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: safe
  call: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: 'wallet()(address)'
  is: '0xb3b1eae30b469588bd9dd8ebad57a54817515233'
  says: "the contract works for this Safe"
  for: [what, justification, notes]
- id: safe-owner
  call: '0xb3b1eae30b469588bd9dd8ebad57a54817515233'
  fn: 'isOwner(address)(bool)'
  args: ['0xd1c8a7e703e83ecfabe24b0171c4b2aac48d6b71']
  is: 'true'
  says: "one account owns the Safe"
  for: [what, justification, action, notes]
- id: safe-threshold
  call: '0xb3b1eae30b469588bd9dd8ebad57a54817515233'
  fn: 'getThreshold()(uint256)'
  is: '1'
  says: "one signature moves the money in the Safe"
  for: [what, justification, action, notes]
- id: flag
  selector: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: 'funded(bytes32)'
  says: "the contract records which requests are funded"
  for: [what, notes]
- id: coverage
  selector: '0xad6b278c5caee2ff4dbc9b67115b96fafb9cf8ab'
  fn: 'depositCoverage(uint256)'
  says: "depositCoverage takes the caller's own money"
  for: [notes]
---

## What happens

This gateway marks a request as funded when a Wormhole message says so. The money sits in a Safe that its one owner can move directly. Once seven of the 19 guardians' accounts take real code, no request is marked any more, but nothing locks. The verifier is fixed.

## Evidence

- [Contract](code/6f1e0ebc4ff9118f4619c907b71a80ccc45a9030ecee27e8e1bdb728b2c35400.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/6f1e0ebc4ff9118f4619c907b71a80ccc45a9030ecee27e8e1bdb728b2c35400.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

A message only sets a flag (funded). The one transfer in the code, in depositCoverage, takes the caller's own USDC to the Safe.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH back to INFORMATIONAL, impact liveness (was funds-locked): no money depends on a message here, and the Safe's owner moves what the Safe holds.
