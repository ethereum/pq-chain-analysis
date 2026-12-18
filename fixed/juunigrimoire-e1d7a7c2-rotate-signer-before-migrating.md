---
id: juunigrimoire-e1d7a7c2-rotate-signer-before-migrating
format: 2
title: 'JuuniGrimoire: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'BestowGrimoire is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  name: JuuniGrimoire
  code: verified
  code_url: https://etherscan.io/address/0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3976ef8be873de55f77ef635344b14c7e1b6730b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 163
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  file: contracts/JuuniGrimoire.sol
  line: 258
  has: .recover(signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  file: contracts/JuuniGrimoire.sol
  line: 260
  has: if (signedAddress != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  file: contracts/JuuniGrimoire.sol
  line: 219
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  fn: signer()(address)
  is: '0x264d6dfbd0678578bb627d7654205b62a12ebe34'
  says: The signer it keeps in storage is 0x264d6dfbd0678578bb627d7654205b62a12ebe34 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x264d6dfbd0678578bb627d7654205b62a12ebe34'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  file: 'JuuniGrimoire.sol'
  line: 91
  has: 'if (saleState == SaleState.CLOSED) revert SaleInactive();'
  says: 'bestowGrimoire reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState at the block: bestowGrimoire is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  file: 'JuuniGrimoire.sol'
  lines: [193, 194]
  has: 'function setSaleState(SaleState newSaleState) external onlyOwner { saleState = newSaleState;'
  says: 'the owner can set the state it needs with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5'
  fn: 'owner()(address)'
  is: '0x3976ef8be873de55f77ef635344b14c7e1b6730b'
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x3976ef8be873de55f77ef635344b14c7e1b6730b'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: bestowGrimoire is shut at the block (saleState() read; JuuniGrimoire.sol:91); the owner can reopen it with setSaleState (line 193); recovery against the signer, no 1271 selector."
  claims: "b1150d9bfdde64f827a506b091011e8a5062966f458e713e4301b16e83c474c3"
related: []
---

## What happens

JuuniGrimoire's bestowGrimoire checks the stored signer's ECDSA signature and is shut at the block: saleState is not in the state bestowGrimoire needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleState](https://etherscan.io/address/0xe1d7a7c25d6bacd2af454a7e863e7b611248c3e5#code) change the signer and reopen bestowGrimoire, which is shut at the block.
- The signer at the block is [0x264d…be34](https://etherscan.io/address/0x264d6dfbd0678578bb627d7654205b62a12ebe34), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/JuuniGrimoire.sol, line 252) recovers a signer on line 258 and tests it on line 260 against the signer it keeps in storage (signer() returns 0x264d6dfbd0678578bb627d7654205b62a12ebe34). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/JuuniGrimoire.sol, line 219) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0 at the block, so bestowGrimoire reverts (line 91). The owner, a Safe with a threshold of 2, can set the state it needs with setSaleState (line 193); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
