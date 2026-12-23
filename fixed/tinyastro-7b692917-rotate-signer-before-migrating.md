---
id: tinyastro-7b692917-rotate-signer-before-migrating
format: 2
title: 'TinyAstro: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is off. If the owner opens a signed tier, a signer with real code breaks signed tier mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  name: TinyAstro
  code: verified
  code_url: https://etherscan.io/address/0x7b692917124f64e1658d67c72ab5df5219078e37#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3dbaa3506b9f51535bbcd30a8b9ed4c075c8b6ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 157
impact: liveness
action: Replace the signer with setPubSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 250
  has: address signer = ecrecover(digest, _v, _r, _s);
  says: _isCouponValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 254
  has: return signer == pubSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 216
  has: function setPubSigner
  says: setPubSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  fn: pubSigner()(address)
  is: '0xe3d258d0c901c9b9ac2dcc4b34bd6c91304078fd'
  says: The signer it keeps in storage is 0xe3d258d0c901c9b9ac2dcc4b34bd6c91304078fd at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe3d258d0c901c9b9ac2dcc4b34bd6c91304078fd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  lines:
  - 63
  - 64
  has: 'if (mintConfig.tierNumber == INACTIVE_TIER) { revert MintingNotStarted();'
  says: mintTier, the signed entry, runs the mintGeneralCompliance modifier, which reverts while the tier is inactive
  for:
  - what
  - justification
  - notes
- id: guard-entry
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 116
  has: ') external payable mintGeneralCompliance(_mintAmount, _tierNumber) nonReentrant {'
  says: mintTier, which checks the coupon, carries the mintGeneralCompliance modifier
  for:
  - what
  - notes
- id: guard-state
  call: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  fn: mintConfig()(uint8,uint8,uint16)
  is:
  - 0
  - 0
  - 0
  says: At the block the tier number is 0, INACTIVE_TIER, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 209
  has: function setActiveTier(uint8 _tierNumber, uint8 _maxAmount, uint16 _maxMintTx) external onlyOwner {
  says: The owner can open a tier with setActiveTier
  for:
  - what
  - evidence-2
  - notes
- id: supply-left
  storage: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  slot: 0
  is: 3000
  says: _currentIndex is 3,000, so 3,000 of the 5,888 tokens are minted and the supply cap still leaves room
  for:
  - notes
- id: supply-cap
  source: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  file: contracts/TinyAstro.sol
  line: 39
  has: uint256 public constant maxSupply = 5888;
  says: The supply cap is 5,888 tokens
  for:
  - notes
- id: owner
  call: '0x7b692917124f64e1658d67c72ab5df5219078e37'
  fn: owner()(address)
  is: '0x3dbaa3506b9f51535bbcd30a8b9ed4c075c8b6ef'
  says: The owner, who can reopen it, is 0x3dbaa3506b9f51535bbcd30a8b9ed4c075c8b6ef
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x3dbaa3506b9f51535bbcd30a8b9ed4c075c8b6ef'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x3dbaa3506b9f51535bbcd30a8b9ed4c075c8b6ef'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTier (TinyAstro.sol:116) runs mintGeneralCompliance, reverting at tier 0 (63-64); mintConfig is [0,0,0]; onlyOwner setActiveTier (209) and setPubSigner (216); owner a live EOA, 3,000/5,888 minted"
  claims: "aa8d06555e13e7fe8fae3e4a8066dc11c1d6d715687191a2a63ee3838db74dd9"
related: []
---

## What happens

TinyAstro checks the signer's ECDSA signature for signed tier mints, but minting is off. The owner can open a signed tier; then a signer that takes real code breaks signed tier mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isCouponValid](https://etherscan.io/address/0x7b692917124f64e1658d67c72ab5df5219078e37#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPubSigner and setActiveTier](https://etherscan.io/address/0x7b692917124f64e1658d67c72ab5df5219078e37#code) change the signer and open a tier; minting is off, and only the owner can call them.
- The signer at the block is [0xe3d2…78fd](https://etherscan.io/address/0xe3d258d0c901c9b9ac2dcc4b34bd6c91304078fd), an account without code.

## Reviewer notes

### Mechanism

_isCouponValid (contracts/TinyAstro.sol, line 244) recovers a signer on line 250 and tests it on line 254 against the signer it keeps in storage (pubSigner() returns 0xe3d258d0c901c9b9ac2dcc4b34bd6c91304078fd). Neither isValidSignature selector is in the code, so that account is never asked. setPubSigner (contracts/TinyAstro.sol, line 216) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintConfig's tier number is 0, INACTIVE_TIER, so mintTier, the signed entry, reverts in its mintGeneralCompliance modifier at line 63 (3,000 of the 5,888 tokens are minted, so the cap leaves room). The owner, an account without code that has sent transactions, can open a tier with setActiveTier (line 209); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
