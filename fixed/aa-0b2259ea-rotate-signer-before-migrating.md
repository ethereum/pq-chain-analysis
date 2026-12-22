---
id: aa-0b2259ea-rotate-signer-before-migrating
format: 2
title: 'AA: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mints that check signatures are paused. If the owner unpauses, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  name: AA
  code: verified
  code_url: https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf61577e39151dc72ae2c4581bedb0f394c662a7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWalletSignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: contracts/AA.sol
  line: 186
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: contracts/AA.sol
  line: 222
  has: function setWalletSignature
  says: setWalletSignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused-condition
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: 'contracts/AA.sol'
  line: 53
  has: 'require(!paused, "The contract is paused!");'
  says: mintWL, a caller of verify, runs only when the contract is not paused
  for:
  - what
  - justification
  - notes
- id: paused-flag
  call: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  fn: 'paused()(bool)'
  is: true
  says: The contract is paused at the block, so signed mints revert
  for:
  - what
  - evidence-3
  - notes
- id: paused-setter
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: 'contracts/AA.sol'
  lines:
  - 144
  - 145
  has: 'function setPaused(bool _state) public onlyOwner {'
  says: The owner can unpause the contract
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  fn: 'owner()(address)'
  is: '0xf61577e39151dc72ae2c4581bedb0f394c662a7f'
  says: The owner is an account without code that can unpause
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (AA.sol:186) accepts only the stored __walletSignature via ecrecover, with no 1271 selector in the code; owner-only setWalletSignature (AA.sol:222) rotates it, and the owner is a live key."
  claims: "e7e316a161540e896e1803ead061a5861bd9ccfd83ef301faa761636ba8c2bcc"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA against the stored signer; mintWL and freeMint, its only callers, require !paused (AA.sol:53) and paused() is true; the owner, an account without code, can unpause with setPaused (line 144). Every claim is backed."
  claims: "673b7c955049e6872a1eb2b8205677543aa309fc5b42611f4d9c9d65a04fc09d"
related: []
---

## What happens

AA checks the stored signer's ECDSA signature for whitelist and free mints, but both are paused. The owner can unpause; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWalletSignature](https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code) changes the signer; only the owner can call it.
- The contract is [paused](https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#readContract); the owner can unpause it with setPaused.

## Reviewer notes

### Mechanism

verify (contracts/AA.sol, line 178) recovers a signer on line 186 and tests it on line 186 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWalletSignature (contracts/AA.sol, line 222) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mintWL and freeMint, the only callers of verify (line 56 and 63), revert. The owner, an account without code that has sent transactions, can unpause with setPaused (line 144); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
