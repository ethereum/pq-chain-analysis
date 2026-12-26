---
id: wormholebridge-4800c8d6-rotate-signer-before-migrating
format: 2
title: WormholeBridge releases stop if guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live admin upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  name: "WormholeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4800c8d6ba7176f084004c0294320b634e3476f8#code
  proxy_of: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x30848e3801317d91ed6aad4c67afc5fb81b02d68"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Upgrade the implementation to a replaceable verifier before any Wormhole guardian account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract verifies its messages through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "87dec32adc1b8432ec6ab7551306a449efb71cb57471426b7edbd843b22faff6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users whose transfer is on its way lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "fb387ca36fc2dec59a5c2e51f96a838c04944f4e6f426a5f6ae4b23ae646990d"
related: []
unfixed: third-party
checks:
- id: impl
  storage: '0x4800c8d6ba7176f084004c0294320b634e3476f8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a59c1d585053ebbc74ba43bc0e6891522a92e22'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0x4800c8d6ba7176f084004c0294320b634e3476f8'
  fn: wormholeCoreBridge()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the bridge reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x0a59c1d585053ebbc74ba43bc0e6891522a92e22'
  file: src/bridging/wormhole/WormholeBridge.sol
  line: 77
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = wormholeCoreBridge.parseAndVerifyVM(_vaa);'
  says: 'the implementation accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0x0a59c1d585053ebbc74ba43bc0e6891522a92e22'
  file: src/bridging/wormhole/WormholeBridge.sol
  line: 52
  has: 'function _authorizeUpgrade(address) internal override onlyOwner { }'
  says: 'the implementation authorizes upgrades by its owner'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0x4800c8d6ba7176f084004c0294320b634e3476f8'
  fn: owner()(address)
  is: '0x30848e3801317d91ed6aad4c67afc5fb81b02d68'
  says: 'the proxy owner can authorize an upgrade'
  for:
  - justification
  - upgradeable
  - admin
  - evidence-3
  - action
- id: no-setter
  selector: '0x0a59c1d585053ebbc74ba43bc0e6891522a92e22'
  fn: setWormhole(address)
  absent: true
  says: 'the implementation has no external Wormhole setter'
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
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. Only an implementation upgrade could replace the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x4800c8d6ba7176f084004c0294320b634e3476f8#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x4800c8d6ba7176f084004c0294320b634e3476f8#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum (seven migrated guardians stop the path, one does not).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users whose transfer is on its way lose; only the live admin's upgrade prevents it.
