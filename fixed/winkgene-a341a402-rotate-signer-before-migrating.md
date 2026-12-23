---
id: winkgene-a341a402-rotate-signer-before-migrating
format: 2
title: 'WINKGENE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mintable allowance is used up. If the owner raises it, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa341a4024daa500e5a6705590ba8c37873213661'
  name: WINKGENE
  code: verified
  code_url: https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6891fee0afacee8d62ce94c38c36ad273181908e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMinter before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: WINKGENE.sol
  line: 2312
  has: require(recoverSigner(hash, signature) == MINTER, "Wrong signature");
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa341a4024daa500e5a6705590ba8c37873213661'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa341a4024daa500e5a6705590ba8c37873213661'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: WINKGENE.sol
  line: 2266
  has: function setMinter
  says: setMinter changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa341a4024daa500e5a6705590ba8c37873213661'
  fn: MINTER()(address)
  is: '0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844'
  says: The signer it keeps in storage is 0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: 'WINKGENE.sol'
  line: 2321
  has: 'require(supply + _mintAmount <= mintable, "current max NFT limit exceeded");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xa341a4024daa500e5a6705590ba8c37873213661'
  fn: 'mintable()(uint256)'
  is: 100
  says: 'At the block mintable() is 100, the number already minted, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: 'WINKGENE.sol'
  lines:
  - 2279
  - 2280
  has: 'function setAmountMintable(uint256 _mintable, uint256 _cost) external onlyOwner {'
  says: 'The owner can raise it with setAmountMintable'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xa341a4024daa500e5a6705590ba8c37873213661'
  fn: 'owner()(address)'
  is: '0x6891fee0afacee8d62ce94c38c36ad273181908e'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: total-supply
  call: '0xa341a4024daa500e5a6705590ba8c37873213661'
  fn: 'totalSupply()(uint256)'
  is: 100
  says: '100 tokens are minted'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint checks recoverSigner(...) == MINTER (WINKGENE.sol:2312) with no 1271 path; owner-only setMinter (2266) replaces it; MINTER 0xf8c9\u2026f844 has no code at the block"
  claims: "67706c6dd855f1e9e20bc01796de3011481afbb886e0851a228dd56f999ef497"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: presaleMint, the signed entry, reverts unless this guard holds; At the block mintable() is 100, the number already minted, so the guard fails; The owner can raise it with setAmountMintable; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "ce07e90df676b8afad34c39c7b4c0ccb4a2a934d5953479cdcec8ffc7aab7387"
related: []
---

## What happens

WINKGENE checks the signer's ECDSA signature for presale mints, but the mintable allowance is used up. The owner can raise it; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMinter and setAmountMintable](https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code) change the signer and raise the mintable allowance, which is used up; only the owner can call them.
- The signer at the block is [0xf8c9…f844](https://etherscan.io/address/0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844), an account without code.

## Reviewer notes

### Mechanism

presaleMint (WINKGENE.sol, line 2299) recovers a signer on line 2312 and tests it on line 2312 against the signer it keeps in storage (MINTER() returns 0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844). Neither isValidSignature selector is in the code, so that account is never asked. setMinter (WINKGENE.sol, line 2266) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintable() is 100, so presaleMint, the signed entry, reverts at line 2321. The owner, an account without code that has sent transactions, can raise it with setAmountMintable (line 2279); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
