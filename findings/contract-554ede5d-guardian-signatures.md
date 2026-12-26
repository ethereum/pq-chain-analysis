---
id: contract-554ede5d-guardian-signatures
format: 2
title: "Safe module pays USDT out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures make the Safe pay out; the Safe can remove the module by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x554ede5dd9f584112dc386e28eba08844991d4ed"
  name:
  project:
  label:
  code: decompiled
  code_url: code/fa90d3b984e138be4c0133cab5548c2657f45cb8d360a579327943f28bf8158d.sol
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
action: "Disable this module on the Safe, or pause it, before a quantum computer can forge the guardians' signatures."
evidence_level: source
checks:
- id: "core"
  call: "0x554ede5dd9f584112dc386e28eba08844991d4ed"
  fn: "wormholeCore()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x554ede5dd9f584112dc386e28eba08844991d4ed"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "execute-fn"
  selector: "0x554ede5dd9f584112dc386e28eba08844991d4ed"
  fn: "execute(bytes)"
  says: "the module executes a payment on a message"
  for: [what, evidence-1, justification]
- id: "module-on"
  call: "0x7d2359b0d95516083bca894b4fa4262f4d4b8618"
  fn: "isModuleEnabled(address)(bool)"
  args: ["0x554ede5dd9f584112dc386e28eba08844991d4ed"]
  is: true
  says: "the Safe trusts this module at the block"
  for: [what, evidence-1, whose]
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
- id: "disable-module"
  call: "0x7d2359b0d95516083bca894b4fa4262f4d4b8618"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000554ede5dd9f584112dc386e28eba08844991d4ed"
  from: "0x7d2359b0d95516083bca894b4fa4262f4d4b8618"
  is: "0x"
  says: "the Safe can remove the module by a direct call"
  for: [justification, action]
- id: "disable-module-other"
  call: "0x7d2359b0d95516083bca894b4fa4262f4d4b8618"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000554ede5dd9f584112dc386e28eba08844991d4ed"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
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
  note: "tools/verify_card.py, another model, from --prepare: the decompiled execute pays the Safe's funds to the recipient the message names, and the Safe's own gates (setPaused and disableModule) pass only for the Safe"
  claims: "9f1f5fec13c09475ea5991c00b234bad65653741292a67a86e07566fe916d546"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-554ede5d-rotate-signer-before-migrating
---

## What happens

This module of a Safe pays the Safe's USDT to the recipient named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can make the Safe pay everything it holds in USDT.

## Evidence

- [execute](code/fa90d3b984e138be4c0133cab5548c2657f45cb8d360a579327943f28bf8158d.sol) has Wormhole's core bridge verify a message, then has the [Safe](https://etherscan.io/address/0x7d2359b0d95516083bca894b4fa4262f4d4b8618) pay the recipient it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. execute takes a message and the exact message fee, calls the core bridge's parseAndVerifyVM, checks the source, the asset, the recipient and the expiry, and pays through the Safe's module call. The Safe is the only caller of setPaused and can disable the module. No function changes the core bridge's address. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The Safe's own guard is the setPaused call and the Safe's disableModule, both only the Safe's; they stop the module but change no check, and no call switches the core bridge's address. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification, and the Safe can move its own funds out from under the module.

### Checks

- eth_getCode at block 26,700,000: 9,913 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x554ede5dd9f584112dc386e28eba08844991d4ed: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the module holding the money itself: the Safe does.
- Ruled out: a balance-move replay of the execute: the message binds the source, asset, recipient and expiry and the payment runs through the Safe's module call, so the payout proof is the decompiled path beside the Safe's module-enabled read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the Safe's setPaused and disableModule gates read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
