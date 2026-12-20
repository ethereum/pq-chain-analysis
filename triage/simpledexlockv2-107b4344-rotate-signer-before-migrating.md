---
id: simpledexlockv2-107b4344-rotate-signer-before-migrating
format: 2
title: SimpleDexLockV2 releases stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the verifier is fixed in the code.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x107b4344348f6c1d04138b6dc1649d49de08f8db"
  name: "SimpleDexLockV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x107b4344348f6c1d04138b6dc1649d49de08f8db#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdcfc2b8890e95028a018f3499d4e5b3a1a452501"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Deploy a successor before any Wormhole guardian account takes real code; this contract cannot change its verifier.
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
  call: '0x107b4344348f6c1d04138b6dc1649d49de08f8db'
  fn: WORMHOLE()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x107b4344348f6c1d04138b6dc1649d49de08f8db'
  file: src/SimpleDexLockV2.sol
  line: 277
  has: '(IWormhole.Vm memory vm, bool valid, string memory reason) = WORMHOLE.parseAndVerifyVM('
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x107b4344348f6c1d04138b6dc1649d49de08f8db'
  file: src/SimpleDexLockV2.sol
  line: 30
  has: 'IWormhole public immutable WORMHOLE;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-2
- id: no-setter
  selector: '0x107b4344348f6c1d04138b6dc1649d49de08f8db'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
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

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The Wormhole verifier is fixed in the code.

## Evidence

- [Contract](https://etherscan.io/address/0x107b4344348f6c1d04138b6dc1649d49de08f8db#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x107b4344348f6c1d04138b6dc1649d49de08f8db#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### Questions

- refund (line 327) returns a locked order to its user after the deadline with no message, so users keep their
  funds; the solver that delivered on Solana is the one releaseFunds would pay. Is impact funds-loss for the solver,
  or liveness?

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): facts and quorum wording corrected; kept a candidate on whose loss it is (users refund after the deadline).
