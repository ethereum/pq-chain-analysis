---
id: loreslittlevillains-f8e17742-rotate-signer-before-migrating
format: 2
title: 'LoresLittleVillains: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed presale is over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  name: LoresLittleVillains
  code: verified
  code_url: https://etherscan.io/address/0xf8e17742e6d1f95c688f2c1d6ac10316275f4478#code
  copies: 1
  upgradeable: 'no'
  admin: '0x353d9cb9b5707faaea1f259ac42101b93e1a5439'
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
  source: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  file: contracts/LoresLittleVillains.sol
  line: 52
  has: address signerCheck = getSigner( msg.sender, quantity.toString(), signature );
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  file: contracts/LoresLittleVillains.sol
  line: 54
  has: if (signerCheck == _signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  file: contracts/LoresLittleVillains.sol
  line: 69
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  file: 'LoresLittleVillains.sol'
  lines: [82, 83]
  has: 'if (saleState == SaleState.preSale) { require( verify(quantity, signature), "Mint: Invalid Address." );'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  fn: 'saleState()(uint8)'
  is: 2
  says: 'saleState at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  file: 'LoresLittleVillains.sol'
  lines: [143, 145]
  has: 'function setSaleState (SaleState newSaleState) external onlyDelegates {'
  says: 'the owner can set the presale state with setSaleState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xf8e17742e6d1f95c688f2c1d6ac10316275f4478'
  fn: 'owner()(address)'
  is: '0x353d9cb9b5707faaea1f259ac42101b93e1a5439'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify recovers ECDSA (line 52) and accepts only stored _signer (line 54); no 1271 selector in code; onlyOwner setSigner (line 69) replaces it, and the owner is a live EOA."
  claims: "d29bbf84f102e0171fd4b7cf9db37bf0cf108cebf96b20183d820de882d0223a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (saleState() read; LoresLittleVillains.sol:82); the owner can reopen it with setSaleState (line 143); recovery against the signer, no 1271 selector."
  claims: "861f395eaaeb5c28e11785c965d727a19aa239622e2dc0ddbca61e465a578c97"
related: []
---

## What happens

LoresLittleVillains's mint checks the stored signer's ECDSA signature and is shut at the block: the sale is public, and the signature is checked only in the presale. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [verify](https://etherscan.io/address/0xf8e17742e6d1f95c688f2c1d6ac10316275f4478#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xf8e17742e6d1f95c688f2c1d6ac10316275f4478#code) changes the signer; only the owner can call it.
- At the block mint is shut; the owner can reopen it with [setSaleState](https://etherscan.io/address/0xf8e17742e6d1f95c688f2c1d6ac10316275f4478#code).

## Reviewer notes

### Mechanism

verify (contracts/LoresLittleVillains.sol, line 51) recovers a signer on line 52 and tests it on line 54 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/LoresLittleVillains.sol, line 69) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 2, publicSale, and mint checks the signature only in the preSale branch (lines 82-83). The owner, an account without code that has sent transactions and a delegate, can set preSale with setSaleState (line 143); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
