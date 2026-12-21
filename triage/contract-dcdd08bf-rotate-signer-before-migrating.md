---
id: contract-dcdd08bf-rotate-signer-before-migrating
format: 2
title: Moonbeam bridge releases stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only an upgrade can replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code
  proxy_of: "0xd1dc3517732c98502b5c1ba2389aca9e9016d89a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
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
  storage: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  has: 'c0fd8bde'
  says: 'the implementation calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: upgrade
  bytecode: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  has: '4f1ef286'
  says: 'the implementation exposes the upgrade-and-call selector'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  fn: owner()(address)
  is: '0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  says: 'the proxy owner can authorize an upgrade'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: no-setter
  selector: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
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

- [Proxy](https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code) runs the [implementation](code/aadf469f4a9c51347888f217c2d042a71a90c4d01d8f2983e638a7572c41e2ba.sol).
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code) can only be replaced by an implementation upgrade.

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
- 2026-12-21: #4222 (third reader): upgradeable answered (the implementation exposes upgradeToAndCall and its owner is live); a bytecode walk found no admin exit; kept a candidate with the narrower question below.

### Questions

- The decompiled implementation and a path walk of its bytecode found no value exit besides the message path, but the walk does not follow every branch. Does an admin path move funds?
