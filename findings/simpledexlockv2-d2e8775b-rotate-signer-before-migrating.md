---
id: simpledexlockv2-d2e8775b-rotate-signer-before-migrating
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
  address: "0xd2e8775b76001a2999b559961baf77df1903e305"
  name: "SimpleDexLockV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code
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
evidence_level: source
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
  note: "tools/verify_card.py, another model, from --prepare: releaseFunds pays the solver only via a verified VAA (src/SimpleDexLockV2.sol:313); refund pays users after the deadline (332, 342), so funds-loss for the solver; PQ-17, fixed core"
  claims: "492a80596e52fd7dc51130ad0be769fafd4ac12aa17a6e323cb84a4aa978a529"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: users are refunded without a guardian; the solver who delivered isn't paid, and only the guardians' 13-of-19 vote prevents it. Card corrected to say so. Checks re-ran."
  claims: "e8719525348875b011881445799ac84aa91c244c6c3f90e3e9a47a911d9ec390"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "7e6b9e99f4bcb6df2c78b64d4e1068a487296e28ff46baaf65aa2192ca581c90"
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
  call: '0xd2e8775b76001a2999b559961baf77df1903e305'
  fn: WORMHOLE()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xd2e8775b76001a2999b559961baf77df1903e305'
  file: src/SimpleDexLockV2.sol
  line: 277
  has: '(IWormhole.Vm memory vm, bool valid, string memory reason) = WORMHOLE.parseAndVerifyVM('
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xd2e8775b76001a2999b559961baf77df1903e305'
  file: src/SimpleDexLockV2.sol
  line: 30
  has: 'IWormhole public immutable WORMHOLE;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xd2e8775b76001a2999b559961baf77df1903e305'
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
- id: release-solver
  source: '0xd2e8775b76001a2999b559961baf77df1903e305'
  file: src/SimpleDexLockV2.sol
  line: 313
  has: '(bool solverSuccess,) = payable(solver).call{value: solverAmount}("");'
  says: 'releaseFunds pays the solver named in the verified release message'
  for: [what, justification, notes]
- id: refund-deadline
  source: '0xd2e8775b76001a2999b559961baf77df1903e305'
  file: src/SimpleDexLockV2.sol
  line: 332
  has: 'if (block.timestamp < order.deadline) revert InvalidDeadline();'
  says: 'refund opens once the order deadline passes, with no Wormhole message'
  for: [what, notes]
- id: refund-user
  source: '0xd2e8775b76001a2999b559961baf77df1903e305'
  file: src/SimpleDexLockV2.sol
  line: 342
  has: '(bool success,) = payable(user).call{value: amount}("");'
  says: 'refund pays a locked order back to its user'
  for: [what, justification, notes]
---

## What happens

This escrow locks users' tokens for swap orders. Once a solver has delivered on Solana, a Wormhole message releases them to it. Nobody can make a guardian vouch: if seven of the 19 guardians' accounts take real code, no message passes, users are refunded after the deadline and the solver isn't paid.

## Evidence

- [Contract](https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The solver loses: it has already delivered.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

releaseFunds is open to anyone and pays the solver named in a release message that the guardians sign after the solver has delivered on Solana. refund, also open to anyone, returns a locked order to its user once the deadline passes, with no message. The solver acts before any signature checked here exists, and the guardians can already withhold the release without migrating, so patterns.md step 2 does not apply and the stored guardian set makes it PQ-17. Once the release path stops, users refund their orders, and a solver that delivered is not paid: impact funds-loss, for the solver. The admin's recoverTokens can send any ERC-20 the contract holds to the admin; that is trust in the admin, not a path for users. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.
- The refund and the solver payment are checked in the source: users are repaid after the deadline, the solver only through a verified release.

### History

- 2026-12-20: #4017 (second reader): facts and quorum wording corrected.
- 2026-12-21: #4222 (third reader): confirmed; the solver delivers before the release is signed and the guardians can withhold it without migrating, so PQ-17 stands; impact funds-loss, for the solver, since users refund.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
