---
id: bit-f3144119-rotate-signer-before-migrating
format: 2
title: 'BIT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  name: BIT
  code: verified
  code_url: https://etherscan.io/address/0xf3144119ccbdc96567ac94b4be538a695ebc225e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe592e594b33e391186903d15af35e8d3a31e13f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: contracts/BIT.sol
  line: 107
  has: ECDSA.recover(
  says: isPublicSaleValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: contracts/BIT.sol
  line: 110
  has: ) == verifier;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: contracts/BIT.sol
  line: 84
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  fn: verifier()(address)
  is: '0xdcd532368eeaf94eb3489274d5b258a346e1fee3'
  says: The signer it keeps in storage is 0xdcd532368eeaf94eb3489274d5b258a346e1fee3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdcd532368eeaf94eb3489274d5b258a346e1fee3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: 'BIT.sol'
  line: 121
  has: 'require(publicSaleActive, "PublicSale: Not Active");'
  says: 'publicSaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  fn: 'publicSaleActive()(bool)'
  is: false
  says: 'publicSaleActive at the block: publicSaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: 'BIT.sol'
  lines: [100, 102]
  has: 'function setPublicSaleActive(bool active) external onlyOwner { require(publicSaleActive != active, "PublicSale: Active Same State"); publicSaleActive = active;'
  says: 'the owner can turn it on with setPublicSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  fn: 'owner()(address)'
  is: '0xe592e594b33e391186903d15af35e8d3a31e13f4'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xf3144119ccbdc96567ac94b4be538a695ebc225e'
  file: 'BIT.sol'
  line: 144
  has: 'require(publicSaleActive, "PublicSale: Not Active");'
  says: 'publicSaleMintAPE, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isPublicSaleValid (BIT.sol:105-110) requires ECDSA.recover == verifier with no ERC-1271; the owner can change it via setVerifier; verifier 0xdcd5\u2026fee3 has no code."
  claims: "ec7f9642766fccc88984871dc171253d3f8b27de005d2e6d6028008d2837a7b4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicSaleMint is shut at the block (publicSaleActive() read; BIT.sol:121); the owner can reopen it with setPublicSaleActive (line 100); recovery against the signer, no 1271 selector."
  claims: "f1ee0f0daacf7e995945a616a5c683b86dc0ac48ce10b5ad4e66d0cd7416bb38"
related: []
---

## What happens

BIT's publicSaleMint checks the stored signer's ECDSA signature, and at the block publicSaleMint is shut: the signed public sale is off. The owner can turn it on; then a signer that takes real code breaks publicSaleMint. The signer can be replaced first.

## Evidence

- [isPublicSaleValid](https://etherscan.io/address/0xf3144119ccbdc96567ac94b4be538a695ebc225e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setPublicSaleActive](https://etherscan.io/address/0xf3144119ccbdc96567ac94b4be538a695ebc225e#code) change the signer and reopen publicSaleMint, which is shut at the block.
- The signer at the block is [0xdcd5…fee3](https://etherscan.io/address/0xdcd532368eeaf94eb3489274d5b258a346e1fee3), an account without code.

## Reviewer notes

### Mechanism

isPublicSaleValid (contracts/BIT.sol, line 105) recovers a signer on line 107 and tests it on line 110 against the signer it keeps in storage (verifier() returns 0xdcd532368eeaf94eb3489274d5b258a346e1fee3). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/BIT.sol, line 84) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleActive() is false, so publicSaleMint and publicSaleMintAPE revert at lines 121 and 144. The owner, an account without code that has sent transactions, can turn it on with setPublicSaleActive (line 100); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
