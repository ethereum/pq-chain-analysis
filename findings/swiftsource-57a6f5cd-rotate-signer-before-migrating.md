---
id: swiftsource-57a6f5cd-rotate-signer-before-migrating
format: 2
title: "SwiftSource solvers go unpaid if Wormhole guardians take real code"
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, solvers who delivered aren't paid; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  name: "SwiftSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract verifies its messages through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "ca37a8b24075b9182639c58999da88ccaa0728577cea28979955abd822da4dde"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: users are refunded without a guardian; the solver who delivered isn't paid, and only the guardians' 13-of-19 vote prevents it. Card corrected to say so. Checks re-ran."
  claims: "000fdfb2f905314fe12cc241280ffe480792a429c9dcd96899da1985c86200eb"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "6df1a733828e4ad7278b75801d29b89138534effd276a043d78a692b09a6e3f3"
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
  call: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  file: src/swift/SwiftSource.sol
  line: 259
  has: '(vm, valid,reason) = wormhole.parseAndVerifyVM(encodedVm);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  file: src/swift/SwiftSource.sol
  line: 30
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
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
- id: balance-0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  is: '675040000000000'
  says: 'the contract holds this WETH balance'
  for:
  - notes
  - whose
- id: pay
  source: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  file: 'SwiftSource.sol'
  line: 245
  has: 'IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));'
  says: "an unlock pays the receiver named in the message"
  for: [what, notes]
- id: unlock
  source: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  file: 'SwiftSource.sol'
  line: 338
  has: 'wormhole.parseAndVerifyVM(encodedVm);'
  says: "an unlock always asks the Wormhole core"
  for: [what, justification, notes]
- id: refund-other
  source: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  file: 'SwiftSource.sol'
  line: 257
  has: '(vm, valid,reason) = refundVerifier.parseAndVerifyVM(encodedVm);'
  says: "a fast refund asks the refund verifier, not the Wormhole core"
  for: [what, justification, notes]
- id: refund-now
  call: '0x57a6f5cd80de31c83c7e927db299ed24ae2d4714'
  fn: 'refundVerifier()(address)'
  is: '0x943cbdc36bb27402bb1774036ddb4712bba27554'
  says: "today the refund verifier is a separate contract"
  for: [what, justification, notes]
- id: taraz
  selector: '0x943cbdc36bb27402bb1774036ddb4712bba27554'
  fn: 'tarazSigner()'
  says: "that contract accepts messages of one signer of its own"
  for: [what, justification, notes]
---

## What happens

This contract holds users' deposits for cross-chain swaps and repays the solver who delivered elsewhere on a Wormhole message. Nobody can make a guardian vouch, so once seven of 19 guardians' accounts take real code, that solver isn't paid. Users can still be refunded on another signer's message.

## Evidence

- [Contract](https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The solver loses: it has already delivered. Unlocks ask the Wormhole core for good. Fast refunds ask Mayan's own one-signer verifier, set today, so users' deposits don't lock while it signs.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum (seven migrated guardians stop the path, one does not).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): impact was funds-locked: users have a refund path that needs no guardian, so the solver is who loses. HIGH rests on the lead's reading (#5325, 13:05 UTC), not yet confirmed by the owner. The card now says who loses and why nothing else prevents it.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
