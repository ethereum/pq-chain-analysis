---
id: tokenbridge-ee0cce98-rotate-signer-before-migrating
format: 2
title: TokenBridge releases stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only an upgrade can replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code
  proxy_of: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
value:
  usd: 49
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Upgrade the implementation to a replaceable verifier before any Wormhole guardian account takes real code.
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
- id: impl
  storage: '0xee0cce9859a90fa6e2b7518205bef4c799b716d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0xee0cce9859a90fa6e2b7518205bef4c799b716d7'
  fn: wormhole_core_bridge_address()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  line: 165
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = core_bridge.parseAndVerifyVM(encodedToken);'
  says: 'the implementation accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: admin
  storage: '0xee0cce9859a90fa6e2b7518205bef4c799b716d7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  says: 'the proxy admin can upgrade the implementation'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  fn: owner()(address)
  is: '0x84ecf06572ffcf2d445832eda18d7d43a9c88e77'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-2
- id: no-setter
  selector: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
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

This contract verifies Wormhole messages before it acts. Relayers submit guardian signatures, so a guardian account with real code cannot vouch and the message path stops. Only an implementation upgrade could replace the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian account with real code cannot vouch for a signature, so the path stops for users. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
