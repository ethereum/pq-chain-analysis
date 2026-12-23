---
id: contract-f4830e4f-rotate-signer-before-migrating
format: 2
title: WormholeMessenger delivery stops if guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the verifier is fixed in the code.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 2
  whose: operator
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawGasTokens (0x1268cee8) is owner-only and pays the owner 0x01a49407, so the ETH is the operator's and impact liveness; the Wormhole core is fixed in the messenger"
  claims: "7b01b0409f99e293989080c979fc73fdeb66c31c348d41b9c0da5f133d8e1715"
related: []
unfixed: third-party
checks:
- id: core
  call: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the messenger reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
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
- id: withdraw
  selector: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: withdrawGasTokens(uint256)
  says: 'the runtime exposes withdrawGasTokens, which the decompiled code limits to the owner and pays to it'
  for:
  - whose
  - notes
- id: owner
  call: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: owner()(address)
  is: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  says: 'the owner is the operator account named as admin'
  for:
  - whose
  - admin
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The Wormhole verifier is fixed in the code.

## Evidence

- [Contract](code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

withdrawGasTokens (0x1268cee8) is owner-only and sends the requested ETH to the caller, so the ETH the messenger holds is the operator's gas money and the owner can take it out without any message: whose operator, impact liveness.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.
- withdrawGasTokens and the live owner are checked on chain.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): read; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-21: #4222 (third reader): confirmed; withdrawGasTokens is owner-only and pays the owner, so whose operator and impact liveness.
