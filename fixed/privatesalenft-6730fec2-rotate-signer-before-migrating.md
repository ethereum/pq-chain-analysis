---
id: privatesalenft-6730fec2-rotate-signer-before-migrating
format: 2
title: 'PrivateSaleNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6730fec237c266343847464986d798b11d06ef52'
  name: PrivateSaleNFT
  code: verified
  code_url: https://etherscan.io/address/0x6730fec237c266343847464986d798b11d06ef52#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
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
  source: '0x6730fec237c266343847464986d798b11d06ef52'
  file: contracts/PrivateSaleNft.sol
  line: 99
  has: ECDSA.recover(
  says: checkValidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6730fec237c266343847464986d798b11d06ef52'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6730fec237c266343847464986d798b11d06ef52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6730fec237c266343847464986d798b11d06ef52'
  file: contracts/PrivateSaleNft.sol
  line: 104
  has: ) == signerAddress,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6730fec237c266343847464986d798b11d06ef52'
  file: contracts/PrivateSaleNft.sol
  line: 120
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x6730fec237c266343847464986d798b11d06ef52'
  file: 'PrivateSaleNft.sol'
  line: 33
  has: 'require(mintStage == 1 || mintStage == 2, "mint not started");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6730fec237c266343847464986d798b11d06ef52'
  fn: 'mintStage()(uint256)'
  is: 4
  says: 'mintStage at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x6730fec237c266343847464986d798b11d06ef52'
  file: 'PrivateSaleNft.sol'
  lines: [136, 137]
  has: 'function setMintStage(uint256 newVal) public onlyOwner { mintStage = newVal;'
  says: 'the owner can set an open stage with setMintStage'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x6730fec237c266343847464986d798b11d06ef52'
  fn: 'owner()(address)'
  is: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkValidity (PrivateSaleNft.sol:99-104) matches ECDSA.recover to stored signerAddress, no 1271 selector in code; owner-only setSigner (line 120) rotates it, owner is a live EOA"
  claims: "2f9cd1a92a62856435570c5b0d680f3452269797c188823105886f8f38d6ba40"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintStage() read; PrivateSaleNft.sol:33); the owner can reopen it with setMintStage (line 136); recovery against the signer, no 1271 selector."
  claims: "7446ed50c021cd320d4dfe98c0087f3f89781bff66e1f1809cf653b0358765ef"
related: []
---

## What happens

PrivateSaleNFT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the mint stage is 4, ended. The owner can set an open stage; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkValidity](https://etherscan.io/address/0x6730fec237c266343847464986d798b11d06ef52#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x6730fec237c266343847464986d798b11d06ef52#code) changes the signer; only the owner can call it.
- At the block the mint stage is 4, ended; the owner can set an open stage with [setMintStage](https://etherscan.io/address/0x6730fec237c266343847464986d798b11d06ef52#code).

## Reviewer notes

### Mechanism

checkValidity (contracts/PrivateSaleNft.sol, line 93) recovers a signer on line 99 and tests it on line 104 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PrivateSaleNft.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStage() is 4, ended, so mint reverts at line 33. The owner, an account without code that has sent transactions, can set stage 1 or 2 again with setMintStage (line 136); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
