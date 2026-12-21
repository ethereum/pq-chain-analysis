---
id: keepersoptimized-37f58322-rotate-signer-before-migrating
format: 2
title: 'KeepersOptimized: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPublic is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  name: KeepersOptimized
  code: verified
  code_url: https://etherscan.io/address/0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92a71ce6bb71f40a4d6d47ed17a3856a8223c0e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  file: src/contracts/nft/KeepersOptimized.sol
  line: 222
  has: if (signerAddress != ecrecover(messageDigest, v, r, s)) revert SignatureMismatch();
  says: mintPublic recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  file: src/contracts/nft/KeepersOptimized.sol
  line: 133
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  fn: signerAddress()(address)
  is: '0x76813a60f3c54bcd4b73b04abce2d943e0c5c7af'
  says: The signer it keeps in storage is 0x76813a60f3c54bcd4b73b04abce2d943e0c5c7af at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x76813a60f3c54bcd4b73b04abce2d943e0c5c7af'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  file: 'KeepersOptimized.sol'
  line: 293
  has: 'if (paused) revert ContractPaused();'
  says: 'mintPublic reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintPublic is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  file: 'KeepersOptimized.sol'
  lines: [127, 128]
  has: 'function setPaused(bool _state) external payable onlyOwner { paused = _state;'
  says: 'the owner can turn it off with setPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142'
  fn: 'owner()(address)'
  is: '0x92a71ce6bb71f40a4d6d47ed17a3856a8223c0e0'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintPublic checks ecrecover against the stored signerAddress (line 222) with no ERC-1271 path; the owner-only setSignerAddress (line 133) replaces it; the signer 0x7681\u2026c7af has no code."
  claims: "a1907b5acc8ab6bc272e7a288a93686f8293445774f632cd7d040377c8e9df66"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPublic is shut at the block (paused() read; KeepersOptimized.sol:293); the owner can reopen it with setPaused (line 127); recovery against the signer, no 1271 selector."
  claims: "0f8defd43e1cfd8921f4eefd2f813906d5f16b641369cb75045fae82aedbeea1"
related: []
---

## What happens

KeepersOptimized's mintPublic checks the stored signer's ECDSA signature, and at the block mintPublic is shut: paused is on. The owner can turn it off; then a signer that takes real code breaks mintPublic. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintPublic](https://etherscan.io/address/0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPaused](https://etherscan.io/address/0x37f58322bdc5f9a50e60b50b58bbd712f8fd1142#code) change the signer and reopen mintPublic, which is shut at the block.
- The signer at the block is [0x7681…c7af](https://etherscan.io/address/0x76813a60f3c54bcd4b73b04abce2d943e0c5c7af), an account without code.

## Reviewer notes

### Mechanism

mintPublic (src/contracts/nft/KeepersOptimized.sol, line 210) recovers a signer on line 222 and tests it on line 222 against the signer it keeps in storage (signerAddress() returns 0x76813a60f3c54bcd4b73b04abce2d943e0c5c7af). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/contracts/nft/KeepersOptimized.sol, line 133) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mintPublic reverts (line 293). The owner, an account without code that has sent transactions, can turn it off with setPaused (line 127); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
