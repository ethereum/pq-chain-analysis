---
id: greenacres-e313e9a0-rotate-signer-before-migrating
format: 2
title: 'GreenAcres: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  name: GreenAcres
  code: verified
  code_url: https://etherscan.io/address/0xe313e9a0991fcbb8e76133b8647088d60369760c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd682e1b2f8bd347545974e9be449a0b270f0cc73'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  file: project/contracts/GreenAcres.sol
  line: 108
  has: address recovered = ECDSA.recover(digest, signature);
  says: mintAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  file: project/contracts/GreenAcres.sol
  line: 109
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  file: project/contracts/GreenAcres.sol
  line: 174
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  fn: signer()(address)
  is: '0x3a375f18dbed30c28b4fdd9f8fdcc0834b67476c'
  says: The signer it keeps in storage is 0x3a375f18dbed30c28b4fdd9f8fdcc0834b67476c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3a375f18dbed30c28b4fdd9f8fdcc0834b67476c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  file: 'GreenAcres.sol'
  line: 89
  has: 'if (phase != activePhase) revert PhaseNotActive();'
  says: 'mintAllowlist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  fn: 'activePhase()(uint8)'
  is: 0
  says: 'activePhase at the block: mintAllowlist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  file: 'GreenAcres.sol'
  lines: [198, 199]
  has: 'function setActivePhase(Phase phase) external onlyOwner { activePhase = phase;'
  says: 'the owner can set an allowlist phase with setActivePhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe313e9a0991fcbb8e76133b8647088d60369760c'
  fn: 'owner()(address)'
  is: '0xd682e1b2f8bd347545974e9be449a0b270f0cc73'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintAllowlist recovers with ECDSA (GreenAcres.sol:108) and compares the result with the stored signer (:109). setSigner (:174) is onlyOwner. The signer 0x3a37\u2026476c has no code, and the code holds no 1271 selector."
  claims: "d898192169f5574d81c671cbef90ef15cd6b165490a007ddc56a19791fcfe91f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowlist is shut at the block (activePhase() read; GreenAcres.sol:89); the owner can reopen it with setActivePhase (line 198); recovery against the signer, no 1271 selector."
  claims: "31c5509fdda2f14ba6733eea15928e36c0944d4de4594201533034674c6f21d1"
related: []
---

## What happens

GreenAcres's mintAllowlist checks the stored signer's ECDSA signature, and at the block mintAllowlist is shut: the active phase is Closed. The owner can set an allowlist phase; then a signer that takes real code breaks mintAllowlist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xe313e9a0991fcbb8e76133b8647088d60369760c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setActivePhase](https://etherscan.io/address/0xe313e9a0991fcbb8e76133b8647088d60369760c#code) change the signer and reopen mintAllowlist, which is shut at the block.
- The signer at the block is [0x3a37…476c](https://etherscan.io/address/0x3a375f18dbed30c28b4fdd9f8fdcc0834b67476c), an account without code.

## Reviewer notes

### Mechanism

mintAllowlist (project/contracts/GreenAcres.sol, line 81) recovers a signer on line 108 and tests it on line 109 against the signer it keeps in storage (signer() returns 0x3a375f18dbed30c28b4fdd9f8fdcc0834b67476c). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (project/contracts/GreenAcres.sol, line 174) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: activePhase() is 0, Closed, so mintAllowlist reverts at line 89 for any allowlist phase. The owner, an account without code that has sent transactions, can set a phase with setActivePhase (line 198); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
