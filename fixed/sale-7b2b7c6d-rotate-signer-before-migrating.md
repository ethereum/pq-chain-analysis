---
id: sale-7b2b7c6d-rotate-signer-before-migrating
format: 2
title: 'sale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window is closed. If the owner or an account the token allows reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  name: sale
  code: verified
  code_url: https://etherscan.io/address/0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90dbd11d4842ae3b51cd0ab1ecc32bd8cd756307'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with UpdateSaleConfiguration before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  file: contracts/ssp/sale/SaleContract.sol
  line: 284
  has: address recovered = ecrecover(data, sigV, sigR, sigS);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  file: contracts/ssp/sale/SaleContract.sol
  line: 285
  has: return recovered == _projectSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  file: contracts/ssp/sale/SaleContract.sol
  line: 98
  has: function UpdateSaleConfiguration
  says: UpdateSaleConfiguration changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  file: 'SaleContract.sol'
  line: 219
  has: 'require(checkPresaleIsActive(), "Sale: Presale is not active");'
  says: 'mint_approved reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  fn: 'checkPresaleIsActive()(bool)'
  is: false
  says: 'checkPresaleIsActive at the block: mint_approved is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  file: 'SaleContract.sol'
  lines: [98, 113]
  has: 'function UpdateSaleConfiguration(SaleConfiguration memory config) public onlyAllowed {'
  says: 'the owner or an account the token allows can set a new presale window with UpdateSaleConfiguration'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7'
  fn: 'owner()(address)'
  is: '0x90dbd11d4842ae3b51cd0ab1ecc32bd8cd756307'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (SaleContract.sol:284-285) checks ecrecover against stored _projectSigner, no 1271 selector; UpdateSaleConfiguration (line 120) rewrites it, callable by live EOA owner"
  claims: "2423867a2ec9172f4ee5187d0039fe275926b6b6f4d76cb84aef3ded961633da"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint_approved is shut at the block (SaleContract.sol:219); the owner or an account the token allows can reopen it with UpdateSaleConfiguration (line 98)."
  claims: "2f02530dfcd5194b99417db50a6af541d6505a6660ddcbfe8c5a88689ff6cf26"
related: []
---

## What happens

sale's mint_approved checks the stored signer's ECDSA signature and is shut at the block: the presale window is closed. If the owner or an account the token allows reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [verify](https://etherscan.io/address/0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [UpdateSaleConfiguration](https://etherscan.io/address/0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7#code) changes the signer.
- At the block mint_approved is shut; the owner or an account the token allows can reopen it with [UpdateSaleConfiguration](https://etherscan.io/address/0x7b2b7c6d7413b36a3359e3be30a065e2cfa9fff7#code).

## Reviewer notes

### Mechanism

verify (contracts/ssp/sale/SaleContract.sol, line 255) recovers a signer on line 284 and tests it on line 285 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. UpdateSaleConfiguration (contracts/ssp/sale/SaleContract.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: checkPresaleIsActive() is false, so mint_approved reverts at line 219. The owner, an account without code that has sent transactions, can set a new window with UpdateSaleConfiguration (line 98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
