---
id: wormholebridgeadapter-eaae496b-rotate-signer-before-migrating
format: 2
title: Bridge adapter messages stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live admin upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  name: "WormholeBridgeAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeaae496bcda93cccd3fd6ff6096347979e87b153#code
  proxy_of: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf2f1acbe0ba726fee8d75f3e32900526874740bb"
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
  claims: "8b9152a4dcfaa1f1869c8e1a742570203a389def349b91829dc9af26dfe04da3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users whose transfer is on its way lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "9625f76868f3bce6b28fd04e35175b4d54557de6d0c5cd6a1049f746a77473a6"
related: []
unfixed: third-party
checks:
- id: impl
  storage: '0xeaae496bcda93cccd3fd6ff6096347979e87b153'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000069378b0461fd945a5ad105c2dbe45936f703e606'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0xeaae496bcda93cccd3fd6ff6096347979e87b153'
  fn: coreBridge()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x69378b0461fd945a5ad105c2dbe45936f703e606'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol
  line: 136
  has: '(CoreBridgeVM memory vm, bool valid, string memory reason) = ICoreBridge(coreBridge).parseAndVerifyVM(encodedMessage);'
  says: 'the implementation accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0x69378b0461fd945a5ad105c2dbe45936f703e606'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/BridgeAdapter.sol
  line: 105
  has: 'function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }'
  says: 'the implementation authorizes upgrades by the default admin role'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-role
  call: '0xeaae496bcda93cccd3fd6ff6096347979e87b153'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf2f1acbe0ba726fee8d75f3e32900526874740bb'
  is: true
  says: 'the default admin role is held by a live account'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: no-setter
  selector: '0x69378b0461fd945a5ad105c2dbe45936f703e606'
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

- [Contract](https://etherscan.io/address/0xeaae496bcda93cccd3fd6ff6096347979e87b153#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xeaae496bcda93cccd3fd6ff6096347979e87b153#code) can only be replaced by an implementation upgrade.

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
