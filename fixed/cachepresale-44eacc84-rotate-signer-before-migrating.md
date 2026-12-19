---
id: cachepresale-44eacc84-rotate-signer-before-migrating
format: 2
title: 'CachePresale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale's 50M hard cap is reached. If the owner raises it, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  name: CachePresale
  code: verified
  code_url: https://etherscan.io/address/0x44eacc840caec1be808b6a98ae2de9fcd1251892#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 111
  has: address _signer = ECDSA.recover(digest, _signedMessage);
  says: buyCache recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 112
  has: require(_signer == adminSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 221
  has: function updateAdminSigner
  says: updateAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  fn: adminSigner()(address)
  is: '0x5419ad1442f2affafa665d197e07d983f651c5b9'
  says: The signer it keeps in storage is 0x5419ad1442f2affafa665d197e07d983f651c5b9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5419ad1442f2affafa665d197e07d983f651c5b9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 90
  has: tokensSold + _amountReceived <= tokenSaleHardCap,
  says: buyCache stops at the sale's hard cap before it checks the signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition-eth
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 155
  has: tokensSold + _amountReceived <= tokenSaleHardCap,
  says: buyCacheWithEth stops at the same cap before it checks the signature
  for:
  - what
  - evidence-1
  - notes
- id: recover-eth
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 178
  has: address _signer = ECDSA.recover(digest, _signedMessage);
  says: buyCacheWithEth also recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - notes
- id: sold
  call: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  fn: tokensSold()(uint256)
  is: 50000000000000000000000000
  says: 50 million CACHE are sold at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: hard-cap
  call: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  fn: tokenSaleHardCap()(uint256)
  is: 50000000000000000000000000
  says: The hard cap is 50 million CACHE, so it is reached
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-paused
  call: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  fn: paused()(bool)
  is: false
  says: The sale is not paused, so the cap is what stops purchases
  for:
  - notes
- id: cap-setter
  source: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  file: contracts/CachePresale.sol
  line: 231
  has: function updateHardCap(uint256 _newHardCap) external onlyOwner {
  says: The owner can raise the hard cap
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x44eacc840caec1be808b6a98ae2de9fcd1251892'
  fn: owner()(address)
  is: '0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09'
  says: The owner at the block
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09'
  is: empty
  says: The owner's account has no code
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09'
  min: 1
  says: The owner's account has sent transactions, so it can act
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The node confirmed every check: buyCache recovers with ECDSA (line 111) and compares against the stored adminSigner (line 112), there is no 1271 selector, and owner-only updateAdminSigner (line 221) replaces the signer, which has no code."
  claims: "d9912af030bb5b06a3d719f13b250fde7d03c9662ea3360b9a153c7f4acb7e70"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tokensSold = hard cap 50M, checked before the signature (lines 90,155); live owner can updateHardCap (line 231); updateAdminSigner (line 221) replaces the EOA signer"
  claims: "b29edcab0d7a3c53c695dbc4a66301de43305a9e88644a09f5f6d8b45b6574d1"
related: []
---

## What happens

CachePresale checks an ECDSA signature of its stored signer on every purchase, but purchases are shut: the 50 million CACHE hard cap is sold out. The owner can raise the cap; then a signer with real code breaks them. EIP-7702 delegations still work. updateAdminSigner changes the signer.

## Evidence

- [buyCache and buyCacheWithEth](https://etherscan.io/address/0x44eacc840caec1be808b6a98ae2de9fcd1251892#code) stop at the hard cap, then recover the signature with ECDSA and accept only the signer kept in storage.
- [updateHardCap](https://etherscan.io/address/0x44eacc840caec1be808b6a98ae2de9fcd1251892#code) raises the cap; only the owner, [0x7f9e…cc09](https://etherscan.io/address/0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09), an account without code that has sent transactions, can call it.
- At the block [tokensSold](https://etherscan.io/address/0x44eacc840caec1be808b6a98ae2de9fcd1251892#code) equals tokenSaleHardCap: 50 million CACHE.

## Reviewer notes

### Mechanism

buyCache (contracts/CachePresale.sol, line 81) recovers a signer on line 111 and tests it on line 112 against the signer it keeps in storage (adminSigner() returns 0x5419ad1442f2affafa665d197e07d983f651c5b9). Neither isValidSignature selector is in the code, so that account is never asked. updateAdminSigner (contracts/CachePresale.sol, line 221) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyCache and buyCacheWithEth require tokensSold + _amountReceived <= tokenSaleHardCap (CachePresale.sol:90, 155) before recovering (lines 111, 178), and tokensSold() equals tokenSaleHardCap() (5e25) at the block, so any purchase of a positive amount reverts; the contract is not paused. The owner 0x7f9e0e4c4661b7354aa9d7bff99266c9ffd1cc09, an account without code that has sent transactions, can raise the cap with updateHardCap (line 231). The path is not closed for good. Calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale's hard cap reached (50 million CACHE sold) and how its owner can raise it; migration notice and rating stand.
