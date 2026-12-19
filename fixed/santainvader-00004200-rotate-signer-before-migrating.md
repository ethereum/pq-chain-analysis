---
id: santainvader-00004200-rotate-signer-before-migrating
format: 2
title: 'SantaInvader: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No presents are left. If the owner deposits more, a signer with real code breaks openPresent.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00004200ea0060d300ba0005550036d075ace475'
  name: SantaInvader
  code: verified
  code_url: https://etherscan.io/address/0x00004200ea0060d300ba0005550036d075ace475#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61c814de445cb3b0bca43808138a6e11f3ea1929'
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
  source: '0x00004200ea0060d300ba0005550036d075ace475'
  file: contracts/SantaInvader.sol
  line: 24
  has: address signer = _recoverWallet(msg.sender, _count, _signature);
  says: openPresent recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00004200ea0060d300ba0005550036d075ace475'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00004200ea0060d300ba0005550036d075ace475'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x00004200ea0060d300ba0005550036d075ace475'
  file: contracts/SantaInvader.sol
  line: 26
  has: require(signer == _verifier, "Unverified transaction");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x00004200ea0060d300ba0005550036d075ace475'
  file: contracts/SantaInvader.sol
  line: 90
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x00004200ea0060d300ba0005550036d075ace475'
  file: 'contracts/SantaInvader.sol'
  line: 31
  has: 'uint256 total = totalCount--;'
  says: 'openPresent, the signed entry, decrements totalCount with checked arithmetic, so it reverts when no present is left'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x00004200ea0060d300ba0005550036d075ace475'
  fn: 'totalCount()(uint256)'
  is: 0
  says: 'At the block totalCount() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x00004200ea0060d300ba0005550036d075ace475'
  file: 'contracts/SantaInvader.sol'
  lines:
  - 94
  - 97
  has: ') external onlyOwner {'
  says: 'The owner can add presents with depositNFTs'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x00004200ea0060d300ba0005550036d075ace475'
  fn: 'owner()(address)'
  is: '0x61c814de445cb3b0bca43808138a6e11f3ea1929'
  says: 'The owner, who can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x61c814de445cb3b0bca43808138a6e11f3ea1929'
  is: delegation
  says: 'The owner is an account delegated with EIP-7702, so its key still acts'
  for:
  - notes
- id: owner-nonce
  nonce: '0x61c814de445cb3b0bca43808138a6e11f3ea1929'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: openPresent requires ECDSA recovery to equal stored _verifier (SantaInvader.sol:24,26), no 1271 selector; onlyOwner setVerifier (line 90) rotates it and the owner is live."
  claims: "6facefbe784abd5cc91d41b7aafcc977743da8142c55d526bf1d1865b1ab7d8c"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openPresent checks ECDSA vs _verifier (SantaInvader.sol:24,26) then totalCount-- (line 31, 0.8 checked) reverts at totalCount 0; onlyOwner depositNFTs/setVerifier, owner live"
  claims: "e20ad7e19113ac15ef2e946948487f271d50c9f28cd1123ec84f49105110b576"
related: []
---

## What happens

SantaInvader checks the signer's ECDSA signature in openPresent, but no present is left to open. The owner can deposit more; then a signer that takes real code breaks openPresent. EIP-7702 delegations still work. setVerifier changes the signer.

## Evidence

- [openPresent](https://etherscan.io/address/0x00004200ea0060d300ba0005550036d075ace475#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and depositNFTs](https://etherscan.io/address/0x00004200ea0060d300ba0005550036d075ace475#code) change the signer and add presents, of which none is left, so openPresent is off; only the owner can call them.

## Reviewer notes

### Mechanism

openPresent (contracts/SantaInvader.sol, line 23) recovers a signer on line 24 and tests it on line 26 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/SantaInvader.sol, line 90) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalCount() is 0, so openPresent, the signed entry, reverts when it decrements it on line 31. The owner, an account delegated with EIP-7702 that has sent transactions, can add presents with depositNFTs (line 94, onlyOwner on line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
