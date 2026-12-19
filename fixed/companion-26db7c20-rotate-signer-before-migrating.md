---
id: companion-26db7c20-rotate-signer-before-migrating
format: 2
title: 'Companion: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhiteListMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  name: Companion
  code: verified
  code_url: https://etherscan.io/address/0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4704a6507ed359f78f1c0280359f9a72afe6b02f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the signer with setSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  file: Companion.sol
  line: 1611
  has: return messageHash.recover(_signature) == _signatureVerifier;
  says: isUserWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  file: Companion.sol
  line: 1621
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4704a6507ed359f78f1c0280359f9a72afe6b02f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  file: 'Companion.sol'
  line: 1585
  has: 'require(isWhitelistSale, "Whitelist sale: Inactive");'
  says: 'whiteListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  fn: 'isWhitelistSale()(bool)'
  is: false
  says: 'isWhitelistSale at the block: whiteListMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  file: 'Companion.sol'
  lines: [1625, 1626]
  has: 'function togglePreSale() external onlyOwner { isWhitelistSale = !isWhitelistSale;'
  says: 'the owner can turn it on with togglePreSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c'
  fn: 'owner()(address)'
  is: '0x4704a6507ed359f78f1c0280359f9a72afe6b02f'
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
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint is shut at the block (isWhitelistSale() read; Companion.sol:1585); the owner can reopen it with togglePreSale (line 1625); recovery against the signer, no 1271 selector."
  claims: "bf5ed4f5e2f3998c6398b0d8a62c0ad12e292dc7d7b9e9190535b48672706a5e"
related: []
---

## What happens

Companion's whiteListMint checks the stored signer's ECDSA signature, and at the block whiteListMint is shut: isWhitelistSale is off. The owner can turn it on; then a signer that takes real code breaks whiteListMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isUserWhitelisted](https://etherscan.io/address/0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier and togglePreSale](https://etherscan.io/address/0x26db7c201cf83b0a5f4e764e854b9f108ef0e71c#code) change the signer and reopen whiteListMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x4704…b02f](https://etherscan.io/address/0x4704a6507ed359f78f1c0280359f9a72afe6b02f), an account without code.

## Reviewer notes

### Mechanism

isUserWhitelisted (Companion.sol, line 1609) recovers a signer on line 1611 and tests it on line 1611 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (Companion.sol, line 1621) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelistSale() is false at the block, so whiteListMint reverts (line 1585). The owner, an account without code that has sent transactions, can turn it on with togglePreSale (line 1625); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
