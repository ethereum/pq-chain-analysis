---
id: mdhp2placementregistryv3-b6737b8e-rotate-signer-before-migrating
format: 2
title: 'MDHP2PlacementRegistryV3: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  name: MDHP2PlacementRegistryV3
  code: verified
  code_url: https://etherscan.io/address/0xb6737b8e0969039636d8dda2a6c6f8eedeb638de#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6643e60b9cf3bfb8ad9d06333800ed32839574d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setReservationSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  file: contracts/MDHP2PlacementRegistryV3.sol
  line: 236
  has: if (ECDSA.recover(digest, request.authorizationSignature) != reservationSigner) {
  says: reservePositions recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  file: contracts/MDHP2PlacementRegistryV3.sol
  line: 426
  has: function setReservationSigner
  says: setReservationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  fn: reservationSigner()(address)
  is: '0xfb6d2cb5f81173eb76d97bd46f40dd283e613936'
  says: The signer it keeps in storage is 0xfb6d2cb5f81173eb76d97bd46f40dd283e613936 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfb6d2cb5f81173eb76d97bd46f40dd283e613936'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  file: 'MDHP2PlacementRegistryV3.sol'
  lines: [197, 201]
  has: 'whenNotPaused'
  says: 'reservePositions reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: reservePositions is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  file: 'MDHP2PlacementRegistryV3.sol'
  lines: [448, 449]
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb6737b8e0969039636d8dda2a6c6f8eedeb638de'
  fn: 'owner()(address)'
  is: '0xf6643e60b9cf3bfb8ad9d06333800ed32839574d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 236 compares ECDSA.recover with the stored reservationSigner (0xfb6d\u20263936, no code). The bytecode has no 1271 selector, and the owner can call setReservationSigner (line 426) to replace the signer."
  claims: "a2284839b7949ca7ce26bb3d8c9de935cf3ca3cba5935a0af0c1475212561154"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reservePositions is shut at the block (paused() read; MDHP2PlacementRegistryV3.sol:197); the owner can reopen it with unpause (line 448); recovery against the signer, no 1271 selector."
  claims: "325da4a87ee69890f879c54406f20d2d2551063201d45453b13f0d8aedd134aa"
related: []
---

## What happens

MDHP2PlacementRegistryV3's reservePositions checks the stored signer's ECDSA signature and is shut at the block: the contract is paused. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [reservePositions](https://etherscan.io/address/0xb6737b8e0969039636d8dda2a6c6f8eedeb638de#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setReservationSigner and unpause](https://etherscan.io/address/0xb6737b8e0969039636d8dda2a6c6f8eedeb638de#code) change the signer and reopen reservePositions, which is shut at the block.
- The signer at the block is [0xfb6d…3936](https://etherscan.io/address/0xfb6d2cb5f81173eb76d97bd46f40dd283e613936), an account without code.

## Reviewer notes

### Mechanism

reservePositions (contracts/MDHP2PlacementRegistryV3.sol, line 197) recovers a signer on line 236 and tests it on line 236 against the signer it keeps in storage (reservationSigner() returns 0xfb6d2cb5f81173eb76d97bd46f40dd283e613936). Neither isValidSignature selector is in the code, so that account is never asked. setReservationSigner (contracts/MDHP2PlacementRegistryV3.sol, line 426) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so reservePositions reverts (line 201). The owner, an account without code that has sent transactions, can unpause it with unpause (line 448); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
