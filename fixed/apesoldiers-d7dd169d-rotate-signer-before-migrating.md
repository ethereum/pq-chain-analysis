---
id: apesoldiers-d7dd169d-rotate-signer-before-migrating
format: 2
title: 'ApeSoldiers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'BuyTokensOnPresale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  name: ApeSoldiers
  code: verified
  code_url: https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code
  copies: 1
  upgradeable: 'no'
  admin: '0x49cda18ea986edecb2791a67e852fb7a9ac71aff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 96
  has: address signer = getSignerAddress(msg.sender, signature);
  says: buyTokensOnPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 97
  has: 'require(signer != address(0) && signer == _signer, ''claim: Invalid signature!'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 169
  has: function changeSignerAddress
  says: changeSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: 'ApeSoldiers.sol'
  line: 89
  has: 'require(preSaleActive, "Sale is closed at this moment");'
  says: 'buyTokensOnPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  fn: 'preSaleActive()(bool)'
  is: false
  says: 'preSaleActive at the block: buyTokensOnPresale is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: 'ApeSoldiers.sol'
  lines: [139, 142]
  has: 'function triggerPresale() public onlyOwner{ require(!publicSaleActive, ''Public sale already active''); preSaleActive = !preSaleActive;'
  says: 'the owner can turn it on with triggerPresale'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  fn: 'owner()(address)'
  is: '0x49cda18ea986edecb2791a67e852fb7a9ac71aff'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-public-on
  call: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  fn: 'publicSaleActive()(bool)'
  is: true
  says: 'the public sale is on, so triggerPresale needs activatePublicSale first'
  for: [what, notes]
- id: shut-public-toggle
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: 'ApeSoldiers.sol'
  lines: [145, 147]
  has: 'function activatePublicSale() public onlyOwner { require(!preSaleActive, ''Deactivate pre-sale first''); publicSaleActive = !publicSaleActive;'
  says: 'activatePublicSale toggles the public sale off while the presale is off'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTokensOnPresale requires the ECDSA-recovered address to equal stored _signer (lines 96-97), with no 1271 selector; the owner's changeSignerAddress (line 169) rotates it."
  claims: "6392416b22acda2ba7b86c5076e3156d2ffaaa7aeaebd39572b2c34c6b6471d3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokensOnPresale is shut at the block (preSaleActive() read; ApeSoldiers.sol:89); the owner can reopen it with triggerPresale (line 139); recovery against the signer, no 1271 selector."
  claims: "c3075d3bc23ab772513ad83c82e8321e25422f4e0bba08d7f6616d876d653a5f"
related: []
---

## What happens

ApeSoldiers's buyTokensOnPresale checks the stored signer's ECDSA signature, and at the block buyTokensOnPresale is shut: preSaleActive is off. The owner can turn it on; then a signer that takes real code breaks buyTokensOnPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyTokensOnPresale](https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSignerAddress](https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code) changes the signer; only the owner can call it.
- At the block preSaleActive is off; the owner can turn it on with [triggerPresale](https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code).

## Reviewer notes

### Mechanism

buyTokensOnPresale (contracts/ApeSoldiers.sol, line 88) recovers a signer on line 96 and tests it on line 97 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSignerAddress (contracts/ApeSoldiers.sol, line 169) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleActive() is false, so buyTokensOnPresale reverts at line 89. The public sale is on; the owner, an account without code that has sent transactions, can switch it off with activatePublicSale (line 145) and then turn the presale on with triggerPresale (line 139); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
