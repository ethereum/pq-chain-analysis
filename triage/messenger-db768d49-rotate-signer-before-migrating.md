---
id: messenger-db768d49-rotate-signer-before-migrating
format: 2
title: Messenger delivery stops if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the verifier is fixed in the code.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdb768d496543cb319adbb1eb17b92461f7dcc176"
  name: "Messenger"
  project:
  label:
  code: decompiled
  code_url: code/2ed83b29ef3ccdf7057b78318a566d1ea5332600a307d5eca2707427a1ac8a2d.sol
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
action: Deploy a successor before any Wormhole guardian account takes real code; this contract cannot change its verifier.
evidence_level: bytecode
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
  storage: '0xdb768d496543cb319adbb1eb17b92461f7dcc176'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000098f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the messenger stores Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xdb768d496543cb319adbb1eb17b92461f7dcc176'
  has: 'c0fd8bde'
  says: 'the runtime code calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xdb768d496543cb319adbb1eb17b92461f7dcc176'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-2
- id: no-upgrade
  selector: '0xdb768d496543cb319adbb1eb17b92461f7dcc176'
  fn: upgradeTo(address)
  absent: true
  says: 'there is no upgrade function'
  for:
  - justification
  - evidence-2
- id: no-upgrade2
  selector: '0xdb768d496543cb319adbb1eb17b92461f7dcc176'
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

This contract verifies Wormhole messages before it acts. Relayers submit guardian signatures, so a guardian account with real code cannot vouch and the message path stops. The Wormhole verifier is fixed in the code.

## Evidence

- [Contract](code/2ed83b29ef3ccdf7057b78318a566d1ea5332600a307d5eca2707427a1ac8a2d.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/2ed83b29ef3ccdf7057b78318a566d1ea5332600a307d5eca2707427a1ac8a2d.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian account with real code cannot vouch for a signature, so the path stops for users. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
