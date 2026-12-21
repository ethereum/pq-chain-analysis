---
id: cryptoqueenz-b74b2a19-rotate-signer-before-migrating
format: 2
title: 'CryptoQueenz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  name: CryptoQueenz
  code: verified
  code_url: https://etherscan.io/address/0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb644e0426c948006ab281abfd54a47c9cf766ba0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  file: CryptoQueenz.sol
  line: 261
  has: address signer = digest.recover(signature);
  says: buyPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  file: CryptoQueenz.sol
  line: 262
  has: require(signer != address(0) && signer == whitelistSigner,"Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  file: CryptoQueenz.sol
  line: 581
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  fn: whitelistSigner()(address)
  is: '0xb644e0426c948006ab281abfd54a47c9cf766ba0'
  says: The signer it keeps in storage is 0xb644e0426c948006ab281abfd54a47c9cf766ba0 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xb644e0426c948006ab281abfd54a47c9cf766ba0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  file: 'CryptoQueenz.sol'
  line: 249
  has: 'require(block.timestamp >= _config.startTime && block.timestamp < _config.endTime, "Presale not active");'
  says: 'buyPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  fn: 'presaleConfig()(uint32,uint32,uint32,uint256)'
  is: [1646164800, 1646251199, 7800, 130000000000000000]
  says: 'presaleConfig at the block: buyPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  file: 'CryptoQueenz.sol'
  lines: [445, 459]
  has: 'function configurePresale(uint256 startTime, uint256 endTime, uint256 mintPrice, uint256 supplyLimit) external onlyOwner { uint32 _startTime = startTime.toUint32(); uint32 _endTime = endTime.toUint32(); uint32 _supplyLimit ='
  says: 'the owner can set a new window with configurePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7'
  fn: 'owner()(address)'
  is: '0xb644e0426c948006ab281abfd54a47c9cf766ba0'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPresale is shut at the block (presaleConfig() read; CryptoQueenz.sol:249); the owner can reopen it with configurePresale (line 445); recovery against the signer, no 1271 selector."
  claims: "78f07f7c9be293f3785708be87f5ac348371f8175fda168448066ee9782d24ab"
related: []
---

## What happens

CryptoQueenz's buyPresale checks the stored signer's ECDSA signature, and at the block buyPresale is shut: the presale window ended in March 2022. The owner can set a new window; then a signer that takes real code breaks buyPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyPresale](https://etherscan.io/address/0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner and configurePresale](https://etherscan.io/address/0xb74b2a191fed79c0b39bc2e7e6411387512e2bb7#code) change the signer and reopen buyPresale, which is shut at the block.
- The signer at the block is [0xb644…6ba0](https://etherscan.io/address/0xb644e0426c948006ab281abfd54a47c9cf766ba0), an account without code.

## Reviewer notes

### Mechanism

buyPresale (CryptoQueenz.sol, line 237) recovers a signer on line 261 and tests it on line 262 against the signer it keeps in storage (whitelistSigner() returns 0xb644e0426c948006ab281abfd54a47c9cf766ba0). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (CryptoQueenz.sol, line 581) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleConfig() ends at 1646251199 (March 2022), so buyPresale reverts at line 249. The owner, an account without code that has sent transactions, can set a new window with configurePresale (line 445); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
