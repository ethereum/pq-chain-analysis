---
id: metabeasts-b02ffc9f-rotate-signer-before-migrating
format: 2
title: 'MetaBeasts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is sold out at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  name: MetaBeasts
  code: verified
  code_url: https://etherscan.io/address/0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2007261e1c354c71cc1fc9597871d5f898339126'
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
  source: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  file: MetaBeasts.sol
  line: 752
  has: return privateSigner == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  file: MetaBeasts.sol
  line: 829
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  file: 'MetaBeasts.sol'
  line: 776
  has: 'require(tokensMinted + quantity <= maxSaleTokens, "EXCEED_PUBLIC");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  fn: 'maxSaleTokens()(uint256)'
  is: 2900
  says: 'maxSaleTokens at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  file: 'MetaBeasts.sol'
  lines: [837, 838]
  has: 'function setPublicReserve(uint256 newCount) external onlyOwner { maxSaleTokens = newCount;'
  says: 'the owner can raise the sale reserve with setPublicReserve'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  fn: 'owner()(address)'
  is: '0x2007261e1c354c71cc1fc9597871d5f898339126'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-minted
  call: '0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6'
  fn: 'tokensMinted()(uint256)'
  is: 2900
  says: '2,900 sale tokens are minted'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner compares hash.recover with stored privateSigner (MetaBeasts.sol:752), no 1271 selector in code; owner-only setSigner (line 829) rotates it; owner is a live EOA."
  claims: "6317916c7d4e3b92bba306668a353db10d7ab0890c2b7c5a117f8e55f9c1536b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (maxSaleTokens() read; MetaBeasts.sol:776); the owner can reopen it with setPublicReserve (line 837); recovery against the signer, no 1271 selector."
  claims: "98067c9b2ad2a7602a06ca82540bb405e5d9e64b88c3b8de03797a9e9b85c1fe"
related: []
---

## What happens

MetaBeasts's mint checks the stored signer's ECDSA signature, and at the block mint is shut: all 2,900 sale tokens are minted. The owner can raise the sale reserve; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6#code) changes the signer; only the owner can call it.
- At the block all 2,900 sale tokens are minted; the owner can raise the sale reserve with [setPublicReserve](https://etherscan.io/address/0xb02ffc9f45dd07cce192d7b8ddddc9eecee13aa6#code).

## Reviewer notes

### Mechanism

matchAddresSigner (MetaBeasts.sol, line 741) recovers a signer on line 752 and tests it on line 752 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (MetaBeasts.sol, line 829) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: tokensMinted() equals maxSaleTokens(), 2,900, so mint reverts at line 776. The owner, an account without code that has sent transactions, can raise it with setPublicReserve (line 837); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
