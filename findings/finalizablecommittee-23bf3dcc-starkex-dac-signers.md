---
id: finalizablecommittee-23bf3dcc-starkex-dac-signers
format: 2
title: edgeX v1 availability committee accepts quantum-forgeable ECDSA attestations
status: confirmed
severity: LOW
justification: "The exchange is frozen and refuses state updates; only edgeX's governor can unfreeze it, and users exit by escape."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23bf3dcc14680162b7f5355aabb56d31823c946e'
  name: FinalizableCommittee
  project: edgex
  code: verified
  code_url: https://etherscan.io/address/0x23bf3dcc14680162b7f5355aabb56d31823c946e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before any unfreeze, register an availability verifier using post-quantum member signatures, or move data
  on-chain.
evidence_level: source
checks:
- id: c1
  source: '0x23bf3dcc14680162b7f5355aabb56d31823c946e'
  file: starkware/solidity/committee/Committee.sol
  line: 77
  has: address recovered = ecrecover(claimHash, v, r, s);
  says: The signer is recovered with ECDSA ecrecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-member
  source: '0x23bf3dcc14680162b7f5355aabb56d31823c946e'
  file: starkware/solidity/committee/Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  line: 80
  says: Recovered signer must be a committee member.
  for:
  - evidence-1
  - justification
  - what
- id: c-loop
  source: '0x23bf3dcc14680162b7f5355aabb56d31823c946e'
  file: starkware/solidity/committee/Committee.sol
  has: for (uint256 proofIdx = 0; proofIdx < signaturesRequired; proofIdx++) {
  line: 72
  says: Checks signaturesRequired signatures.
  for:
  - evidence-2
  - what
- id: c-register
  source: '0x23bf3dcc14680162b7f5355aabb56d31823c946e'
  file: starkware/solidity/committee/Committee.sol
  has: registerFact(claimHash);
  line: 84
  says: Registers the claim as a fact after signatures pass.
  for:
  - evidence-2
  - what
- id: verifier-of
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "getRegisteredAvailabilityVerifiers()(address[])"
  is: ["0x23bf3dcc14680162b7f5355aabb56d31823c946e"]
  says: "edgeX's exchange takes its data attestations from this committee"
  for: [what, notes]
- id: frozen
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "isFrozen()(bool)"
  is: true
  says: "the exchange is frozen"
  for: [what, justification, notes]
- id: no-update
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "updateState(uint256[],uint256[])()"
  args: [[], []]
  reverts_with: "STATE_IS_FROZEN"
  says: "a frozen exchange refuses every state update"
  for: [justification, what, notes]
- id: unfreeze-gov
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  data: "0x7cf12b90"
  from: "0xd11411b0486b344d868752d44f5b871dd3623d31"
  reverts_with: "UNFREEZE_NOT_ALLOWED_YET"
  says: "the governor passes the caller check of unFreeze; the exchange's own delay still runs"
  for: [justification, action, notes]
- id: unfreeze-stranger
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  data: "0x7cf12b90"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [justification, notes]
- id: escape
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "escape(uint256,uint256,uint256)()"
  args: ["1", "1", "1"]
  reverts_with: "ESCAPE_LACKS_PROOF"
  says: "while frozen, users can leave with a proof of their balance: escape refuses this call only for lack of one"
  for: [justification, notes]
- id: admin-adds
  source: "0x23bf3dcc14680162b7f5355aabb56d31823c946e"
  file: "starkware/solidity/committee/FinalizableCommittee.sol"
  lines: [39, 51]
  has: "function addCommitteeMemeber(address newMember) external notFinalized onlyAdmin {"
  says: "until it is finalized, an admin can add members and raise the threshold"
  for: [notes]
- id: governor-main
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "mainIsGovernor(address)(bool)"
  args: ["0xd11411b0486b344d868752d44f5b871dd3623d31"]
  is: true
  says: "the governor is 0xd11411b0"
  for: [notes]
- id: governor-safe
  call: "0xd11411b0486b344d868752d44f5b871dd3623d31"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 signatures"
  for: [notes]
- id: upgrader
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "isUpgradeGovernor(address)(bool)"
  args: ["0x57814cc6e075f517781cb7c3b42897b3bb2c54d8"]
  is: true
  says: "another Safe, 0x57814cc6, holds the role that upgrades the exchange"
  for: [notes]
- id: upgrader-admin
  call: "0xfaae2946e846133af314d1df13684c89fa7d83dd"
  fn: "isGovernanceAdmin(address)(bool)"
  args: ["0x57814cc6e075f517781cb7c3b42897b3bb2c54d8"]
  is: true
  says: "and the role that grants it"
  for: [notes]
- id: upgrader-safe
  call: "0x57814cc6e075f517781cb7c3b42897b3bb2c54d8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe needs 3 signatures too"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: edgeX's exchange is frozen; only its governor can unfreeze it; escape checks a proof against sharedStateHash, which needs no committee."
  claims: "01b6a4d6481d492f08b2c211e2b46556769f5c3dfb36f97de2d2320390b1b019"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The governor and the upgrader are Safes needing 3 signatures; the notes name both and neither is a plain key, so the action stands; the closed path and LOW hold"
  claims: "aacdd768f51d09001a9af1d1b2d575774c3428fdddef45423122776f8bde2f01"
related: []
---

## What happens

This committee registers a state-update fact once enough members sign the claim hash with ECDSA. A quantum attacker who derives members' keys could forge a quorum and, with the operator key, get a state accepted whose data nobody holds. The exchange is frozen today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x23bf3dcc14680162b7f5355aabb56d31823c946e#code) recovers each signer with ecrecover and requires it to be a member.
- [verifyAvailabilityProof](https://etherscan.io/address/0x23bf3dcc14680162b7f5355aabb56d31823c946e#code) registers the claim hash as a fact after signaturesRequired signatures pass.

## Reviewer notes

### Mechanism

Committee.verifyAvailabilityProof(claimHash, availabilityProofs) (Committee.sol lines 61-85) checks the proof length (line 66), then loops proofIdx < signaturesRequired (line 72), reading 65-byte r, s, v (lines 73-75) and calling ecrecover(claimHash, v, r, s) (line 77). Each recovered address must satisfy isMember (line 80) and be strictly increasing (line 81). It then calls registerFact(claimHash) (line 84). StarkPerpetual's operator-only updateState requires this fact from a registered availability verifier together with a STARK fact, so forged attestations cannot create an invalid state but could enable data withholding that blocks escape-hatch withdrawals. FinalizableCommittee lets the admin add members and raise the threshold until finalized (lines 39-51). StarkPerpetual is frozen, and updateState reverts (frozen, no-update).

Who can reopen it: the governor 0xd11411b0, a Safe that needs 3 signatures (governor-main, governor-safe), can unfreeze it. The Safe 0x57814cc6, also 3 signatures, can upgrade it and grant that role (upgrader, upgrader-admin). Neither has a card of its own. Governor and role events up to block 26,720,000 leave no other holder (a reading).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Forged attestations cannot produce an invalid state: transitions are STARK-proven.
- Ruled out: The committee holds no funds.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the exchange is frozen, only edgeX's governor can call unFreeze, and users leave with escape, which needs no committee. The exchange was not checked on the card before.
- 2026-12-28: after the census's clarification on #5908 (05:04): two Safes can reopen the exchange, one by unfreezing and one by an upgrade, so the notes name both.
