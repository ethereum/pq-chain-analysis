---
id: silk-59b03c31-rotate-signer-before-migrating
format: 2
title: 'Silk: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  name: Silk
  code: verified
  code_url: https://etherscan.io/address/0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c5b3a1f4999c0a5def76543fceab81bc53d95f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: contracts/Silk.sol
  line: 74
  has: return signer == hash.toEthSignedMessageHash().recover(signature);
  says: verifyForSale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: contracts/Silk.sol
  line: 152
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: 'Silk.sol'
  line: 80
  has: 'if(saleStatus != SaleStatus.SILK) revert SaleNotStarted();'
  says: 'silkMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'saleStatus at the block: silkMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: 'Silk.sol'
  lines: [128, 129]
  has: 'function turnSilkSaleOn() external onlyOwner{ saleStatus = SaleStatus.SILK;'
  says: 'the owner can turn a sale on with turnSilkSaleOn'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  fn: 'owner()(address)'
  is: '0x4c5b3a1f4999c0a5def76543fceab81bc53d95f4'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: 'Silk.sol'
  line: 91
  has: 'if(saleStatus != SaleStatus.OG) revert SaleNotStarted();'
  says: 'ogMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2
  source: '0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9'
  file: 'Silk.sol'
  line: 102
  has: 'if(saleStatus != SaleStatus.RESERVE) revert SaleNotStarted();'
  says: 'reserveMint, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: silkMint is shut at the block (saleStatus() read; Silk.sol:80); the owner can reopen it with turnSilkSaleOn (line 128); recovery against the signer, no 1271 selector."
  claims: "0f8fbe9c2123e84c43485d05eb4a1dbc13875ebe5c8844a167c734c49b8d67af"
related: []
---

## What happens

Silk's silkMint checks the stored signer's ECDSA signature, and at the block silkMint is shut: every sale is off (status INACTIVE). The owner can turn a sale on; then a signer that takes real code breaks silkMint. The signer can be replaced first.

## Evidence

- [verifyForSale](https://etherscan.io/address/0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and turnSilkSaleOn](https://etherscan.io/address/0x59b03c31cca3331a0a593a5c0179f39f8d9b0df9#code) change the signer and reopen silkMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x6884…08a9](https://etherscan.io/address/0x6884efd53b2650679996d3ea206d116356da08a9), an account without code.

## Reviewer notes

### Mechanism

verifyForSale (contracts/Silk.sol, line 72) recovers a signer on line 74 and tests it on line 74 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Silk.sol, line 152) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0, INACTIVE, so silkMint, ogMint and reserveMint revert at lines 80, 91 and 102. The owner, an account without code that has sent transactions, can turn a sale on with turnSilkSaleOn (line 128) or its siblings; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
