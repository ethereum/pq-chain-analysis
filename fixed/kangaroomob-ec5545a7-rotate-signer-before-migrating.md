---
id: kangaroomob-ec5545a7-rotate-signer-before-migrating
format: 2
title: 'KangarooMob: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  name: KangarooMob
  code: verified
  code_url: https://etherscan.io/address/0xec5545a7dce323f6c545755d8250e75ce283fba4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5fa19fd9ae7c404d45d3730f0011beb40c7b72a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  file: KangarooMob.sol
  line: 2944
  has: .recover(signature) == _signerAddress,
  says: _mintNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  file: KangarooMob.sol
  line: 2897
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5740e0413b58850ca77f2ec0286cc8781755f2e0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  file: 'KangarooMob.sol'
  line: 2914
  has: 'require(saleState == SaleState.Presale, "PRESALE_INACTIVE");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  file: 'KangarooMob.sol'
  lines: [2892, 2894]
  has: 'function setSaleState(uint state) external onlyOwner { require(state < 3, "INVALID_SALE_STATE"); saleState = SaleState(state);'
  says: 'the owner can open the presale with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  fn: 'owner()(address)'
  is: '0x5fa19fd9ae7c404d45d3730f0011beb40c7b72a4'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xec5545a7dce323f6c545755d8250e75ce283fba4'
  file: 'KangarooMob.sol'
  line: 2928
  has: 'require(saleState == SaleState.PublicSale, "SALE_INACTIVE");'
  says: 'publicMint, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (saleState() read; KangarooMob.sol:2914); the owner can reopen it with setSaleState (line 2892); recovery against the signer, no 1271 selector."
  claims: "154c712c79fd0db8defc93e6cb7b454c76f27592622825d907a3f9ef91a7b527"
related: []
---

## What happens

KangarooMob's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the sale is closed. The owner can open the presale; then a signer that takes real code breaks presaleMint. The signer can be replaced first. Its other signed function, publicMint, is shut too.

## Evidence

- [_mintNFT](https://etherscan.io/address/0xec5545a7dce323f6c545755d8250e75ce283fba4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleState](https://etherscan.io/address/0xec5545a7dce323f6c545755d8250e75ce283fba4#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x5740…f2e0](https://etherscan.io/address/0x5740e0413b58850ca77f2ec0286cc8781755f2e0), an account without code.

## Reviewer notes

### Mechanism

_mintNFT (KangarooMob.sol, line 2933) recovers a signer on line 2944 and tests it on line 2944 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (KangarooMob.sol, line 2897) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0 at the block, so presaleMint reverts (line 2914). The owner, an account without code that has sent transactions, can open the presale with setSaleState (line 2892); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
