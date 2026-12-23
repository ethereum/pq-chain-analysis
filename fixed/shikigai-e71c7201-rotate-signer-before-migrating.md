---
id: shikigai-e71c7201-rotate-signer-before-migrating
format: 2
title: 'Shikigai: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public mint phase is over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  name: Shikigai
  code: verified
  code_url: https://etherscan.io/address/0xe71c72015f9fd07359f4f2c4632743265fd30281#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee9341b035a9f99a5ad4886048a7fc434061d385'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  file: contracts/shikigai.sol
  line: 73
  has: address signer = ecrecover(digest, _v, _r, _s);
  says: publicMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  file: contracts/shikigai.sol
  line: 74
  has: if (signer != _signer) revert CannotMintFromContract();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  file: contracts/shikigai.sol
  line: 145
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9c42ce3f259a5284ec6f6961ac11310a5771efd1'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  file: 'shikigai.sol'
  line: 65
  has: 'if (currSalesPhase > 1) revert WrongSalesPhase();'
  says: 'publicMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  fn: 'currSalesPhase()(uint8)'
  is: 8
  says: 'currSalesPhase at the block: publicMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  file: 'shikigai.sol'
  lines: [166, 172]
  has: 'function demoteSalesPhase(uint8 amount)'
  says: 'the owner can move the phase back with demoteSalesPhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe71c72015f9fd07359f4f2c4632743265fd30281'
  fn: 'owner()(address)'
  is: '0xee9341b035a9f99a5ad4886048a7fc434061d385'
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
  note: "tools/verify_card.py, another model, from --prepare: publicMint is shut at the block (currSalesPhase() read; shikigai.sol:65); the owner can reopen it with demoteSalesPhase (line 166); recovery against the signer, no 1271 selector."
  claims: "70a0ea2796d7335876466c84895ff46521407404476c57e42c5bc6e82a32b121"
related: []
---

## What happens

Shikigai's publicMint checks the stored signer's ECDSA signature and is shut at the block: the sales phase is 8, past the public mint. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [publicMint](https://etherscan.io/address/0xe71c72015f9fd07359f4f2c4632743265fd30281#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and demoteSalesPhase](https://etherscan.io/address/0xe71c72015f9fd07359f4f2c4632743265fd30281#code) change the signer and reopen publicMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x9c42…efd1](https://etherscan.io/address/0x9c42ce3f259a5284ec6f6961ac11310a5771efd1), an account without code.

## Reviewer notes

### Mechanism

publicMint (contracts/shikigai.sol, line 60) recovers a signer on line 73 and tests it on line 74 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/shikigai.sol, line 145) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currSalesPhase() is 8, so publicMint reverts at line 65. The owner, an account without code that has sent transactions, can move the phase back with demoteSalesPhase (line 166); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
