---
id: fortuna-8e33f53b-rotate-signer-before-migrating
format: 2
title: 'Fortuna: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both sales are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e33f53bd5946cf33906678be90302b7f80f6a85'
  name: Fortuna
  code: verified
  code_url: https://etherscan.io/address/0xedb9b9bc535684287899182683fe3152919734a9#code
  proxy_of: '0xedb9b9bc535684287899182683fe3152919734a9'
  copies: 2
  family: e946da4afc59b495f4b814597cf7d214
  upgradeable: 'yes'
  admin: '0x7776a240a26ef90fb11f76005aa7c4b6755e68c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xedb9b9bc535684287899182683fe3152919734a9'
  file: contracts/Fortuna.sol
  line: 257
  has: _verifier == _recoverSigner(hash, sig),
  says: _mintBase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xedb9b9bc535684287899182683fe3152919734a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xedb9b9bc535684287899182683fe3152919734a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xedb9b9bc535684287899182683fe3152919734a9'
  file: contracts/Fortuna.sol
  line: 334
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x33afb45a9b2a0b679d17e4db80891ffdbd68b9d6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xedb9b9bc535684287899182683fe3152919734a9'
  file: 'Fortuna.sol'
  line: 269
  has: 'require(SALE_PRIVATE_STARTED_AT > 0, ''FRTN: sale should be active'');'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8e33f53bd5946cf33906678be90302b7f80f6a85'
  fn: 'SALE_PRIVATE_STARTED_AT()(uint256)'
  is: 0
  says: 'SALE_PRIVATE_STARTED_AT at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xedb9b9bc535684287899182683fe3152919734a9'
  file: 'Fortuna.sol'
  lines: [342, 348]
  has: 'function setState(bool publicSaleState_, bool privateSaleState_) external onlyOwner {'
  says: 'the owner can turn one on with setState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x8e33f53bd5946cf33906678be90302b7f80f6a85'
  fn: 'owner()(address)'
  is: '0x5af2b834b4934567ecfb09b8c4a3b9ef570c62ec'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x8e33f53bd5946cf33906678be90302b7f80f6a85'
  fn: 'SALE_PUBLIC_STARTED_AT()(uint256)'
  is: 0
  says: 'the public sale is off'
  for: [what, notes]
- id: shut-also-1
  source: '0xedb9b9bc535684287899182683fe3152919734a9'
  file: 'Fortuna.sol'
  line: 284
  has: 'require(SALE_PUBLIC_STARTED_AT > 0, ''FRTN: sale should be active'');'
  says: 'mint, another signed entry, reverts unless this holds'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (SALE_PRIVATE_STARTED_AT() read; Fortuna.sol:269); the owner can reopen it with setState (line 342); recovery against the signer, no 1271 selector."
  claims: "a7f8ad47ba9bb77efe8f0c27a39ca6f74ae8a5f7a5e2edb9e2ce212d51e32ccc"
related: []
---

## What happens

Fortuna's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: both sales are off. The owner can turn one on; then a signer that takes real code breaks mintPresale. The signer can be replaced first. Its other signed function, mint, is shut too.

## Evidence

- [_mintBase](https://etherscan.io/address/0xedb9b9bc535684287899182683fe3152919734a9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setState](https://etherscan.io/address/0x8e33f53bd5946cf33906678be90302b7f80f6a85#code) change the signer and reopen mintPresale, which is shut at the block.
- The address recovered in its latest signature check on record is [0x33af…b9d6](https://etherscan.io/address/0x33afb45a9b2a0b679d17e4db80891ffdbd68b9d6), an account without code.

## Reviewer notes

### Mechanism

_mintBase (contracts/Fortuna.sol, line 236) recovers a signer on line 257 and tests it on line 257 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/Fortuna.sol, line 334) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SALE_PRIVATE_STARTED_AT() and SALE_PUBLIC_STARTED_AT() are 0, so mintPresale (line 269) and mint (line 284) revert before their signed mint. The owner, an account without code that has sent transactions, can turn them on with setState (line 342); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
