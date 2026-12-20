---
id: galntpool-33a48e64-rotate-signer-before-migrating
format: 2
title: GallantPool releases stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only an upgrade can replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"
  name: "GalntPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4#code
  proxy_of: "0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49"
value:
  usd: 31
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
  note: "tools/verify_card.py, another model, from --prepare: unlocks verify through the Wormhole core with its 13-of-19 guardian quorum, submitted by anyone; only an owner upgrade replaces the verifier, named in the action; providers withdraw liquidity directly, so impact is liveness; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "9a8fabbbbb972fbb2c472747a771d3df18501bb849698c22ee4a0adff6920fae"
related: []
unfixed: third-party
checks:
- id: impl
  storage: '0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c5174fc20aedd142b6615ad41cd2e018b4f35ac6'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6'
  file: contracts/GallantPool.sol
  line: 194
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVM);'
  says: 'the implementation accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: admin
  storage: '0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000c94e526b2d597702c8fc10dabf7aaacaf89c2d49'
  says: 'the proxy admin can upgrade the implementation'
  for:
  - justification
  - upgradeable
  - admin
  - evidence-3
  - action
- id: admin-owner
  call: '0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49'
  fn: owner()(address)
  is: '0xd937666c647b2723a5b000e9ee1d461ff3dbee70'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6'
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
- id: balance-0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4'
  is: '30512312'
  says: 'the contract holds this USDC balance'
  for:
  - notes
  - whose
- id: lp-exit
  source: '0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6'
  file: contracts/GallantPool.sol
  line: 125
  has: 'function removeLiquidity(uint256 _lpAmount) external {'
  says: 'a liquidity provider withdraws its liquidity by a direct call, with no message'
  for:
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. Only an implementation upgrade could replace the Wormhole verifier.

## Evidence

- [Contract](https://etherscan.io/address/0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- Not locked: the pool's tokens are its liquidity providers', who withdraw them with removeLiquidity (line 125)
  without a message; only inbound transfers wait (impact liveness).
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; quorum wording corrected, and impact liveness, since providers withdraw directly.
