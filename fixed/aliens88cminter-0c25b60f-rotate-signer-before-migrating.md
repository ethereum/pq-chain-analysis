---
id: aliens88cminter-0c25b60f-rotate-signer-before-migrating
format: 2
title: 'Aliens88CMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed. If the owner reopens them, a signer with real code breaks claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  name: Aliens88CMinter
  code: verified
  code_url: https://etherscan.io/address/0x0c25b60febe3870db6c8be71608bca38d245a095#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46fa761552efa6327bb3d0c0bc8ddac6ed7183a3'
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
  source: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  file: Aliens88CMinter.sol
  line: 2758
  has: ECDSA.recover(
  says: _claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  file: Aliens88CMinter.sol
  line: 2761
  has: ) != _signer
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  file: Aliens88CMinter.sol
  line: 2688
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  file: 'Aliens88CMinter.sol'
  line: 2718
  has: 'if (!IS_LIVE) { revert ClaimClosed(); }'
  says: claim88C, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  fn: 'IS_LIVE()(bool)'
  is: false
  says: At the block IS_LIVE() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  file: 'Aliens88CMinter.sol'
  lines:
  - 2704
  - 2705
  has: 'function setContractLive(bool _state) external onlyOwner {'
  says: The owner can reopen them with setContractLive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0c25b60febe3870db6c8be71608bca38d245a095'
  fn: 'owner()(address)'
  is: '0x46fa761552efa6327bb3d0c0bc8ddac6ed7183a3'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _claim compares ECDSA.recover with stored _signer (lines 2758-2761), no 1271 selector in code; owner-only setSigner (line 2688) rotates it and the owner is a live EOA."
  claims: "10e725be7ca6e2848cd42017fd52d9e2e3a26452f484cb0034d27caba7e07d1a"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (!IS_LIVE) { revert ClaimClosed(); }') that fails at the block ( fn: 'IS_LIVE()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setContractLive(bool _state) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "41eb5cd9728d514713270f099200f964af83410164506fbc298b0d25d216f606"
related: []
---

## What happens

Aliens88CMinter checks the signer's ECDSA signature for claims, but claims are closed. The owner can reopen them; then a signer that takes real code breaks claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_claim](https://etherscan.io/address/0x0c25b60febe3870db6c8be71608bca38d245a095#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setContractLive](https://etherscan.io/address/0x0c25b60febe3870db6c8be71608bca38d245a095#code) change the signer and reopen claims, which are closed; only the owner can call them.

## Reviewer notes

### Mechanism

_claim (Aliens88CMinter.sol, line 2738) recovers a signer on line 2758 and tests it on line 2761 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Aliens88CMinter.sol, line 2688) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: IS_LIVE() is false, so claim88C, the signed entry, reverts at line 2718. The owner, an account without code that has sent transactions, can reopen them with setContractLive (line 2704); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
