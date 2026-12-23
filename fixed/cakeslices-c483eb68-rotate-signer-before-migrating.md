---
id: cakeslices-c483eb68-rotate-signer-before-migrating
format: 2
title: 'CakeSlices: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No cake has been cut. If the owner cuts a cake, a signer with real code breaks signed slice mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  name: CakeSlices
  code: verified
  code_url: https://etherscan.io/address/0xc483eb6897ade01eb17937f46515751e3de99f6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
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
  source: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  file: CakeSlices.sol
  line: 1653
  has: require(recover(hash,signature) == signer, "Invalid Signature");
  says: mintSlice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  file: CakeSlices.sol
  line: 1555
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  fn: signer()(address)
  is: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  says: The signer it keeps in storage is 0x5fb0cb478cda3e95467045f7a256094094fa19e1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  file: 'CakeSlices.sol'
  line: 1636
  has: 'require(_cake.sliced, "The cake has not been cut");'
  says: 'mintSlice, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  fn: 'totalSupply()(uint256)'
  is: 0
  says: 'At the block totalSupply() is 0: no cake has been cut, since cutting mints ten slices'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  file: 'CakeSlices.sol'
  lines:
  - 1599
  - 1611
  has: 'function sliceCake(uint256 tokenId, uint256 maxTokens) external onlyOwner {'
  says: 'The owner can cut a cake with sliceCake'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc483eb6897ade01eb17937f46515751e3de99f6d'
  fn: 'owner()(address)'
  is: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintSlice (CakeSlices.sol:1653) checks ecrecover against the stored signer with no ERC-1271 path; owner-only setSigner (1555) replaces it; the signer has no code at the block."
  claims: "e58af965272d8dbcae65dd34bc2f660eabdcff4f95b617183a05129ed9516a7f"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: mintSlice, the signed entry, reverts unless this guard holds; At the block totalSupply() is 0: no cake has been cut, since cutting mints ten slices; The owner can cut a cake with sliceCake; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "e546f025d23e2f09efe79c0e714a49176f89d56d79746afed1b4ba357355209b"
related: []
---

## What happens

CakeSlices checks the signer's ECDSA signature for signed slice mints, but no cake has been cut. The owner can cut a cake; then a signer that takes real code breaks signed slice mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintSlice](https://etherscan.io/address/0xc483eb6897ade01eb17937f46515751e3de99f6d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and sliceCake](https://etherscan.io/address/0xc483eb6897ade01eb17937f46515751e3de99f6d#code) change the signer and cut a cake; none has been cut; only the owner can call them.
- The signer at the block is [0x5fb0…19e1](https://etherscan.io/address/0x5fb0cb478cda3e95467045f7a256094094fa19e1), an account without code.

## Reviewer notes

### Mechanism

mintSlice (CakeSlices.sol, line 1630) recovers a signer on line 1653 and tests it on line 1653 against the signer it keeps in storage (signer() returns 0x5fb0cb478cda3e95467045f7a256094094fa19e1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (CakeSlices.sol, line 1555) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 0, and cutting a cake mints ten slices (lines 1605-1611), so no cake has been cut and mintSlice, the signed entry, reverts at line 1636. The owner, an account without code that has sent transactions, can cut one with sliceCake (line 1599); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
