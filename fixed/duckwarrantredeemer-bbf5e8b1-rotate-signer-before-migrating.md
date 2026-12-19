---
id: duckwarrantredeemer-bbf5e8b1-rotate-signer-before-migrating
format: 2
title: 'DuckWarrantRedeemer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The prize pool is empty. If the owner refills it, a signer with real code breaks signed prize claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  name: DuckWarrantRedeemer
  code: verified
  code_url: https://etherscan.io/address/0xbbf5e8b1debf4a3649888426c8b10a42eff51e78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06c5c9d0b864eb1275c17df976b70e3459b0d700'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRandomnessSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 312
  has: address recoveredSigner = ECDSA.recover(
  says: _verifyClaimSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 316
  has: if (recoveredSigner != randomnessSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 173
  has: function setRandomnessSigner
  says: setRandomnessSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  fn: randomnessSigner()(address)
  is: '0x3851f33ba66b77790f53e8c9c724f662ac04187b'
  says: The signer it keeps in storage is 0x3851f33ba66b77790f53e8c9c724f662ac04187b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3851f33ba66b77790f53e8c9c724f662ac04187b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  file: 'DuckWarrantRedeemer.sol'
  line: 132
  has: 'if (prizePoolLength_ == 0) revert RedeemerPrizePoolEmpty();'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  fn: 'prizePoolLength()(uint256)'
  is: 0
  says: 'At the block prizePoolLength() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  file: 'project/contracts/DuckWarrantRedeemer.sol'
  lines:
  - 231
  - 241
  has: 'function onERC721Received('
  says: 'Only the owner can deposit a prize: onERC721Received refuses any other operator'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbbf5e8b1debf4a3649888426c8b10a42eff51e78'
  fn: 'owner()(address)'
  is: '0x06c5c9d0b864eb1275c17df976b70e3459b0d700'
  says: 'The owner is an account with an EIP-7702 delegation that can refill the pool'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x06c5c9d0b864eb1275c17df976b70e3459b0d700'
  is: 'delegation'
  says: 'The owner''s code is an EIP-7702 delegation'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim() checks the ECDSA.recover result against the stored randomnessSigner (lines 312-316), setRandomnessSigner is onlyOwner (line 173), and the signer has no code, so every claim holds."
  claims: "3d4a5e3df9465a8f2e644fbf6eeeb045439b5109cdc4a6667e7964bf8913996c"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: claim, the signed entry, reverts unless this guard holds; At the block prizePoolLength() is 0, so the guard fails; Only the owner can deposit a prize: onERC721Received refuses any other operator; The owner is an account with an EIP-7702 delegation that can refill the pool. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "b4dc7622ce8c3f420cb3387edc1fe8509e66c7701f539f1911429fa755dcf073"
related: []
---

## What happens

DuckWarrantRedeemer checks the signer's ECDSA signature for signed prize claims, but the prize pool is empty and only the owner can refill it. If it does, a signer that takes real code breaks claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyClaimSignature](https://etherscan.io/address/0xbbf5e8b1debf4a3649888426c8b10a42eff51e78#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRandomnessSigner and onERC721Received](https://etherscan.io/address/0xbbf5e8b1debf4a3649888426c8b10a42eff51e78#code) change the signer and refill the prize pool, which is empty; only the owner can do either.
- The signer at the block is [0x3851…187b](https://etherscan.io/address/0x3851f33ba66b77790f53e8c9c724f662ac04187b), an account without code.

## Reviewer notes

### Mechanism

_verifyClaimSignature (project/contracts/DuckWarrantRedeemer.sol, line 293) recovers a signer on line 312 and tests it on line 316 against the signer it keeps in storage (randomnessSigner() returns 0x3851f33ba66b77790f53e8c9c724f662ac04187b). Neither isValidSignature selector is in the code, so that account is never asked. _setRandomnessSigner (project/contracts/DuckWarrantRedeemer.sol, line 321) writes it, called by setRandomnessSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: prizePoolLength() is 0, so claim, the signed entry, reverts at line 132. Only the owner may deposit a prize (onERC721Received, line 240); the owner, an account with an EIP-7702 delegation that has sent transactions, can refill the pool; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
