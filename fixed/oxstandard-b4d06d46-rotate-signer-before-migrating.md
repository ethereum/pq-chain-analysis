---
id: oxstandard-b4d06d46-rotate-signer-before-migrating
format: 2
title: 'OxStandard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is sold out at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  name: OxStandard
  code: verified
  code_url: https://etherscan.io/address/0xb4d06d46a8285f4ec79fd294f78a881799d8ced9#code
  copies: 1
  admin: '0xbdd7efd925980cd07a6654227647ce244aca8021'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 283
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  file: contracts/lib/EIP712Whitelisting.sol
  line: 67
  has: return getEIP712RecoverAddress(signature) == whitelistSigningKey;
  says: isEIP712WhiteListed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  file: contracts/lib/EIP712Whitelisting.sol
  line: 45
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe70b5fd0cabf416460f12a32a8de1bcda318719f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  file: '0xStandard.sol'
  lines: [167, 171]
  has: 'require( getState() == SaleState.PrivateSaleDuring || getState() == SaleState.PublicSaleDuring, "Sale not available." );'
  says: 'mintToken reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  fn: 'getState()(uint8)'
  is: 10
  says: 'getState at the block: mintToken is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  file: 'BlockBasedSale.sol'
  lines: [102, 103]
  has: 'function setReserve(uint256 reserve) external onlyOwner { maxReserve = reserve;'
  says: 'the owner can lower the reserve with setReserve'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb4d06d46a8285f4ec79fd294f78a881799d8ced9'
  fn: 'owner()(address)'
  is: '0xbdd7efd925980cd07a6654227647ce244aca8021'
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
  note: "tools/verify_card.py, another model, from --prepare: mintToken is shut at the block (getState() read; 0xStandard.sol:167); the owner can reopen it with setReserve (line 102); recovery against the signer, no 1271 selector."
  claims: "60f879adcc89abfc8a7dfe82b583e85cd7f9d8bfdc167d455e871d04df0a6dab"
related: []
---

## What happens

OxStandard's mintToken checks the stored signer's ECDSA signature and is shut at the block: the public sale is sold out down to the reserve (sale state 10). If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [isEIP712WhiteListed](https://etherscan.io/address/0xb4d06d46a8285f4ec79fd294f78a881799d8ced9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigningAddress and setReserve](https://etherscan.io/address/0xb4d06d46a8285f4ec79fd294f78a881799d8ced9#code) change the signer and reopen mintToken, which is shut at the block.
- The address recovered in its latest signature check on record is [0xe70b…719f](https://etherscan.io/address/0xe70b5fd0cabf416460f12a32a8de1bcda318719f), an account without code.

## Reviewer notes

### Mechanism

isEIP712WhiteListed (contracts/lib/EIP712Whitelisting.sol, line 61) recovers a signer on line 67 and tests it on line 67 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/lib/EIP712Whitelisting.sol, line 45) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getState() is 10, PublicSaleEndSoldOut, since 9,800 tokens are minted against 10,000 less a reserve of 200, so mintToken reverts at line 167. The owner, an account without code that has sent transactions, can lower the reserve with setReserve (line 102); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
