---
id: basedutchauctionerc721a-92663953-rotate-signer-before-migrating
format: 2
title: 'BaseDutchAuctionERC721A: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed mints are closed. If the owner reopens one, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  name: BaseDutchAuctionERC721A
  code: verified
  code_url: https://etherscan.io/address/0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x542c918e38bfa75f1148a08d0cf27ce67a860dcb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Raise whitelistMaxMint and max, replace the signer with transferOwnership, before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  file: contracts/BaseDutchAuctionERC721A.sol
  line: 102
  has: return (_recover(hash, signature) == owner());
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  fn: owner()(address)
  is: '0x542c918e38bfa75f1148a08d0cf27ce67a860dcb'
  says: the owner and signer is 0x542c918e38bfa75f1148a08d0cf27ce67a860dcb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x542c918e38bfa75f1148a08d0cf27ce67a860dcb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wlm-zero
  call: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  fn: whitelistMaxMint()(uint256)
  is: '0'
  says: whitelistMaxMint is 0 at the block
  for:
  - evidence-1
  - evidence-3
  - justification
  - notes
  - what
- id: wlm-checks
  source: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  file: contracts/BaseDutchAuctionERC721A.sol
  lines: [142, 186]
  has: require(_whitelistClaimed[msg.sender] + numberOfTokens <= whitelistMaxMint, 'You cannot mint this many.');
  says: 'the per-address check sits in mintWhitelist, mintWhitelistPrice and mintWhitelistAmount'
  for:
  - evidence-1
  - notes
  - what
- id: discounted-check
  source: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  file: contracts/BaseDutchAuctionERC721A.sol
  line: 277
  has: require(_whitelistClaimed[msg.sender] + numberOfTokens <= whitelistMaxMint, 'You cannot mint this many.');
  says: the discounted mint runs the same check and then mints with no supply cap
  for:
  - evidence-1
  - notes
  - what
- id: wlm-setter
  source: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  file: contracts/BaseDutchAuctionERC721A.sol
  line: 121
  has: function setWhitelistMaxMint(uint256 _whitelistMaxMint) external onlyOwner {
  says: only the owner can raise whitelistMaxMint
  for:
  - action
  - evidence-2
  - notes
- id: max-setter
  source: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  file: contracts/BaseDutchAuctionERC721A.sol
  line: 113
  has: function setMax(uint256 _max) external onlyOwner {
  says: only the owner can raise the collection cap
  for:
  - action
  - evidence-2
  - notes
- id: supply
  call: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  fn: totalSupply()(uint256)
  is: '1234'
  says: all 1,234 tokens are minted at the block
  for:
  - evidence-3
  - notes
- id: max-check
  call: '0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff'
  fn: max()(uint256)
  is: '1234'
  says: the collection cap equals the supply, so the capped mints revert at Sold out
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x542c918e38bfa75f1148a08d0cf27ce67a860dcb'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the per-address gate with whitelistMaxMint 0 closes all four signed mints, the owner's setters reopen them, and the ECDSA-only recovery stands."
  claims: "50ac6b9ca17f879f1fd560845f05ac656afe57b0338b1c73c9d26bd274d7a0ea"
related: []
---

## What happens

whitelistMaxMint is 0, so all four signed mints revert even on the stored signer's own signature. The owner can raise it and reopen the mint that caps no supply; then mints need the stored signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- The four signed mints check the caller's claimed count against [whitelistMaxMint](https://etherscan.io/address/0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff#code), 0 at the block, so every call reverts even on a valid signature.
- [setWhitelistMaxMint and setMax](https://etherscan.io/address/0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff#code) raise the caps and [transferOwnership](https://etherscan.io/address/0x92663953ea67ff4c84f6a3e3d7f6eda48a646cff#code) replaces the signer; only the owner can call them.
- whitelistMaxMint is 0, the collection is sold out (1,234 of a 1,234 cap), and the owner is [0x542c…0dcb](https://etherscan.io/address/0x542c918e38bfa75f1148a08d0cf27ce67a860dcb), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/BaseDutchAuctionERC721A.sol, line 101) recovers a signer on line 102 and tests it against owner() (0x542c918e38bfa75f1148a08d0cf27ce67a860dcb). Neither isValidSignature selector is in the code, so that account is never asked. All four signed mints (mintWhitelist line 139, mintWhitelistPrice line 148, mintWhitelistAmount line 182, mintWhitelistDiscounted line 274) then check _whitelistClaimed[msg.sender] + numberOfTokens against whitelistMaxMint, which is 0, so each reverts at You cannot mint this many even on a valid signature. The discounted mint then _safeMints with no supply cap; the other three also revert at Sold out (totalSupply 1,234 = max 1,234). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMaxMint is 0, so the per-address check in all four signed mints reverts (lines 142, 151, 186, 277). The owner, an account without code that has sent transactions, can raise it with setWhitelistMaxMint (line 121) and reopen the capless discounted mint; the three capped ones, sold out at 1,234 of 1,234, also need setMax (line 117). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed mints and the owner's way to reopen them; migration notice and rating stand.
