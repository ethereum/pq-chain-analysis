---
id: ezswaptoken-4bd3ba08-rotate-signer-before-migrating
format: 2
title: 'EZSwapToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim period is over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  name: EZSwapToken
  code: verified
  code_url: https://etherscan.io/address/0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x738dbfaaa2d63134099d7e32a289291624e0773c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateClaimSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  file: EZSwapToken.sol
  line: 1614
  has: MessageHashUtils.toEthSignedMessageHash(msgHash).recover(
  says: _validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  file: EZSwapToken.sol
  line: 1616
  has: ) == claimSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  file: EZSwapToken.sol
  line: 1678
  has: function updateClaimSigner
  says: updateClaimSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  fn: claimSigner()(address)
  is: '0x738dbfaaa2d63134099d7e32a289291624e0773c'
  says: The signer it keeps in storage is 0x738dbfaaa2d63134099d7e32a289291624e0773c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x738dbfaaa2d63134099d7e32a289291624e0773c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  file: 'EZSwapToken.sol'
  line: 1630
  has: 'require(block.number <= deadline, "Claim period is over");'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  fn: 'deadline()(uint256)'
  is: 19120693
  says: 'deadline at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  file: 'EZSwapToken.sol'
  lines: [1702, 1707]
  has: 'function updateDeadline(uint256 newDeadline) external onlyOwner { require( newDeadline > block.number, "New deadline must be in the future" ); deadline = newDeadline;'
  says: 'the owner can set a later deadline with updateDeadline'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef'
  fn: 'owner()(address)'
  is: '0x738dbfaaa2d63134099d7e32a289291624e0773c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validSignature recovers via ECDSA and compares only to stored claimSigner (lines 1614-1616), no 1271 selector; updateClaimSigner is onlyOwner; signer 0x738d\u2026773c has no code."
  claims: "6e7bebed8a019540f750c69d593f3ca0b4fce63d8f6a9884e813accc06d3cc4d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (deadline() read; EZSwapToken.sol:1630); the owner can reopen it with updateDeadline (line 1702); recovery against the signer, no 1271 selector."
  claims: "40669c0e5c868471f5364149bae45f84da97dce2e683aadceea1187c695186d8"
related: []
---

## What happens

EZSwapToken's claim checks the stored signer's ECDSA signature, and at the block claim is shut: the claim period ended at block 19,120,693. The owner can set a later deadline; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validSignature](https://etherscan.io/address/0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateClaimSigner and updateDeadline](https://etherscan.io/address/0x4bd3ba08a2446b93ab0f08ed1f2f388a22ea4eef#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0x738d…773c](https://etherscan.io/address/0x738dbfaaa2d63134099d7e32a289291624e0773c), an account without code.

## Reviewer notes

### Mechanism

_validSignature (EZSwapToken.sol, line 1609) recovers a signer on line 1614 and tests it on line 1616 against the signer it keeps in storage (claimSigner() returns 0x738dbfaaa2d63134099d7e32a289291624e0773c). Neither isValidSignature selector is in the code, so that account is never asked. updateClaimSigner (EZSwapToken.sol, line 1678) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: deadline() is block 19,120,693, so claim reverts at line 1630. The owner, an account without code that has sent transactions, can set a later deadline with updateDeadline (line 1702); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
