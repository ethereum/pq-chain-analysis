---
id: digiminers-eca22c0f-rotate-signer-before-migrating
format: 2
title: 'DigiMiners: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public sale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  name: DigiMiners
  code: verified
  code_url: https://etherscan.io/address/0xeca22c0fd4ac62d81a5633eb547e6797c9579462#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3f7eabd1298299e5a2512afb5f5251e775021af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 113
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  file: main.sol
  line: 3010
  has: '_signerAddress == checkSign(signature, msg.sender), "DIGI: Invalid Signature"'
  says: publicMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  file: main.sol
  line: 2958
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  file: 'main.sol'
  line: 3005
  has: 'require(whenPublicSaleIsOn() == true, "DIGI: Public Sale Not Started Yet");'
  says: 'publicMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  fn: 'PUBLIC_SALE_END_TIME()(uint256)'
  is: 1670767200
  says: 'PUBLIC_SALE_END_TIME at the block: publicMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  file: 'main.sol'
  lines: [2975, 2980]
  has: 'function changePublicSaleTime(uint256 startTime, uint256 endTime) public onlyOwner { PUBLIC_SALE_START_TIME = startTime; PUBLIC_SALE_END_TIME = endTime;'
  says: 'the owner can set a new window with changePublicSaleTime'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xeca22c0fd4ac62d81a5633eb547e6797c9579462'
  fn: 'owner()(address)'
  is: '0xb3f7eabd1298299e5a2512afb5f5251e775021af'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint is shut at the block (PUBLIC_SALE_END_TIME() read; main.sol:3005); the owner can reopen it with changePublicSaleTime (line 2975); recovery against the signer, no 1271 selector."
  claims: "3aa3eb5fb7be121c175e3bc6419cae8c3fe5c9f047ba563d73a7214e03361849"
related: []
---

## What happens

DigiMiners's publicMint checks the stored signer's ECDSA signature, and at the block publicMint is shut: the public sale window has ended. The owner can set a new window; then a signer that takes real code breaks publicMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [publicMint](https://etherscan.io/address/0xeca22c0fd4ac62d81a5633eb547e6797c9579462#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xeca22c0fd4ac62d81a5633eb547e6797c9579462#code) changes the signer; only the owner can call it.
- At the block the public sale window has ended; the owner can set a new window with [changePublicSaleTime](https://etherscan.io/address/0xeca22c0fd4ac62d81a5633eb547e6797c9579462#code).

## Reviewer notes

### Mechanism

publicMint (main.sol, line 3004) recovers a signer on line 3010 and tests it on line 3010 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (main.sol, line 2958) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PUBLIC_SALE_END_TIME() is 1670767200 at the block, so publicMint reverts (line 3005). The owner, an account without code that has sent transactions, can set a new window with changePublicSaleTime (line 2975); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
