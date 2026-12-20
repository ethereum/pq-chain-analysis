---
id: contract-6ccb32d3-rotate-signer-before-migrating
format: 2
title: Bridge adaptor messages stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only an upgrade can replace the verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6ccb32d31c3459a2346e3046e35c0b9712cea002"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6ccb32d31c3459a2346e3046e35c0b9712cea002#code
  proxy_of: "0xfb133585e9e4a0d4437466de6f0d6db45a30e575"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xabd3b7bad1256cfa03b54454e6988c69663a199d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Upgrade the implementation to a replaceable verifier before any Wormhole guardian account takes real code.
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
- id: impl
  storage: '0x6ccb32d31c3459a2346e3046e35c0b9712cea002'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fb133585e9e4a0d4437466de6f0d6db45a30e575'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0x6ccb32d31c3459a2346e3046e35c0b9712cea002'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xfb133585e9e4a0d4437466de6f0d6db45a30e575'
  has: 'f235fae7'
  says: 'the implementation exposes the message entry point whose decompiled body calls parseAndVerifyVM'
  for:
  - what
  - evidence-1
- id: admin
  storage: '0x6ccb32d31c3459a2346e3046e35c0b9712cea002'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000abd3b7bad1256cfa03b54454e6988c69663a199d'
  says: 'the proxy admin can upgrade the implementation'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0xabd3b7bad1256cfa03b54454e6988c69663a199d'
  fn: owner()(address)
  is: '0xb741a35956aa2365c767734a5ad6b8b60a41f8dd'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-2
- id: no-setter
  selector: '0xfb133585e9e4a0d4437466de6f0d6db45a30e575'
  fn: setWormhole(address)
  absent: true
  says: 'the implementation has no external Wormhole setter'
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

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. Only an implementation upgrade could replace the Wormhole verifier.

## Evidence

- [Proxy](https://etherscan.io/address/0x6ccb32d31c3459a2346e3046e35c0b9712cea002#code) runs the [implementation](code/415b85e11adf466a0e9a77d63f3cbec1a3bf2ae21200279faa1d25f1754e1a75.sol).
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x6ccb32d31c3459a2346e3046e35c0b9712cea002#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.

### Questions

- The implementation is unverified and no decompiled code was read for this card, so whether the Wormhole path is the
  only release path, or an admin path also moves funds, is not established.
