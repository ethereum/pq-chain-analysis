---
id: holyshootsuperdraft-de945e15-rotate-signer-before-migrating
format: 2
title: 'HolyShootSuperDraft: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  name: HolyShootSuperDraft
  code: verified
  code_url: https://etherscan.io/address/0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  file: contracts/HolyShxxtSuperDraft.sol
  line: 187
  has: address signer = ecrecover(digest, _vSig, _rSig, _sSig);
  says: mintByGiveaway recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  file: contracts/HolyShxxtSuperDraft.sol
  line: 188
  has: require(signer == owner(), "The signature is not from us, please check again");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  fn: owner()(address)
  is: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
  says: Its owner is 0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  file: 'HolyShxxtSuperDraft.sol'
  lines: [112, 115]
  has: 'require( !mintPaused, "Store is closed" );'
  says: 'mintByGiveaway reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  fn: 'mintPaused()(bool)'
  is: true
  says: 'mintPaused at the block: mintByGiveaway is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  file: 'HolyShxxtSuperDraft.sol'
  lines: [151, 152]
  has: 'function setMintPaused(bool _mintPaused) external onlyOwner{ mintPaused = _mintPaused;'
  says: 'the owner can unpause it with setMintPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1'
  fn: 'owner()(address)'
  is: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintByGiveaway checks ecrecover == owner() (lines 187-188) with no 1271 path; transferOwnership exists; owner 0xcc2e\u20269ff4 has no code, nonce 192"
  claims: "1a3d0c16423e857fa72adc80cb08451299c2c6c6ed93e3520f67c53568ffbefa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByGiveaway is shut at the block (mintPaused() read; HolyShxxtSuperDraft.sol:112); the owner can reopen it with setMintPaused (line 151); recovery against the signer, no 1271 selector."
  claims: "4e962aeb2521e4f7bca7cac9b878ec7f837d62f6409ac3d2733b5133c03ef916"
related: []
---

## What happens

HolyShootSuperDraft's mintByGiveaway checks its owner's ECDSA signature, and at the block mintByGiveaway is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mintByGiveaway. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [mintByGiveaway](https://etherscan.io/address/0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setMintPaused](https://etherscan.io/address/0xde945e157d8a5f5d9c583d8e719c4dc151c4a1f1#code) change the signer and reopen mintByGiveaway, which is shut at the block.
- The signer at the block is [0xcc2e…9ff4](https://etherscan.io/address/0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4), an account without code.

## Reviewer notes

### Mechanism

mintByGiveaway (contracts/HolyShxxtSuperDraft.sol, line 171) recovers a signer on line 187 and tests it on line 188 against its owner (owner() returns 0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPaused() is true at the block, so mintByGiveaway reverts (line 112). The owner, an account without code that has sent transactions, can unpause it with setMintPaused (line 151); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
