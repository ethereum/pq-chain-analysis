---
id: timelesswarriors-abc648d2-rotate-signer-before-migrating
format: 2
title: 'TimelessWarriors: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed sales are locked at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  name: TimelessWarriors
  code: verified
  code_url: https://etherscan.io/address/0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x670c0544c2dbe8615017f34746b197ec94488b44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: contracts/TimelessWarriors.sol
  line: 337
  has: ECDSA.recover(
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: contracts/TimelessWarriors.sol
  line: 340
  has: ) == getAdminSigner(),
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: contracts/TimelessWarriors.sol
  line: 72
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  fn: getAdminSigner()(address)
  is: '0x670c0544c2dbe8615017f34746b197ec94488b44'
  says: The signer it keeps in storage is 0x670c0544c2dbe8615017f34746b197ec94488b44 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x670c0544c2dbe8615017f34746b197ec94488b44'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: 'TimelessWarriors.sol'
  line: 179
  has: 'require(phase == SalePhase.PreSale, "TW: Presale event is not active.");'
  says: 'presaleMintTWX reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  fn: 'phase()(uint8)'
  is: 0
  says: 'phase at the block: presaleMintTWX is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: 'TimelessWarriors.sol'
  lines: [131, 132]
  has: 'function enterPhase(SalePhase _phase) external onlyOwner { phase = _phase;'
  says: 'the owner can enter a sale phase with enterPhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  fn: 'owner()(address)'
  is: '0x670c0544c2dbe8615017f34746b197ec94488b44'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e'
  file: 'TimelessWarriors.sol'
  lines: [232, 235]
  has: 'require( phase == SalePhase.LimitedSale, "TW: Limited sale is not active." );'
  says: 'reserveMintTWX, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateSignature (lines 337-340) compares ECDSA.recover with the stored adminSigner, no 1271 selector; onlyOwner setAdminSigner (line 72) rotates it; signer 0x670c\u20268b44 has no code."
  claims: "1d67b46b8ccd6bda55db7650c04fdb71608e36dadf85128f82e488a345d7f6df"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMintTWX is shut at the block (phase() read; TimelessWarriors.sol:179); the owner can reopen it with enterPhase (line 131); recovery against the signer, no 1271 selector."
  claims: "40233a8933d8c418f4ea1710b7c035999edb1a975e2396acd608f49a37d4e52b"
related: []
---

## What happens

TimelessWarriors's presaleMintTWX checks the stored signer's ECDSA signature, and at the block presaleMintTWX is shut: the sale phase is Locked. The owner can enter a sale phase; then a signer that takes real code breaks presaleMintTWX. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner and enterPhase](https://etherscan.io/address/0xabc648d23c3674fcd80dd9cfc6486ee96a0cca2e#code) change the signer and reopen presaleMintTWX, which is shut at the block.
- The signer at the block is [0x670c…8b44](https://etherscan.io/address/0x670c0544c2dbe8615017f34746b197ec94488b44), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/TimelessWarriors.sol, line 334) recovers a signer on line 337 and tests it on line 340 against the signer it keeps in storage (getAdminSigner() returns 0x670c0544c2dbe8615017f34746b197ec94488b44). Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/TimelessWarriors.sol, line 72) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 0, Locked, so presaleMintTWX reverts at line 179 and reserveMintTWX at line 232. The owner, an account without code that has sent transactions, can enter a sale phase with enterPhase (line 131); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
