---
id: fundrequestcontract-a8aa4ce1-rotate-signer-before-migrating
format: 2
title: 'FundRequestContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No fund repository is set at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  name: FundRequestContract
  code: verified
  code_url: https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bb0451dffddc80236e9208efb790957740ad32d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setClaimSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1253
  has: address signerAddress = ecrecover(h, v, r, s);
  says: validClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1254
  has: return claimSignerAddress == signerAddress;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1287
  has: function setClaimSignerAddress
  says: setClaimSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  fn: claimSignerAddress()(address)
  is: '0x938e84016b062a11380323c079fc8b44ef21c1b7'
  says: The signer it keeps in storage is 0x938e84016b062a11380323c079fc8b44ef21c1b7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x938e84016b062a11380323c079fc8b44ef21c1b7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: 'FundRequestContract.sol'
  line: 1235
  has: 'uint256 tokenCount = fundRepository.getFundedTokenCount(platform, platformId);'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  fn: 'fundRepository()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'fundRepository at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: 'FundRequestContract.sol'
  lines: [1279, 1280]
  has: 'function setFundRepository(address _repositoryAddress) public onlyOwner { fundRepository = FundRepository(_repositoryAddress);'
  says: 'the owner can set a repository with setFundRepository'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  fn: 'owner()(address)'
  is: '0x1bb0451dffddc80236e9208efb790957740ad32d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validClaim checks ecrecover against stored claimSignerAddress (lines 1253-1254), with no 1271 path; the owner (live account without code) can rotate it via setClaimSignerAddress; the signer has no code"
  claims: "14a21456834a55c5dc7514e4ef3aabb4c72f0ef96bab40ed00ce74bf0516094f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (fundRepository() read; FundRequestContract.sol:1235); the owner can reopen it with setFundRepository (line 1279); recovery against the signer, no 1271 selector."
  claims: "9c76337c957243a35f8ba03008e154d0ec5a807007e539e0454b072374a9d40b"
related: []
---

## What happens

FundRequestContract's claim checks the stored signer's ECDSA signature, and at the block claim is shut: no fund repository is set. The owner can set a repository; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validClaim](https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setClaimSignerAddress and setFundRepository](https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0x938e…c1b7](https://etherscan.io/address/0x938e84016b062a11380323c079fc8b44ef21c1b7), an account without code.

## Reviewer notes

### Mechanism

validClaim (FundRequestContract.sol, line 1251) recovers a signer on line 1253 and tests it on line 1254 against the signer it keeps in storage (claimSignerAddress() returns 0x938e84016b062a11380323c079fc8b44ef21c1b7). Neither isValidSignature selector is in the code, so that account is never asked. setClaimSignerAddress (FundRequestContract.sol, line 1287) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: fundRepository() is the zero address, so claim's call to getFundedTokenCount (line 1235) reaches an account without code and reverts (Solidity 0.4.24). The owner, an account without code that has sent transactions, can set a repository with setFundRepository (line 1279); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
