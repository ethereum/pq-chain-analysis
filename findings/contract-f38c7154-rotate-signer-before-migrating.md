---
id: contract-f38c7154-rotate-signer-before-migrating
format: 2
title: SwiftDest settlements stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, open orders' deposits lock; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf38c71547af666f92595219631b6329d0fd663a4"
  name:
  project:
  label:
  code: decompiled
  code_url: code/5ccca2f1ab25aef4feb5f59ddac818cdf5a30a32e195ac0f9a192d2573100bf3.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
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
  claims: "45f6089885cee2968592efa36a79f5d4a8bd898b7730a316e1ac55ccd2a28d7a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: another party loses, nothing but the guardians' 13-of-19 vote (rotate, current-only) prevents it, and no single key is needed (19 keys at the block). Card corrected to say who loses. Checks re-ran."
  claims: "b787dd435bd1a366641baa40682e1d9d4e6e9e59f24f00f2b96fc141eee3002e"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "b74b1749dd4707698702b12fb353d44a27f67212ca2048308664acc729992e64"
related: []
unfixed: third-party
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [justification, action, notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [justification, action, notes]
- id: core
  call: '0xf38c71547af666f92595219631b6329d0fd663a4'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xf38c71547af666f92595219631b6329d0fd663a4'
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
- id: "calls-core"
  bytecode: "0xf38c71547af666f92595219631b6329d0fd663a4"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, notes]
- id: "unlocksingle-fn"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "unlockSingle(bytes)"
  says: "the contract unlocks one order on a message"
  for: [what, justification, notes]
- id: "unlockbatch-fn"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "unlockBatch(bytes)"
  says: "the contract unlocks a batch of orders on a message"
  for: [notes]
- id: "no-upgrade"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [justification, notes]
- id: "no-upgrade2"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [justification, notes]
- id: "pause-fn"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "setPause(bool)"
  says: "the guardian account can pause new orders"
  for: [notes]
- id: "refund-message"
  selector: "0xf38c71547af666f92595219631b6329d0fd663a4"
  fn: "refundOrder(bytes)"
  says: "a refund takes a message too"
  for: [what, justification, notes]
---

## What happens

This early Mayan Swift contract holds users' deposits for cross-chain swaps until a Wormhole message pays the solver or refunds the user. Whoever submits it can't make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes and the open deposits stay locked.

## Evidence

- [Contract](code/5ccca2f1ab25aef4feb5f59ddac818cdf5a30a32e195ac0f9a192d2573100bf3.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/5ccca2f1ab25aef4feb5f59ddac818cdf5a30a32e195ac0f9a192d2573100bf3.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

Users and solvers who delivered lose. Mayan can pause new orders; it can't replace the verifier.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading (#5325, 13:05 UTC), not yet confirmed by the owner. The card now says who loses and why nothing else prevents it.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
