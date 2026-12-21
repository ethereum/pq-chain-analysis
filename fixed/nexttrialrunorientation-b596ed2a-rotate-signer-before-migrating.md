---
id: nexttrialrunorientation-b596ed2a-rotate-signer-before-migrating
format: 2
title: 'NextTrialRunOrientation: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  name: NextTrialRunOrientation
  code: verified
  code_url: https://etherscan.io/address/0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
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
  source: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  file: contracts/NextTrialRunOrientation.sol
  line: 236
  has: address signer = ecrecover(digest, _vSig, _rSig, _sSig);
  says: mintByGiveaway recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  file: contracts/NextTrialRunOrientation.sol
  line: 237
  has: require(signer == owner(), "The signature is not from us, please check again");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  fn: owner()(address)
  is: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
  says: Its owner is 0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  file: 'NextTrialRunOrientation.sol'
  lines: [123, 126]
  has: 'require( !mintPaused, "Store is closed" );'
  says: 'mintByGiveaway reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  fn: 'mintPaused()(bool)'
  is: true
  says: 'mintPaused at the block: mintByGiveaway is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  file: 'NextTrialRunOrientation.sol'
  lines: [186, 187]
  has: 'function setMintPaused(bool _mintPaused) external onlyOwner{ mintPaused = _mintPaused;'
  says: 'the owner can unpause it with setMintPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407'
  fn: 'owner()(address)'
  is: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintByGiveaway checks ecrecover against owner() (lines 236-237) with no 1271 path; owner is a code-less EOA, and transferOwnership can replace it, so PQ-17 fits."
  claims: "dca82564faae1d7ddf2a43cdc17ff7dc0c4162f912e53ab9e4b52215eba82033"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByGiveaway is shut at the block (mintPaused() read; NextTrialRunOrientation.sol:123); the owner can reopen it with setMintPaused (line 186); recovery against the signer, no 1271 selector."
  claims: "acec7ce96ad4360cc085c2bb49b0cf06411d2a4ccebe643f322bdf5a5fc2d2cc"
related: []
---

## What happens

NextTrialRunOrientation's mintByGiveaway checks its owner's ECDSA signature, and at the block mintByGiveaway is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mintByGiveaway. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [mintByGiveaway](https://etherscan.io/address/0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setMintPaused](https://etherscan.io/address/0xb596ed2a9edee1f2300bc4fe8ad809c16a42b407#code) change the signer and reopen mintByGiveaway, which is shut at the block.
- The signer at the block is [0x5991…2fa9](https://etherscan.io/address/0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9), an account without code.

## Reviewer notes

### Mechanism

mintByGiveaway (contracts/NextTrialRunOrientation.sol, line 221) recovers a signer on line 236 and tests it on line 237 against its owner (owner() returns 0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPaused() is true at the block, so mintByGiveaway reverts (line 123). The owner, an account without code that has sent transactions, can unpause it with setMintPaused (line 186); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
