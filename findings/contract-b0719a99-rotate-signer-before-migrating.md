---
id: contract-b0719a99-rotate-signer-before-migrating
format: 2
title: WormholeMessenger delivery stops if guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: "It stops if seven guardians' accounts take real code, but no transfer depends on it: the bridge uses another messenger."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb0719a996310968f0a0d62119ddc680f89965e58"
  name:
  project:
  label:
  code: decompiled
  code_url: code/35c4b1eda7eae92016d7a2fc34dff0f2d718d39ed5cbb62974f4ae6dbac82b52.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd71d4811667fa1e23bf42b55a5fdde030a71837b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep this messenger out of use; the bridge's owner has already set another one."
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
  claims: "777cf1666246c0fc5228fdcf8e090c2cbe5b903fd8755cf105239c2e43082f59"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: No bridge asks this messenger any more: the one that did names another at the block. No transfer waits on it, so liveness and INFORMATIONAL."
  claims: "3f50910de18f3790afc8140e665f27b3d4071aa4192c4ff836ed7f389c0f7bd3"
related: []
unfixed: third-party
checks:
- id: core
  call: '0xb0719a996310968f0a0d62119ddc680f89965e58'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the messenger reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xb0719a996310968f0a0d62119ddc680f89965e58'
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
- id: bridge-then
  call: '0xa314330482f325d38a83b492ef6b006224a3bea9'
  fn: wormholeMessenger()(address)
  is: '0xb0719a996310968f0a0d62119ddc680f89965e58'
  at: 15496773
  says: the bridge asked this messenger at block 15,496,773
  for:
  - what
  - notes
- id: bridge-now
  call: '0xa314330482f325d38a83b492ef6b006224a3bea9'
  fn: wormholeMessenger()(address)
  is: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  says: the bridge asks another messenger at the block
  for:
  - what
  - justification
  - action
  - notes
- id: no-upgrade
  selector: '0xb0719a996310968f0a0d62119ddc680f89965e58'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
---

## What happens

This messenger once told a bridge which Wormhole messages had arrived. The bridge now asks another messenger, so no transfer depends on this one. Once seven of the 19 guardians' accounts take real code it accepts no message, and nothing in it replaces the Wormhole verifier.

## Evidence

- [Contract](code/35c4b1eda7eae92016d7a2fc34dff0f2d718d39ed5cbb62974f4ae6dbac82b52.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/35c4b1eda7eae92016d7a2fc34dff0f2d718d39ed5cbb62974f4ae6dbac82b52.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: #5326: `impact` was funds-locked. Traces show one message received (block 15,496,772) and one bridge that read it, which uses another messenger now, so nobody's money waits: liveness, INFORMATIONAL kept under R3 (the owner, 2026-12-25). It looks like a retired copy.
