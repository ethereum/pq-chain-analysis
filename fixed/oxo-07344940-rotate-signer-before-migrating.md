---
id: oxo-07344940-rotate-signer-before-migrating
format: 2
title: 'Oxo: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  name: Oxo
  code: verified
  code_url: https://etherscan.io/address/0x07344940f840cd1cbaa3c7e683483741a5c3c61a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b9c2982ec6432dbf7a31e668b2c84b6805810dc'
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
  source: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  file: src/contracts/Oxo.sol
  line: 73
  has: .recover(signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  file: src/contracts/Oxo.sol
  line: 74
  has: require(recovered == signer, "Coupon not valid");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  file: src/contracts/Oxo.sol
  line: 163
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  fn: signer()(address)
  is: '0x8bf0aa44b7abfc54f7e87fc9294695c4d7a5efca'
  says: The signer it keeps in storage is 0x8bf0aa44b7abfc54f7e87fc9294695c4d7a5efca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8bf0aa44b7abfc54f7e87fc9294695c4d7a5efca'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  file: 'Oxo.sol'
  line: 75
  has: 'require(whitelistSaleEvent, "Whitelist sale event disabled");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  fn: 'whitelistSaleEvent()(bool)'
  is: false
  says: 'whitelistSaleEvent at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  file: 'Oxo.sol'
  lines: [123, 124]
  has: 'function setWhitelistSale(bool _val) external onlyOwner { whitelistSaleEvent = _val;'
  says: 'the owner can turn it on with setWhitelistSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x07344940f840cd1cbaa3c7e683483741a5c3c61a'
  fn: 'owner()(address)'
  is: '0x2b9c2982ec6432dbf7a31e668b2c84b6805810dc'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint recovers ECDSA (Oxo.sol:73) and requires the stored signer (74), with no 1271 selector; owner-only setSigner (163) rotates it; signer 0x8bf0\u2026efca has no code."
  claims: "b8ce6b8f35cb7b6c15934fab638bc5c750f85db5a38363da72fb58b39a1d1218"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (whitelistSaleEvent() read; Oxo.sol:75); the owner can reopen it with setWhitelistSale (line 123); recovery against the signer, no 1271 selector."
  claims: "0d494f0e10a6f14ae2ec8af8fea61daa9ba3fcbaf71856302e9a0f302c1e36d9"
related: []
---

## What happens

Oxo's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: whitelistSaleEvent is off. The owner can turn it on; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x07344940f840cd1cbaa3c7e683483741a5c3c61a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhitelistSale](https://etherscan.io/address/0x07344940f840cd1cbaa3c7e683483741a5c3c61a#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x8bf0…efca](https://etherscan.io/address/0x8bf0aa44b7abfc54f7e87fc9294695c4d7a5efca), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (src/contracts/Oxo.sol, line 66) recovers a signer on line 73 and tests it on line 74 against the signer it keeps in storage (signer() returns 0x8bf0aa44b7abfc54f7e87fc9294695c4d7a5efca). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/contracts/Oxo.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistSaleEvent() is false at the block, so whitelistMint reverts (line 75). The owner, an account without code that has sent transactions, can turn it on with setWhitelistSale (line 123); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
