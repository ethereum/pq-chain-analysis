---
id: kreatorhoodrewardsdistributor-737b6848-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim round has expired at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  name: KreatorhoodRewardsDistributor
  code: verified
  code_url: https://etherscan.io/address/0x737b6848222cc99b3831f1612095eff13a4d593f#code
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
  source: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  file: contracts/vesting/KreatorhoodRewardsDistributor.sol
  line: 94
  has: (address signer, ECDSA.RecoverError err) = ECDSA.tryRecover(toTypedMessageHash(claimHash), _signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  file: contracts/vesting/KreatorhoodRewardsDistributor.sol
  line: 95
  has: if (err != ECDSA.RecoverError.NoError) revert LibMerkleDistributor.InvalidSignature(_signature);
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x737b6848222cc99b3831f1612095eff13a4d593f'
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
- id: shut-condition
  source: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  file: 'KreatorhoodRewardsDistributor.sol'
  line: 72
  has: 'if (roundExpiryBlock < block.number)'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  fn: 'roundExpiryBlock()(uint256)'
  is: 19723268
  says: 'roundExpiryBlock at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  file: 'KreatorhoodRewardsDistributor.sol'
  lines: [47, 57]
  has: 'function startNewRound('
  says: 'the owner can start a new round with startNewRound'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x737b6848222cc99b3831f1612095eff13a4d593f'
  fn: 'owner()(address)'
  is: '0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers via ECDSA.tryRecover (line 94) and requires owner() == signer (line 96); no ERC-1271 path; transferOwnership rotates the codeless owner 0xf4b4\u202698fc."
  claims: "bbb2522affb3f7326cde78e7bcd881ad958cfe9657c48d1921fd43c46923581b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (roundExpiryBlock() read; KreatorhoodRewardsDistributor.sol:72); the owner can reopen it with startNewRound (line 47); recovery against the signer, no 1271 selector."
  claims: "f742351dfdd93ef640f72388c7675cdcf764d2371c3066dc2ac30cb993cd8073"
related: []
---

## What happens

KreatorhoodRewardsDistributor's claim checks its owner's ECDSA signature, and at the block claim is shut: the claim round expired at block 19,723,268. The owner can start a new round; then a signer that takes real code breaks claim. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [claim](https://etherscan.io/address/0x737b6848222cc99b3831f1612095eff13a4d593f#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and startNewRound](https://etherscan.io/address/0x737b6848222cc99b3831f1612095eff13a4d593f#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0xf4b4…98fc](https://etherscan.io/address/0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/vesting/KreatorhoodRewardsDistributor.sol, line 66) recovers a signer on line 94 and tests it on line 95 against its owner (owner() returns 0xf4b4b04b9825a737b56e25703f6b1c864dcf98fc). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: roundExpiryBlock() is 19,723,268, so claim reverts at line 72. The owner, an account without code that has sent transactions, can start a new round with startNewRound (line 47); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
