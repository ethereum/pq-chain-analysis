---
id: wormholesrimplementation-2827eff8-rotate-signer-before-migrating
format: 2
title: Superform broadcasts stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the one-time Wormhole setter is spent.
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
impact: funds-locked
action: Deploy a successor before any Wormhole guardian account takes real code; the one-time setter is already spent.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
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
  - justification
  - evidence-2
- id: already-set
  call: '0x2827eff89affacf9e80d671bca6decf7dbdccaca'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the one-time setter has already stored Wormhole core'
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
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The one-time Wormhole setter is already spent.

## Evidence

- [Contract](https://etherscan.io/address/0x2827eff89affacf9e80d671bca6decf7dbdccaca#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x2827eff89affacf9e80d671bca6decf7dbdccaca#code) is a one-time setter that has already stored Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The one-time Wormhole setter is already spent. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The one-time Wormhole setter is already spent.

### Questions

- receiveMessage is onlyWormholeVAARelayer: only Superform's own relayer sends it. Does ruling 3 on #3442 (the
  operator sends) cover it, when the signers are Wormhole's guardians, not Superform's?

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate on whether a sender gate held by the app (not the signers) is covered.
