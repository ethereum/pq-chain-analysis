---
id: swiftdest-3b16055b-rotate-signer-before-migrating
format: 2
title: SwiftDest settlements stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the owner cannot replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3b16055bba95a36925b02819a07de8ff1f35476f"
  name: "SwiftDest"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b16055bba95a36925b02819a07de8ff1f35476f#code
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
action: Deploy a successor before any Wormhole guardian account takes real code; the owner cannot change the verifier.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: users' fulfilOrder verifies through auctionVerifier (SwiftDest.sol 68), which the contract guardian replaces by a direct, guardian-only setAuctionConfig (579), and the one Wormhole-core path is rescue (267), which only that guardian sends; the contract holds nothing by design. Read by #4017."
related: []
checks:
- id: core
  call: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  file: src/swift/SwiftDest.sol
  line: 267
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(wormhole).parseAndVerifyVM(encodedVm);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  file: src/swift/SwiftDest.sol
  line: 27
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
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
- id: auction-path
  source: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  file: src/swift/SwiftDest.sol
  line: 68
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(auctionVerifier).parseAndVerifyVM(encodedVm);'
  says: 'fulfilOrder verifies its message through auctionVerifier, not the fixed Wormhole core'
  for:
  - notes
- id: auction-setter
  source: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  file: src/swift/SwiftDest.sol
  lines:
  - 579
  - 580
  has: 'function setAuctionConfig(address _auctionVerifier, uint16 _auctionChainId, bytes32 _auctionAddr) public { if (msg.sender != guardian) {'
  says: 'the guardian replaces auctionVerifier by a direct call'
  for:
  - notes
- id: rescue-guardian
  source: '0x3b16055bba95a36925b02819a07de8ff1f35476f'
  file: src/swift/SwiftDest.sol
  lines:
  - 263
  - 264
  has: 'function rescue(bytes memory encodedVm) public { if (msg.sender != guardian) {'
  says: 'the Wormhole-core path, rescue, is sent only by the guardian'
  for:
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The owner cannot replace the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x3b16055bba95a36925b02819a07de8ff1f35476f#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x3b16055bba95a36925b02819a07de8ff1f35476f#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- Covered: fulfilOrder checks through auctionVerifier (line 68), which setAuctionConfig (579) lets the guardian
  replace directly; rescue (263-267), the one Wormhole-core path, only the guardian sends.
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): covered: the users' path has a verifier the guardian replaces directly; moved to fixed/.
