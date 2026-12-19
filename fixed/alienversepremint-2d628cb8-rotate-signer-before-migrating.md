---
id: alienversepremint-2d628cb8-rotate-signer-before-migrating
format: 2
title: 'AlienVersePreMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale has ended. If the owner sets a new end time, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  name: AlienVersePreMint
  code: verified
  code_url: https://etherscan.io/address/0x2d628cb85ea75dc19f32dd313c613a2dace48eac#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9d47487cf5543679fd1b82bd9af67bd83fb7407'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  file: contracts/AlienVersePreMint.sol
  line: 60
  has: if (ECDSA.recover(digest, signature) != _validator) {
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  file: contracts/AlienVersePreMint.sol
  line: 95
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  file: 'contracts/AlienVersePreMint.sol'
  lines:
  - 72
  - 75
  has: 'whiteMintEnd == 0 || block.timestamp <= whiteMintEnd,'
  says: whiteListMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  fn: 'whiteMintEnd()(uint256)'
  is: 1700301599
  says: At the block whiteMintEnd() is 1700301599, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  file: 'contracts/AlienVersePreMint.sol'
  lines:
  - 103
  - 104
  has: 'function setWhiteMintEnd(uint256 whiteMintEnd_) public onlyOwner {'
  says: The owner can set a new end time with setWhiteMintEnd
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2d628cb85ea75dc19f32dd313c613a2dace48eac'
  fn: 'owner()(address)'
  is: '0xc9d47487cf5543679fd1b82bd9af67bd83fb7407'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature compares ECDSA.recover with stored _validator (line 60), no 1271 selector in bytecode; owner-only setValidator (line 95) rotates it and owner is a live EOA"
  claims: "16c15ce97c284ceda54d1968964684e1155cd5d16575453d0a5689c2a6603698"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('whiteMintEnd == 0 || block.timestamp <= whiteMintEnd,') that fails at the block ( fn: 'whiteMintEnd()(uint256)'  is: 1700301599 ); the owner, an account without code, can reopen it ('function setWhiteMintEnd(uint256 whiteMintEnd_) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "4b5ef7f8cccfd849f96b3ecb8681d6560c427ab9c083277d9fd7132426e303f9"
related: []
---

## What happens

AlienVersePreMint checks the signer's ECDSA signature for whitelist mints, but the whitelist sale ended in November 2023. The owner can set a new end time; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x2d628cb85ea75dc19f32dd313c613a2dace48eac#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator and setWhiteMintEnd](https://etherscan.io/address/0x2d628cb85ea75dc19f32dd313c613a2dace48eac#code) change the signer and set a new whitelist end time (the sale ended in November 2023); only the owner can call them.

## Reviewer notes

### Mechanism

verifySignature (contracts/AlienVersePreMint.sol, line 46) recovers a signer on line 60 and tests it on line 60 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/AlienVersePreMint.sol, line 95) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whiteMintEnd() is 1700301599, a time in November 2023, so whiteListMint, the signed entry, reverts at lines 72-75. The owner, an account without code that has sent transactions, can set a new end time with setWhiteMintEnd (line 103); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
