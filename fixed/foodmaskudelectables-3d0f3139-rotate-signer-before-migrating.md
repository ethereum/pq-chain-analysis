---
id: foodmaskudelectables-3d0f3139-rotate-signer-before-migrating
format: 2
title: 'FoodmaskuDelectables: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  name: FoodmaskuDelectables
  code: verified
  code_url: https://etherscan.io/address/0x3d0f31395b0238093a37663c22ac98aa4ac71f0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3680d37542158c2e7856855044a7fc61e8c92f53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 94
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  file: contracts/FoodmaskuDelectables.sol
  line: 146
  has: address signer = recover(hash, goldenTicket);
  says: validateTicket recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  file: contracts/FoodmaskuDelectables.sol
  line: 147
  has: 'require(usedTickets[goldenTicket] < season, "FMD: Presale Used");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  file: contracts/FoodmaskuDelectables.sol
  line: 129
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x44a778a0adabf8d6da9740a9bf99aafd60352558'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  file: 'FoodmaskuDelectables.sol'
  lines: [72, 73]
  has: 'if (startPresaleDate <= block.timestamp && startMintDate > block.timestamp) {'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  fn: 'startMintDate()(uint256)'
  is: 1636497000
  says: 'startMintDate at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  file: 'FoodmaskuDelectables.sol'
  lines: [191, 192]
  has: 'function setStartMintDate(uint256 _startMintDate) external onlyOwner { startMintDate = _startMintDate;'
  says: 'the owner can set a later mint date with setStartMintDate'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3d0f31395b0238093a37663c22ac98aa4ac71f0b'
  fn: 'owner()(address)'
  is: '0x3680d37542158c2e7856855044a7fc61e8c92f53'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (startMintDate() read; FoodmaskuDelectables.sol:72); the owner can reopen it with setStartMintDate (line 191); recovery against the signer, no 1271 selector."
  claims: "bb0a8b4bb329e0d4203f2cdbd1c1059bdc53207ef17c173bf68e8bd2ace9ed30"
related: []
---

## What happens

FoodmaskuDelectables's mint checks the stored signer's ECDSA signature and is shut at the block: the presale window, the only time the signature is checked, closed in November 2021. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [validateTicket](https://etherscan.io/address/0x3d0f31395b0238093a37663c22ac98aa4ac71f0b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and setStartMintDate](https://etherscan.io/address/0x3d0f31395b0238093a37663c22ac98aa4ac71f0b#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x44a7…2558](https://etherscan.io/address/0x44a778a0adabf8d6da9740a9bf99aafd60352558), an account without code.

## Reviewer notes

### Mechanism

validateTicket (contracts/FoodmaskuDelectables.sol, line 141) recovers a signer on line 146 and tests it on line 147 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/FoodmaskuDelectables.sol, line 129) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: startMintDate() is 1636497000 (November 2021), so mint skips the signed presale branch at line 72. The owner, an account without code that has sent transactions, can set a later date with setStartMintDate (line 191); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
