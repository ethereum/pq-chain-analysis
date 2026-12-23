---
id: metazoosale-4b2144e5-rotate-signer-before-migrating
format: 2
title: 'metaZooSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist window has closed. If the owner sets a new window, a signer with real code breaks whitelist buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  name: metaZooSale
  code: verified
  code_url: https://etherscan.io/address/0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc28e36160fa592bea6ba851c43deae506a5ea1c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changePresigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  file: contracts/metaZooSale.sol
  line: 136
  has: address recovered = ECDSA.recover(_hash, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  file: contracts/metaZooSale.sol
  line: 137
  has: return (presigner == recovered);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  file: contracts/metaZooSale.sol
  line: 240
  has: function changePresigner
  says: changePresigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  fn: presigner()(address)
  is: '0x510c2b0b54829e600e12fe9d364dfd7044d2e52e'
  says: The signer it keeps in storage is 0x510c2b0b54829e600e12fe9d364dfd7044d2e52e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x510c2b0b54829e600e12fe9d364dfd7044d2e52e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  file: 'contracts/metaZooSale.sol'
  lines:
  - 104
  - 105
  has: 'whiteListSalesActive(),'
  says: 'whiteListBySignature, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  fn: 'whiteListSalesActive()(bool)'
  is: false
  says: 'At the block whiteListSalesActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  file: 'contracts/metaZooSale.sol'
  lines:
  - 244
  - 251
  has: 'function resetSalesStatus('
  says: 'The owner can set a new window with resetSalesStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f'
  fn: 'owner()(address)'
  is: '0xbc28e36160fa592bea6ba851c43deae506a5ea1c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (metaZooSale.sol:136-137) compares ECDSA.recover with stored presigner, no 1271 selector; changePresigner (240) rotates it; presigner 0x510c\u2026e52e has no code at the block."
  claims: "0790fb35092d0623b0aa4af34c659a8e85689d1cf44e1b95dc509c73f5be5e53"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('whiteListSalesActive(),') that fails at the block ( fn: 'whiteListSalesActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function resetSalesStatus('). Every claim is backed by a check that passed on the node."
  claims: "358c43c0fb291c647b5dedd4037e362b82a05cc9620278372674e0a176f8c1f9"
related: []
---

## What happens

metaZooSale checks the signer's ECDSA signature for whitelist buys, but the whitelist window has closed. The owner can set a new window; then a signer that takes real code breaks whitelist buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changePresigner and resetSalesStatus](https://etherscan.io/address/0x4b2144e59f7e286d8e7b7a4cbbb94b042e2b791f#code) change the signer and set a new whitelist window, which has closed; only the owner can call them.
- The signer at the block is [0x510c…e52e](https://etherscan.io/address/0x510c2b0b54829e600e12fe9d364dfd7044d2e52e), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/metaZooSale.sol, line 125) recovers a signer on line 136 and tests it on line 137 against the signer it keeps in storage (presigner() returns 0x510c2b0b54829e600e12fe9d364dfd7044d2e52e). Neither isValidSignature selector is in the code, so that account is never asked. changePresigner (contracts/metaZooSale.sol, line 240) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whiteListSalesActive() is false, so whiteListBySignature, the signed entry, reverts at lines 104-105. The owner, an account without code that has sent transactions, can set a new window with resetSalesStatus (line 244); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
