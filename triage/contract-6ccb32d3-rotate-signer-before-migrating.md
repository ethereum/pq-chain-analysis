---
id: contract-6ccb32d3-rotate-signer-before-migrating
format: 2
title: "Users' bridged tokens are stuck if seven Wormhole guardians take real code"
status: candidate
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live admin upgrades it."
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
action: "Upgrade the implementation to a replaceable verifier before any Wormhole guardian account takes real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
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
  - evidence-3
  - action
  - upgradeable
  - admin
- id: admin-owner
  call: '0xabd3b7bad1256cfa03b54454e6988c69663a199d'
  fn: owner()(address)
  is: '0xb741a35956aa2365c767734a5ad6b8b60a41f8dd'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xfb133585e9e4a0d4437466de6f0d6db45a30e575'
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
- id: recover
  call: '0x6ccb32d31c3459a2346e3046e35c0b9712cea002'
  data: '0x069c9fae000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x'
  says: 'recoverTokens(USDT, 0) runs with no message; the bytecode pays the address in slot 1'
  for:
  - what
  - notes
- id: recover-to
  storage: '0x6ccb32d31c3459a2346e3046e35c0b9712cea002'
  slot: '0x1'
  is: '0x000000000000000000000000b741a35956aa2365c767734a5ad6b8b60a41f8dd'
  says: 'recoverTokens pays 0xb741a359, the account that owns the proxy admin'
  for:
  - notes
- id: actor
  code: "0xb741a35956aa2365c767734a5ad6b8b60a41f8dd"
  is: empty
  says: "the proxy admin's owner is a plain account without code"
  for: [justification, action, notes]
- id: upgrade-runs
  call: "0xabd3b7bad1256cfa03b54454e6988c69663a199d"
  data: "0x9623609d0000000000000000000000006ccb32d31c3459a2346e3046e35c0b9712cea002000000000000000000000000fb133585e9e4a0d4437466de6f0d6db45a30e57500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb741a35956aa2365c767734a5ad6b8b60a41f8dd"
  is: "0x"
  says: "an upgrade call from the owner goes through"
  for: [justification, action, notes]
- id: upgrade-refused
  call: "0xabd3b7bad1256cfa03b54454e6988c69663a199d"
  data: "0x9623609d0000000000000000000000006ccb32d31c3459a2346e3046e35c0b9712cea002000000000000000000000000fb133585e9e4a0d4437466de6f0d6db45a30e57500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: actor-live
  nonce: "0xb741a35956aa2365c767734a5ad6b8b60a41f8dd"
  min: 185
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recoverTokens runs with no message (call ok) and pays slot 1, 0xb741a359, the proxy admin's owner, so impact liveness; only an upgrade replaces the fixed Wormhole core"
  claims: "167e7ce47e1310569d4e0b70b5fc21735754af92314e9a147dacd89861092a25"
---

## What happens

This bridge adaptor passes on tokens users sent from other chains only with a verified Wormhole message. Once seven of the 19 guardians' accounts have real code, no message passes, and users can't make a guardian vouch. Its one recovery function pays the operator. Only an upgrade can still help.

## Evidence

- [Proxy](https://etherscan.io/address/0x6ccb32d31c3459a2346e3046e35c0b9712cea002#code) runs the [implementation](code/415b85e11adf466a0e9a77d63f3cbec1a3bf2ae21200279faa1d25f1754e1a75.sol).
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x6ccb32d31c3459a2346e3046e35c0b9712cea002#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

The implementation's recoverTokens (0x069c9fae) moves up to the token balance to the address in storage slot 1, 0xb741a359, the same account that owns the proxy admin, without any Wormhole message. The decompiled implementation and a path walk of its bytecode agree: anyone may call it, and the payee is fixed in storage. Funds can leave only to the operator, which users can't make pay them: impact funds-locked.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): recoverTokens pays only the operator's account, whose choice to pass it on is no way out for users. Rated like wormholebridge-4800c8d6 and securitizebridge-56cf2ea9, which their live admin can also upgrade.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.
- recoverTokens runs today with no message, and its payee is read from storage.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.
- 2026-12-21: #4222 (third reader): confirmed; recoverTokens sweeps tokens to the proxy admin's owner without a message, so impact liveness.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the owner and its upgrade are now read (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
