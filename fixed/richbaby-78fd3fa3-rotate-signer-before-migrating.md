---
id: richbaby-78fd3fa3-rotate-signer-before-migrating
format: 2
title: 'RichBaby: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale phase is on at the block. If the owner starts one, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  name: RichBaby
  code: verified
  code_url: https://etherscan.io/address/0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1b30668149b448c9cb2c9d7b4f125842b4e832e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 123
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  file: contracts/RichBaby.sol
  line: 351
  has: .recover(signature) == signerAddress,
  says: allowListAdopt recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  file: contracts/RichBaby.sol
  line: 132
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  file: 'contracts/RichBaby.sol'
  lines: [136, 142]
  has: 'saleConfig.phase == phase && block.timestamp >= saleConfig.startTimestamp, ''Sale phase mismatch.'''
  says: 'allowListAdopt and publicAdopt revert unless the stored sale phase is theirs and has started'
  for: [what, justification, notes]
- id: shut-phase-enum
  source: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  file: 'contracts/RichBaby.sol'
  lines: [68, 73]
  has: 'enum SalePhase { Paused, Breed, AllowList, Public }'
  says: 'phase 0 is Paused, 2 AllowList, 3 Public'
  for: [what, evidence-3, notes]
- id: shut-flag
  call: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  fn: 'saleConfig()(uint64,uint64,uint8)'
  is: [0, 0, 0]
  says: 'the sale phase is Paused at the block: both signed mints are shut'
  for: [what, evidence-3, justification, notes]
- id: shut-cap
  call: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  fn: 'collectionSize()(uint256)'
  is: 10000
  says: 'the immutable cap is 10,000 tokens'
  for: [what, evidence-3, notes]
- id: shut-minted
  storage: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  slot: 0
  is: 5905
  says: 'the next token index (ERC721A _currentIndex) is 5,905: 4,095 tokens are left under the cap'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  file: 'contracts/RichBaby.sol'
  lines: [396, 408]
  has: 'function startAllowlistSale(uint64 price, uint64 startTime) external onlyOwner { saleConfig = SaleConfig(startTime, price, SalePhase.AllowList); }'
  says: 'the owner can start the allowlist sale with startAllowlistSale, or the public sale with startPublicSale (line 403)'
  for: [what, evidence-3, justification, notes]
- id: shut-owner
  call: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  fn: 'owner()(address)'
  is: '0xe1b30668149b448c9cb2c9d7b4f125842b4e832e'
  says: 'the owner is 0xe1b30668149b448c9cb2c9d7b4f125842b4e832e at the block'
  for: [what, evidence-3, justification, notes]
- id: shut-owner-code
  code: '0xe1b30668149b448c9cb2c9d7b4f125842b4e832e'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-3, justification, notes]
- id: shut-owner-nonce
  nonce: '0xe1b30668149b448c9cb2c9d7b4f125842b4e832e'
  is: 63
  says: 'the owner has sent 63 transactions: a live key'
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowListAdopt/publicAdopt recover against stored signerAddress (RichBaby.sol:351,379; no 1271); owner setSignerAddress (132); phase Paused but live owner (nonce 63) can start a sale"
  claims: "425ca83f3faec102cfb7118cb44bd514365ab1e1bb111cd4e754122d94119c54"
related: []
---

## What happens

RichBaby's allowListAdopt and publicAdopt check the stored signer's ECDSA signature, and at the block both are shut: the sale phase is Paused. The owner can start either sale; then a signer that takes real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowListAdopt](https://etherscan.io/address/0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4#code) changes the signer; only the owner can call it.
- At the block the sale phase is Paused, so both signed mints revert; 4,095 of the 10,000 tokens are left. The owner can start a sale with [startAllowlistSale](https://etherscan.io/address/0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4#code) or startPublicSale.

## Reviewer notes

### Mechanism

allowListAdopt (contracts/RichBaby.sol, line 336) recovers a signer on line 351 and tests it on line 351 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/RichBaby.sol, line 132) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleConfig() reads phase 0 (Paused) at the block, so allowListAdopt and publicAdopt revert on the phase check (lines 138-141). The owner 0xe1b3…832e, an account without code that has sent 63 transactions, can start a sale with startAllowlistSale (line 396), startPublicSale (line 403) or setSaleConfig (line 410). The immutable collectionSize is 10,000 and _currentIndex (slot 0) is 5,905, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
