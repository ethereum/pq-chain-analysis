---
id: contract-b8fc469f-rotate-signer-before-migrating
format: 2
title: SimpleDexLockV2 releases stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, solvers who delivered aren't paid; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb8fc469f66bcb2735881342e27d53bad05835127"
  name:
  project:
  label:
  code: decompiled
  code_url: code/ecb7604b6dd1bf4febd44d1a7194157d84116cd044f3ddf0aa13639113bbeb30.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdcfc2b8890e95028a018f3499d4e5b3a1a452501"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: decompiled refund (0x7249fbb6) repays users after the deadline and releases need the fixed Wormhole core, so funds-loss for the solver; PQ-17 with a 13-of-19 relayed quorum"
  claims: "c09cf35a5d132b8df0e4e4bb0759fd427553bf32e1bf1ce2c722caed79f25b14"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: users are refunded without a guardian; the solver who delivered isn't paid, and only the guardians' 13-of-19 vote prevents it. Card corrected to say so. Checks re-ran."
  claims: "565d31ab987ece7035f3bb6cb320f3d938ffbc5ae4a3146c36d0b873d91bb5ab"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "695a69695e0133c75bfb09b96762214e3bb83e2f48a57af3631bd78e5f337953"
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
  call: '0xb8fc469f66bcb2735881342e27d53bad05835127'
  fn: WORMHOLE()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xb8fc469f66bcb2735881342e27d53bad05835127'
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
- id: refund
  selector: '0xb8fc469f66bcb2735881342e27d53bad05835127'
  fn: refund(bytes32)
  says: 'the runtime exposes refund, whose decompiled body pays the order user after the deadline'
  for:
  - what
  - notes
- id: total-locked
  selector: '0xb8fc469f66bcb2735881342e27d53bad05835127'
  fn: totalLocked(address)
  says: 'the runtime tracks locked orders, which the admin recovery paths leave in place'
  for:
  - notes
- id: "calls-core"
  bytecode: "0xb8fc469f66bcb2735881342e27d53bad05835127"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, notes]
- id: "releasefunds-fn"
  selector: "0xb8fc469f66bcb2735881342e27d53bad05835127"
  fn: "releaseFunds(bytes)"
  says: "the contract releases an order on a message"
  for: [what, justification, notes]
- id: "real-tx"
  tx: "0x43a39469d1727d920c5f0e2f30d85087c045de4d88b8257c6b5730c228ee983d"
  to: "0xb8fc469f66bcb2735881342e27d53bad05835127"
  ok: true
  says: "a real release passed on a guardian-signed message"
  for: [notes]
- id: "refund-open"
  selector: "0xb8fc469f66bcb2735881342e27d53bad05835127"
  fn: "refund(bytes32)"
  says: "an order can be refunded with no message"
  for: [what, justification, notes]
---

## What happens

This escrow locks users' ETH and tokens for swap orders. Once a solver delivered on Solana, a Wormhole message releases them to it. No one can make a guardian vouch: if seven of 19 guardians' accounts take real code, no message passes: users are refunded after the deadline and the solver isn't paid.

## Evidence

- [Contract](code/ecb7604b6dd1bf4febd44d1a7194157d84116cd044f3ddf0aa13639113bbeb30.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/ecb7604b6dd1bf4febd44d1a7194157d84116cd044f3ddf0aa13639113bbeb30.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The solver loses: it has already delivered.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

releaseFunds is open to anyone and pays the solver named in a release message that the guardians sign after the solver has delivered on Solana. refund, also open to anyone, returns a locked order to its user once the deadline passes, with no message. The solver acts before any signature checked here exists, and the guardians can already withhold the release without migrating, so patterns.md step 2 does not apply and the stored guardian set makes it PQ-17. Once the release path stops, users refund their orders, and a solver that delivered is not paid: impact funds-loss, for the solver. This build also keeps totalLocked per token, and its recoverTokens and recoverEth take only the balance above it, so the admin cannot reach locked orders. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.
- The refund and the solver payment are checked in the decompiled code, with the runtime selectors: users are repaid after the deadline, the solver only through a verified release.

### History

- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.
- 2026-12-21: #4222 (third reader): confirmed; PQ-17 stands; impact funds-loss, for the solver.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
