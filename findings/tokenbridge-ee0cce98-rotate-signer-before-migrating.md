---
id: tokenbridge-ee0cce98-rotate-signer-before-migrating
format: 2
title: TokenBridge releases stop if Wormhole guardians take real code
status: confirmed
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
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the implementation to a replaceable verifier before any Wormhole guardian account takes real code.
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
  note: "tools/verify_card.py, another model, from --prepare: the contract verifies its messages through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "2c7cc61734e00fe596a816d29e0ecbd97e46638b0d526d1224ad546f71a8ee21"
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
  - upgradeable
  - admin
  - evidence-3
  - action
- id: admin-owner
  call: '0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  fn: owner()(address)
  is: '0x84ecf06572ffcf2d445832eda18d7d43a9c88e77'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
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
- id: pays-users
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  line: 188
  has: 'SafeToken.safeTransfer(out.dstToken, out.dstUser, amt);'
  says: 'a verified message pays the bridged tokens to the user it names, so what the bridge holds is its users'
  for:
  - whose
- id: owner-withdraw
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  lines:
  - 207
  - 208
  has: 'function withdrawEmergency(address token_, address to, uint256 value) external onlyOwner { SafeToken.safeTransfer(token_, to, value);'
  says: 'the owner moves any token out by a direct call'
  for:
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. Only an implementation upgrade could replace the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- Not locked: the owner moves any token out with withdrawEmergency (lines 207-208), so the stopped path costs
  users time (impact liveness); what it holds pays out to users (line 188).
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum, and impact liveness, since the owner's withdrawEmergency moves funds.
