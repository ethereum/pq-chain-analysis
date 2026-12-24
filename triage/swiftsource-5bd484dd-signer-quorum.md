---
id: swiftsource-5bd484dd-signer-quorum
format: 2
title: "Swap source contract refunds orders on forgeable Wormhole guardian signatures"
status: candidate
severity: MEDIUM
justification: "Forged guardian keys release locked orders; Wormhole's core can change its check, or a new contract replace it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  name: "SwiftSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 684
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a source contract that checks a post-quantum attestation for releases."
evidence_level: source
checks:
- id: "core"
  call: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract reads Wormhole core as its verifier"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 259
  has: "(vm, valid,reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "the contract accepts a message only after Wormhole verifies its guardian signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "immutable"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 30
  has: "IWormhole public immutable wormhole;"
  says: "the Wormhole verifier is fixed at construction"
  for:
  - evidence-3
  - justification
- id: "no-setter"
  selector: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "setWormhole(address)"
  absent: true
  says: "there is no external Wormhole setter"
  for:
  - evidence-3
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "idx"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "8"
  says: "the current guardian set is set 8"
  for:
  - notes
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"]
  is: "649525280"
  says: "the contract holds this USDC balance"
  for:
  - what
  - whose
- id: "balance-1"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"]
  is: "21979302483198922"
  says: "the contract holds this WETH balance"
  for:
  - what
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- swiftsource-5bd484dd-rotate-signer-before-migrating
---

## What happens

This contract locks the tokens of users' cross-chain swap orders. It releases or refunds them on a Wormhole message, which needs ECDSA signatures of 13 of 19 guardians. A quantum attacker who derives 13 keys can release locked orders to itself.

## Evidence

- [The contract](https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code) acts on a message only after the Wormhole core verifies it.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The core's address is [fixed](https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code) in the code, and there is no setter.

## Reviewer notes

### Mechanism

Each release path calls parseAndVerifyVM on the immutable core and checks the emitter, then pays the locked tokens. The core is a proxy its guardians can upgrade. Rated MEDIUM (exposure rubric, step 3): the guardians acting together, or a new deployment that orders move to.

### Checks

- eth_getCode at block 26,700,000: 22,504 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x5bd484dde8db2f79782edbc76f0c3c405d1ff350: verified, name SwiftSource
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $684
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
