---
id: wormholeexecutoradapter-302e8608-guardian-signatures
format: 2
title: "Clovis withdrawals run on forgeable Wormhole guardian signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures order vault payouts; the admin can switch that rule off by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe"
  name: "WormholeExecutorAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe#code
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
action: "Switch the one-confirmation rule off, and require a second, post-quantum confirmation before the controller acts."
evidence_level: source
checks:
- id: "match"
  source: "0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe"
  file: "lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol"
  line: 357
  has: "signatory != guardian"
  says: "each recovered address must be the guardian at its index"
  for: [what, evidence-1, justification]
- id: "core"
  bytecode: "0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe"
  has: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the adapter's code holds Wormhole's core bridge as the source of the guardians"
  for: [what, evidence-1]
- id: "forward"
  source: "0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe"
  file: "src/protocol/mba/adapters/WormholeExecutorAdapter.sol"
  line: 232
  has: "_onMessageReceived(bytes(payload), evmSourceChain);"
  says: "a verified message is passed to the controller"
  for: [what, evidence-1]
- id: "preset"
  call: "0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4"
  fn: "getDestPreset(bytes32)((bytes32,bytes32,uint256,address[],uint256,bool))"
  args: ["0x245160aaa4d177fe38d4ba326f944f3a2c06922a24bcab9340da14a240524dd7"]
  is: ["0x245160aaa4d177fe38d4ba326f944f3a2c06922a24bcab9340da14a240524dd7", "0x526567756c617246617374000000000000000000000000000000000000000000", 8453, ["0x6f9873663918945A9Dc779CACFbaa34488203251", "0x302E8608F1e64Af7b5F49bcbcD03f5Ae22fa5EBe"], 1, true]
  says: "the rule for messages from Base lists this adapter and needs one confirmation"
  for: [what, evidence-1, justification]
- id: "draw"
  source: "0x1b8952087e9321203c70ce2462458ebb4f6b5146"
  file: "src/protocol/underlyingManager/SpokeUnderlyingManager.sol"
  line: 598
  has: "DrawResult memory result = VAULT.draw(assetAddr, outputAmount, recipientAddr, true);"
  says: "the withdrawal handler has the vault pay the recipient in the message"
  for: [what, evidence-1]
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
- id: "disable-preset"
  call: "0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4"
  data: "0x5f11c589245160aaa4d177fe38d4ba326f944f3a2c06922a24bcab9340da14a240524dd7"
  from: "0x73613dd88cfe485f3b92463d9a70d162c02edd93"
  is: "0x"
  says: "the admin can switch this one-confirmation rule off"
  for: [justification, action]
- id: "disable-preset-other"
  call: "0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4"
  data: "0x5f11c589245160aaa4d177fe38d4ba326f944f3a2c06922a24bcab9340da14a240524dd7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [justification, action]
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
  claims: "1ee8cbb57ae1a82769b1dc9dc5ba49271b38b1a45aabb6e698b9a287c6a34553"
related:
- wormhole-98f3c9e6-guardian-signatures
- wormholeexecutoradapter-302e8608-rotate-signer-before-migrating
---

## What happens

This adapter passes Wormhole messages to Clovis's message controller, which acts on one confirmation for messages from Base and has the vault pay withdrawals. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take vault funds.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe#code) checks the guardians' signatures and passes the message to the [controller](https://etherscan.io/address/0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4), whose rule for Base needs one confirmation.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

The adapter verifies the guardian signatures itself with the Wormhole SDK (ecrecover, against the core bridge's current set) and calls the controller's receiveMessage. The controller's preset for messages from Base lists two adapters, this one among them, and a quorum of one. Its handler for withdrawals, 0x563c16a7, then has the Clovis vault pay the recipient in the message. The admin role removes an adapter or changes a preset. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 8,513 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe: verified, name WormholeExecutorAdapter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the other adapters having to agree: the preset's quorum is one.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
