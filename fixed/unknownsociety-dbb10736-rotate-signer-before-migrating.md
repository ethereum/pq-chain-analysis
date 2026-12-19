---
id: unknownsociety-dbb10736-rotate-signer-before-migrating
format: 2
title: 'UnknownSociety: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is inactive. If the owner starts the whitelist sale, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  name: UnknownSociety
  code: verified
  code_url: https://etherscan.io/address/0xdbb107362ab58a45f13c2c0a26ee1838b426a482#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3e73ddbfd82d0f83be289db15dc91200af210c4'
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
  source: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  file: UnknownSociety.sol
  line: 1816
  has: return ECDSA.recover(digest, signature) == signer;
  says: _isVerifiedSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  file: UnknownSociety.sol
  line: 1763
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  file: 'UnknownSociety.sol'
  line: 1836
  has: 'require(_stage == saleStage, "Current type of sale is not active");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  fn: 'saleStage()(uint8)'
  is: 0
  says: 'At the block saleStage() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  file: 'UnknownSociety.sol'
  lines:
  - 1746
  - 1747
  has: 'function setSaleStage(SaleStage _newStage) external onlyOwner {'
  says: 'The owner can start the whitelist sale with setSaleStage'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xdbb107362ab58a45f13c2c0a26ee1838b426a482'
  fn: 'owner()(address)'
  is: '0xc3e73ddbfd82d0f83be289db15dc91200af210c4'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 1816 compares ECDSA.recover with the stored signer; no 1271 selector in bytecode; setSigner (line 1763) is onlyOwner and owner 0xc3e7\u2026 is a live EOA (nonce 55)."
  claims: "d2866f3810d8076726d8da7cd5ca65921eb6f3720e7dccfca6b512b53f891116"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: whitelistMint, the signed entry, reverts unless this guard holds; At the block saleStage() is 0, so the guard fails; The owner can start the whitelist sale with setSaleStage; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "278d264b71a7da29f2f2e5611186cc1d5b9048b702f2bb61ddfe05484059337e"
related: []
---

## What happens

UnknownSociety checks the signer's ECDSA signature for whitelist mints, but the sale is inactive. The owner can start the whitelist sale; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isVerifiedSignature](https://etherscan.io/address/0xdbb107362ab58a45f13c2c0a26ee1838b426a482#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleStage](https://etherscan.io/address/0xdbb107362ab58a45f13c2c0a26ee1838b426a482#code) change the signer and start the whitelist sale, which is inactive; only the owner can call them.

## Reviewer notes

### Mechanism

_isVerifiedSignature (UnknownSociety.sol, line 1805) recovers a signer on line 1816 and tests it on line 1816 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (UnknownSociety.sol, line 1763) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStage() is 0, INACTIVE, so whitelistMint, the signed entry, reverts at line 1836. The owner, an account without code that has sent transactions, can start the whitelist sale with setSaleStage (line 1746); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
