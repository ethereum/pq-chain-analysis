---
id: rebels-98ce7eff-rotate-signer-before-migrating
format: 2
title: 'Rebels: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistedMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  name: Rebels
  code: verified
  code_url: https://etherscan.io/address/0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf733f5a42cdb10235a79bb443560b9624acd91b9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  file: contracts/Rebels.sol
  line: 128
  has: .recover(signature);
  says: whitelistedMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  file: contracts/Rebels.sol
  line: 129
  has: require(recovered == whitelistSigner, "Invalid whitelist signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  file: contracts/Rebels.sol
  line: 196
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  fn: whitelistSigner()(address)
  is: '0x3fa063fba5033e30a40fb9cca253296c092c16fb'
  says: The signer it keeps in storage is 0x3fa063fba5033e30a40fb9cca253296c092c16fb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3fa063fba5033e30a40fb9cca253296c092c16fb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  file: 'Rebels.sol'
  line: 124
  has: 'require(whitelistedSaleEnabled, "Whitelisted sale disabled");'
  says: 'whitelistedMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  fn: 'whitelistedSaleEnabled()(bool)'
  is: false
  says: 'whitelistedSaleEnabled at the block: whitelistedMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  file: 'Rebels.sol'
  lines: [156, 157]
  has: 'function enableWhitelistedSale() external onlyOwner { whitelistedSaleEnabled = true;'
  says: 'the owner can turn it on with enableWhitelistedSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b'
  fn: 'owner()(address)'
  is: '0xf733f5a42cdb10235a79bb443560b9624acd91b9'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistedMint is shut at the block (whitelistedSaleEnabled() read; Rebels.sol:124); the owner can reopen it with enableWhitelistedSale (line 156); recovery against the signer, no 1271 selector."
  claims: "55c959699f35d23c089d93447f6b4d15c3d9d875938da13496c6a23ce43d8508"
related: []
---

## What happens

Rebels's whitelistedMint checks the stored signer's ECDSA signature, and at the block whitelistedMint is shut: whitelistedSaleEnabled is off. The owner can turn it on; then a signer that takes real code breaks whitelistedMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistedMint](https://etherscan.io/address/0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner and enableWhitelistedSale](https://etherscan.io/address/0x98ce7effebd16f58c7dd48fe842316cd1ca0be4b#code) change the signer and reopen whitelistedMint, which is shut at the block.
- The signer at the block is [0x3fa0…16fb](https://etherscan.io/address/0x3fa063fba5033e30a40fb9cca253296c092c16fb), an account without code.

## Reviewer notes

### Mechanism

whitelistedMint (contracts/Rebels.sol, line 123) recovers a signer on line 128 and tests it on line 129 against the signer it keeps in storage (whitelistSigner() returns 0x3fa063fba5033e30a40fb9cca253296c092c16fb). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/Rebels.sol, line 196) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistedSaleEnabled() is false at the block, so whitelistedMint reverts (line 124). The owner, an account without code that has sent transactions, can turn it on with enableWhitelistedSale (line 156); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
