---
id: hipporium-4bd0c396-rotate-signer-before-migrating
format: 2
title: 'Hipporium: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  name: Hipporium
  code: verified
  code_url: https://etherscan.io/address/0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb45d9415629c30156e68b3f3a9f0757a79fc06a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  file: contracts/Hipporium.sol
  line: 107
  has: if(hash.toEthSignedMessageHash().recover(signature) != signer) revert NotWL();
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  file: contracts/Hipporium.sol
  line: 175
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  file: 'Hipporium.sol'
  line: 103
  has: 'if(saleStatus != SaleStatus.PRESALE) revert SaleNotStarted();'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  fn: 'saleStatus()(uint8)'
  is: 2
  says: 'saleStatus at the block: whitelistMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  file: 'Hipporium.sol'
  lines: [165, 166]
  has: 'function setPresaleOn () external onlyOwner { saleStatus = SaleStatus.PRESALE;'
  says: 'the owner can set the presale again with setPresaleOn'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a'
  fn: 'owner()(address)'
  is: '0xb45d9415629c30156e68b3f3a9f0757a79fc06a0'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleStatus() read; Hipporium.sol:103); the owner can reopen it with setPresaleOn (line 165); recovery against the signer, no 1271 selector."
  claims: "9f29f7375aec8cbc1370546d873bbf55bbde57afbf51ee7a8f6b73384bfc27f9"
related: []
---

## What happens

Hipporium's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: the sale status is the public sale, not the presale. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a#code) changes the signer; only the owner can call it.
- At the block the sale status is the public sale, not the presale; the owner can set the presale again with [setPresaleOn](https://etherscan.io/address/0x4bd0c396f58d5a6691feab4ca3711a8c0b8f3b5a#code).

## Reviewer notes

### Mechanism

whitelistMint (contracts/Hipporium.sol, line 102) recovers a signer on line 107 and tests it on line 107 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Hipporium.sol, line 175) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 2 at the block, so whitelistMint reverts (line 103). The owner, an account without code that has sent transactions, can set the presale again with setPresaleOn (line 165); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
