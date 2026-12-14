---
id: contract-30c0e6a4-rotate-signer-before-migrating
format: 2
title: Vesting claims stop if the eligibility signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code unrotated; the live owner can then set a new signer,
  so nothing is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  code: bytecode
  code_url: https://etherscan.io/address/0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 116
impact: liveness
action: Replace the eligibility signer with setEligibilitySigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: eligibilitySigner()(address)
  is: '0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b'
  says: the stored eligibility signer at the block
  for:
  - what
- id: signer-code
  code: '0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b'
  is: empty
  says: the eligibility signer's account has no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b'
  is: 7
  says: the eligibility signer's account has sent 7 transactions
  for:
  - notes
- id: claim-ok
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0xccaec863000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000070000000000000000000000003cb2728446fbd22a64bb3a64885ddbc268f98779000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000004f68ca6d8cd91c600000000000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041f840b1414152c3473985af38d3743b2af81faf0f7a7eba049d4811b69fd89b2731073a7c3b4e1e100a8ab8ea31dce1f902caceaa48e58e7e639465f2e8c6de0f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3cb2728446fbd22a64bb3a64885ddbc268f98779'
  at: 26405300
  is: '0x000000000000000000000000000000000000000000002a5a058fc295ed000000'
  says: the real claim of vesting 7, re-run just before its block, succeeds and pays 200,000 BDSBC (18 decimals)
  for:
  - evidence-1
  - what
- id: claim-bad
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0xccaec863000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000070000000000000000000000003cb2728446fbd22a64bb3a64885ddbc268f98779000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000004f68ca6d8cd91c600000000000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041f840b1414152c3473985af38d3743b2af81faf0f7a7eba049d4811b69fd80b2731073a7c3b4e1e100a8ab8ea31dce1f902caceaa48e58e7e639465f2e8c6de0f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3cb2728446fbd22a64bb3a64885ddbc268f98779'
  at: 26405300
  reverts_with: '0x60c76733'
  says: the same claim with one byte of the signature changed reverts with InvalidEligibilitySignature()
  for:
  - evidence-1
  - what
- id: batch-ok
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0x9aa2081e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000070000000000000000000000003cb2728446fbd22a64bb3a64885ddbc268f98779000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000004f68ca6d8cd91c600000000000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006af6e09b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f840b1414152c3473985af38d3743b2af81faf0f7a7eba049d4811b69fd89b2731073a7c3b4e1e100a8ab8ea31dce1f902caceaa48e58e7e639465f2e8c6de0f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3cb2728446fbd22a64bb3a64885ddbc268f98779'
  at: 26405300
  is: '0x000000000000000000000000000000000000000000002a5a058fc295ed000000'
  says: the batch claim (selector 0x9aa2081e) with the same attestation and signature succeeds
  for:
  - what
- id: batch-bad
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0x9aa2081e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000070000000000000000000000003cb2728446fbd22a64bb3a64885ddbc268f98779000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000004f68ca6d8cd91c600000000000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000000000000006af6e09b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006af6e09b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f840b1414152c3473985af38d3743b2af81faf0f7a7eba049d4811b69fd80b2731073a7c3b4e1e100a8ab8ea31dce1f902caceaa48e58e7e639465f2e8c6de0f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3cb2728446fbd22a64bb3a64885ddbc268f98779'
  at: 26405300
  reverts_with: '0x60c76733'
  says: the batch claim with one byte of the signature changed reverts with InvalidEligibilitySignature()
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x47d86e89cd216f2a171a504da4a84b2a4e88215ed22eedae683f19b8296e0e31'
  to: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  ok: true
  says: a beneficiary's claim to this contract succeeded on chain
  for:
  - evidence-1
- id: setter-sel
  selector: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: setEligibilitySigner(address)
  says: the code has setEligibilitySigner
  for:
  - action
- id: setter-owner
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0x018f090a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
  is: 0x
  says: setEligibilitySigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0x018f090a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3cb2728446fbd22a64bb3a64885ddbc268f98779'
  reverts_with: '0x118cdaa7'
  says: setEligibilitySigner called by anyone else reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: owner
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: owner()(address)
  is: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - notes
- id: owner-nonce
  nonce: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
  is: 1198
  says: 'the owner''s account has sent 1,198 transactions: a live key'
  for:
  - evidence-2
  - justification
- id: pending
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: paused
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: unlocked-1
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: unlockedIntervals(uint256)(uint256)
  args:
  - 1
  is: 10
  says: vesting 1 has unlocked all 10 intervals
  for:
  - what
- id: unlocked-27
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: unlockedIntervals(uint256)(uint256)
  args:
  - 27
  is: 10
  says: vesting 27, the last one, has unlocked all 10 intervals
  for:
  - what
- id: next
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: nextVestingId()(uint256)
  is: 28
  says: vestings run from id 1 to 27
  for:
  - what
- id: remaining-27
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: remainingAmount(uint256)(uint256)
  args:
  - 27
  is: '1350000000000000000000000'
  says: vesting 27 still has 1,350,000 BDSBC (18 decimals) to claim
  for:
  - what
