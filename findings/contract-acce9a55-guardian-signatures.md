---
id: contract-acce9a55-guardian-signatures
format: 2
title: "Yield withdrawals follow forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures approve withdrawals of the pooled USDC; Wormhole's guardians can still change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xacce9a55f79cda14027e37ab4aa8686c32c05938"
  name:
  project:
  label:
  code: decompiled
  code_url: code/042168709b5903f5c40b812972788ccec5af817364b03b705c89ac2628ebfbdb.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the yield contract at a verifier with post-quantum signatures, or withdraw the USDC before such a computer exists."
evidence_level: source
checks:
- id: "core"
  call: "0xacce9a55f79cda14027e37ab4aa8686c32c05938"
  fn: "wormholeCore()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xacce9a55f79cda14027e37ab4aa8686c32c05938"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "verify-fn"
  selector: "0xacce9a55f79cda14027e37ab4aa8686c32c05938"
  fn: "verifyAndConsumeMessage((bytes32,bytes32,address,uint32,bytes32,bytes32,bytes32,bytes32,bytes32,uint32,bytes32,bytes32,bytes32,bytes32,uint256,uint256,uint256,uint64,uint64,bytes32,bool),bytes)"
  says: "the yield contract asks this function"
  for: [evidence-1, notes]
- id: "real-tx"
  tx: "0x39c6e7d82676de1565f0a545a4922c10e515e508cbc256c22e74d4bfdf2f0a4d"
  to: "0x78121b75c94254b1a3b3ef803dc7534769b18aaf"
  ok: true
  says: "the yield contract made a real withdrawal after a guardian-signed message"
  for: [what, evidence-1, notes]
- id: "real-pay"
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ba2ce9add4b4fe0ab4ae68918b2ecbcb300f6f5c"]
  from: 25785767
  to: 25785767
  min: 1
  says: "the same transaction burned the Aave position behind it"
  for: [what, evidence-1, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay or mint path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "aeae1bbdb43246fcc03b979663a11e2709921a93fdcda348eae5971f957a336c"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-acce9a55-rotate-signer-before-migrating
---

## What happens

This verifier tells a yield contract that a withdrawal was approved on another chain, and that contract then takes USDC out of Aave and sends it on. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can approve withdrawals.

## Evidence

- [verifyAndConsumeMessage](code/042168709b5903f5c40b812972788ccec5af817364b03b705c89ac2628ebfbdb.sol) has Wormhole's core bridge verify a message; the [yield contract](https://etherscan.io/address/0x78121b75c94254b1a3b3ef803dc7534769b18aaf) then releases the USDC it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. executeVerifiedWithdrawal on the yield contract calls verifyAndConsumeMessage here, which has the core bridge verify the message and compares it with the withdrawal. In the transaction cited in the checks the yield contract then withdrew USDC from Aave and bridged it through Circle. No function of this verifier changes the core bridge's address. Whether the yield contract's owner can name another verifier was not established, so the rating rests on the guardians. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 4,789 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xacce9a55f79cda14027e37ab4aa8686c32c05938: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: this verifier holding money: the yield contract does.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
