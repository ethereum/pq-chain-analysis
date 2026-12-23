---
id: levelingupheroesepic-bc74c101-rotate-signer-before-migrating
format: 2
title: 'LevelingUpHeroesEpic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist allowance is 0 at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc74c101eccd29dc72689544a88403622138ec89'
  name: LevelingUpHeroesEpic
  code: verified
  code_url: https://etherscan.io/address/0xbc74c101eccd29dc72689544a88403622138ec89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e8b40285375f88d489ddc9e29770f3a86c9921b'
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
  source: '0xbc74c101eccd29dc72689544a88403622138ec89'
  file: contracts/BaseDutchAuctionERC721A.sol
  line: 78
  has: return (_recover(hash, signature) == owner());
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc74c101eccd29dc72689544a88403622138ec89'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc74c101eccd29dc72689544a88403622138ec89'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xbc74c101eccd29dc72689544a88403622138ec89'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbc74c101eccd29dc72689544a88403622138ec89'
  fn: owner()(address)
  is: '0x1e8b40285375f88d489ddc9e29770f3a86c9921b'
  says: Its owner is 0x1e8b40285375f88d489ddc9e29770f3a86c9921b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1e8b40285375f88d489ddc9e29770f3a86c9921b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbc74c101eccd29dc72689544a88403622138ec89'
  file: 'BaseDutchAuctionERC721A.sol'
  line: 111
  has: 'require(_whitelistClaimed[msg.sender] + numberOfTokens <= whitelistMaxMint, ''You cannot mint this many.'');'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbc74c101eccd29dc72689544a88403622138ec89'
  fn: 'whitelistMaxMint()(uint256)'
  is: 0
  says: 'whitelistMaxMint at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbc74c101eccd29dc72689544a88403622138ec89'
  file: 'BaseDutchAuctionERC721A.sol'
  lines: [93, 94]
  has: 'function setWhitelistMaxMint(uint256 _whitelistMaxMint) external onlyOwner { whitelistMaxMint = _whitelistMaxMint;'
  says: 'the owner can raise it with setWhitelistMaxMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbc74c101eccd29dc72689544a88403622138ec89'
  fn: 'owner()(address)'
  is: '0x1e8b40285375f88d489ddc9e29770f3a86c9921b'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xbc74c101eccd29dc72689544a88403622138ec89'
  file: 'BaseDutchAuctionERC721A.sol'
  line: 172
  has: 'require(_whitelistClaimed[msg.sender] + numberOfTokens <= whitelistMaxMint, ''You cannot mint this many.'');'
  says: 'mintWhitelistDiscounted, another signed entry, reverts unless this holds'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (BaseDutchAuctionERC721A.sol:78) compares an ECDSA recovery with owner() 0x1e8b\u2026921b, a codeless live key; no 1271 selector exists, and transferOwnership can replace it."
  claims: "c6a3489d9183ed7cb18601a8f9bf52f9c651d2fce3f77b865b48f338bb8c9ba7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (BaseDutchAuctionERC721A.sol:111); the owner can reopen it with setWhitelistMaxMint (line 93)."
  claims: "fe741a63034528bfe52d2b657676cc149029bf5b3d6f658b739933f4a1be4be3"
related: []
---

## What happens

LevelingUpHeroesEpic's mintWhitelist and mintWhitelistDiscounted check the owner's ECDSA signature, and both are shut at the block: the whitelist allowance is 0. The owner can raise it; then a signer that takes real code breaks them. Ownership can move first.

## Evidence

- [_verify](https://etherscan.io/address/0xbc74c101eccd29dc72689544a88403622138ec89#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setWhitelistMaxMint](https://etherscan.io/address/0xbc74c101eccd29dc72689544a88403622138ec89#code) change the signer and reopen mintWhitelist, which is shut at the block.
- The signer at the block is [0x1e8b…921b](https://etherscan.io/address/0x1e8b40285375f88d489ddc9e29770f3a86c9921b), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/BaseDutchAuctionERC721A.sol, line 77) recovers a signer on line 78 and tests it on line 78 against its owner (owner() returns 0x1e8b40285375f88d489ddc9e29770f3a86c9921b). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMaxMint() is 0, so mintWhitelist and mintWhitelistDiscounted allow only zero tokens (lines 111 and 172), which ERC721A refuses (ERC721A.sol:405). The owner, an account without code that has sent transactions, can raise it with setWhitelistMaxMint (line 93); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