- id: decimals
  call: '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  fn: decimals()(uint8)
  is: 18
  says: BDSBC has 18 decimals
  for:
  - what
- id: bal
  call: '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  is: '6805000000000000000000000'
  says: the contract holds 6,805,000 BDSBC (18 decimals)
  for:
  - what
  - whose
- id: reserved
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: totalReservedByToken(address)(uint256)
  args:
  - '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  is: '6805000000000000000000000'
  says: all 6,805,000 BDSBC (18 decimals) are reserved for vestings
  for:
  - what
  - whose
- id: unreserved
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: unreservedBalance(address)(uint256)
  args:
  - '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  is: 0
  says: no BDSBC is unreserved
  for:
  - whose
- id: recover
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  data: '0x9b10bdaf00000000000000000000000010b2b342111cf1f45f5c0ab2f3c1055549fe0a22000000000000000000000000f3b9d9af8c6b7437623150c7a3987b130c3909230000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
  reverts_with: '0x33766a62'
  says: 'the owner''s recoverUnreservedToken cannot take reserved BDSBC: it reverts with InsufficientUnreservedBalance()'
  for:
  - justification
  - what
- id: no1271
  selector: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30c0e6a4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. Claims on the vesting contract 0x30c0e6a4
    need a signature from the stored eligibility signer (re-run claims revert with InvalidEligibilitySignature when
    one byte changes), with no ERC-1271 selector; the owner, a live EIP-7702-delegated account, can set a new signer
    with setEligibilitySigner: PQ-17, INFORMATIONAL. The path is live (not paused, intervals unlocked, 6,805,000
    BDSBC reserved for beneficiaries). The sender-gas-limit effect is this address''s separate PQ-18 card. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at the pinned block: the claims verify against eligibilitySigner, the path is open and funded, and only the live owner can call setEligibilitySigner."
  claims: "ca4531e57e8366f73a816e3286c38b0e853131367e8fff6ddc6c4bc4ebcf0150"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim and batch claims re-run at their block: a valid attestation pays and one changed signature byte reverts InvalidEligibilitySignature; setEligibilitySigner is owner-only; the owner is live (7702, 1,198 txs); no ERC-1271"
  claims: "ca4531e57e8366f73a816e3286c38b0e853131367e8fff6ddc6c4bc4ebcf0150"
related: []
---

## What happens

Beneficiaries claim their vested BDSBC only with a signature from the stored eligibility signer. Claims are open: the contract is not paused, vestings are fully unlocked and 6,805,000 BDSBC awaits them. If the signer's account takes real code, claims fail until the owner sets a new signer.

## Evidence

- A [real claim](https://etherscan.io/tx/0x47d86e89cd216f2a171a504da4a84b2a4e88215ed22eedae683f19b8296e0e31) succeeds; with one signature byte changed, it and the batch claim revert as invalid.
- The [owner](https://etherscan.io/address/0xf3b9d9af8c6b7437623150c7a3987b130c390923) can replace the signer with setEligibilitySigner; anyone else is refused.

## Reviewer notes

### Mechanism

Unverified code; structure from the decompiled reading, behaviour from calls. The claim (selector 0xccaec863) and the batch claim (0x9aa2081e) take a vesting id, an attestation (vesting id, beneficiary, rank, two amounts, a deadline at most 900 seconds ahead, the vesting's claimNonce, a second deadline) and an EIP-712 signature (domain BDGPhase2Vesting, version 1). Guards: not paused, no reentry, the vesting exists, the caller is its beneficiary, something is left to claim, the deadline, the nonce, the rank's minimum amounts, and the signature recovering to eligibilitySigner; it then transfers the claimable BDSBC. setEligibilitySigner is onlyOwner and refuses the zero address. The owner can pause and unpause, transferOwnership is two-step, and recoverUnreservedToken moves only unreserved tokens. A beneficiary can bump its own claimNonce (selector 0x81864870), which only voids attestations.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature(bytes32,bytes) selector is absent, and a changed signature reverts with InvalidEligibilitySignature.
- Ruled out: a claim without the signature: the batch claim checks the same signature (it reverts when one byte changes); the owner's recoverUnreservedToken cannot take reserved tokens (reverts InsufficientUnreservedBalance); no other function seen in the decompiled reading transfers reserved tokens.
- Ruled out: a closed path: not paused, vestings 1 and 27 fully unlocked, vesting 27 has 1,350,000 BDSBC left, and a claim succeeded on chain in November 2026.
- Ruled out: a signer that already has code or is unset: the signer account is empty with 7 transactions; the owner is a live EOA with an EIP-7702 delegation (1,198 transactions), which can call setEligibilitySigner.
- Ruled out: the gas failure: the study's replays of two real claims fail under EIP-8151 alone at the sender's gas limit; that is this address's separate sender-gas-limit finding, not this notice.
- Ruled out: copies or proxies: the dossier lists no copies, no proxies pointing here, and the address is no proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
