---
id: kreatorhoodairdropdistributor-1edfa7b0-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every phase is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  name: KreatorhoodAirdropDistributor
  code: verified
  code_url: https://etherscan.io/address/0x1edfa7b0f52dfe566e4051847acee1acf2867493#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: contracts/vesting/KreatorhoodAirdropDistributor.sol
  line: 116
  has: (address signer, ECDSA.RecoverError err) = ECDSA.tryRecover(toTypedMessageHash(claimHash), _signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: contracts/vesting/KreatorhoodAirdropDistributor.sol
  line: 117
  has: if (err != ECDSA.RecoverError.NoError) revert LibMerkleDistributor.InvalidSignature(_signature);
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: owner()(address)
  is: '0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc'
  says: Its owner is 0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: KreatorhoodAirdropDistributor.sol
  lines:
  - 91
  - 95
  has: if (_maxAmount == 0 || merkleRoots[_phase].length == 0) revert PhaseNotInitialized(_phase);
  says: claim reverts for a phase that is not set up
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-ended-condition
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: KreatorhoodAirdropDistributor.sol
  line: 93
  has: if (_claimedAmounts == _maxAmount) revert PhaseAlreadyEnded(_phase);
  says: claim reverts for a phase that is fully claimed
  for:
  - what
  - evidence-1
  - notes
- id: phase-1-max
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: maxAmounts(uint256)(uint256)
  args:
  - 1
  is: 90000000000000000000000000
  says: Phase 1 was set up for 90 million tokens
  for:
  - what
  - evidence-3
  - notes
- id: phase-1-claimed
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: claimedAmounts(uint256)(uint256)
  args:
  - 1
  is: 90000000000000000000000000
  says: Phase 1 is fully claimed
  for:
  - what
  - evidence-3
  - notes
- id: phase-2-unset
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: maxAmounts(uint256)(uint256)
  args:
  - 2
  is: 0
  says: Phase 2 is not set up
  for:
  - what
  - evidence-3
  - notes
- id: phase-setter
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: KreatorhoodAirdropDistributor.sol
  line: 63
  has: function initializePhase(uint256 _phase, uint256 _maxAmount) external onlyOwner {
  says: The owner can set up a new phase
  for:
  - what
  - action
  - evidence-2
  - notes
- id: round-setter
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: KreatorhoodAirdropDistributor.sol
  lines:
  - 70
  - 74
  has: ) external onlyOwner {
  says: The owner can start a round of a phase with startPhaseNewRound
  for:
  - what
  - action
  - evidence-2
  - notes
- id: shut-condition
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: 'KreatorhoodAirdropDistributor.sol'
  lines: [91, 93]
  has: 'if (_maxAmount == 0 || merkleRoots[_phase].length == 0) revert PhaseNotInitialized(_phase); uint256 _claimedAmounts = claimedAmounts[_phase]; if (_claimedAmounts == _maxAmount) revert PhaseAlreadyEnded(_phase);'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: 'maxAmounts(uint256)(uint256)'
  args: ['2']
  is: 0
  says: 'maxAmounts at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  file: 'KreatorhoodAirdropDistributor.sol'
  lines: [63, 65]
  has: 'function initializePhase(uint256 _phase, uint256 _maxAmount) external onlyOwner { if (maxAmounts[_phase] != 0) revert PhaseAlreadyInitialized(_phase); maxAmounts[_phase] = _maxAmount;'
  says: 'the owner can open a new phase with initializePhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: 'owner()(address)'
  is: '0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-phase1
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: 'claimedAmounts(uint256)(uint256)'
  args: ['1']
  is: '90000000000000000000000000'
  says: 'phase 1 is fully claimed'
  for: [what, notes]
- id: shut-phase1-max
  call: '0x1edfa7b0f52dfe566e4051847acee1acf2867493'
  fn: 'maxAmounts(uint256)(uint256)'
  args: ['1']
  is: '90000000000000000000000000'
  says: 'phase 1''s allocation'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers via ECDSA.tryRecover (line 116) and requires owner()==signer (line 118); owner 0xf4b4\u202698fc has no code; transferOwnership rotates it; no 1271."
  claims: "65a6db48c94d7cded892ea12ab0c446db6a1d931c4c5acf78c0fd00a374e4849"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim reverts for a fully claimed or unset phase (KreatorhoodAirdropDistributor.sol:91-93); phase 1 is fully claimed and phase 2 is unset; the owner can open one (lines 63, 70)."
  claims: "3f12c6c0db36a1cf825b9626b98bfa932ddd6e53ed9b9e41b9ed205d6f7abcd2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (maxAmounts() read; KreatorhoodAirdropDistributor.sol:91); the owner can reopen it with initializePhase (line 63); recovery against the signer, no 1271 selector."
  claims: "4b103d76717e12c1cbc86fd3e39a855c1f234373f3dc74a7520ce5aba76093f3"
related: []
---

## What happens

KreatorhoodAirdropDistributor's claim checks the stored signer's ECDSA signature and is shut at the block: phase 1 is fully claimed and no other phase is open. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0x1edfa7b0f52dfe566e4051847acee1acf2867493#code) reverts for a phase that is not set up, fully claimed or expired, then recovers the signature with ECDSA and accepts only its owner.
- At the block phase 1 is fully claimed and no other phase is open; the owner can open a new phase with [initializePhase](https://etherscan.io/address/0x1edfa7b0f52dfe566e4051847acee1acf2867493#code).
- Phase 1 is fully claimed and phase 2 is not set up. The signer is [0xf4b4…98fc](https://etherscan.io/address/0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/vesting/KreatorhoodAirdropDistributor.sol, line 83) recovers a signer on line 116 and tests it on line 117 against its owner (owner() returns 0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: maxAmounts(1) equals claimedAmounts(1), so line 93 reverts, and maxAmounts(2) is 0, so line 91 reverts for the next phase. The owner, an account without code that has sent transactions, can open a phase (lines 63, 70); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: phase 1 is fully claimed (claimedAmounts(1) equals maxAmounts(1), 90,000,000 tokens) and phases 0 and 2 have no allocation (maxAmounts = 0), so claim reverts at line 91 or 93. The owner, an account without code that has sent transactions, can open a phase with initializePhase (line 63) and startPhaseNewRound (line 70); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no claim phase is open and the owner's way to open one; migration notice and rating stand.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
