---
id: elepigcrowdsale-4145492a-rotate-signer-before-migrating
format: 2
title: 'ElepigCrowdsale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Purchases revert: another sale owns the token. If the owner hands it over, a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  name: ElepigCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x4145492ad5039b802bd7e58098c8d71706a2cd14#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  line: 376
  has: return signer == ecrecover(
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  line: 341
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  fn: signer()(address)
  is: '0x066f71beba634ffcae0580b059480c173e506d71'
  says: The signer it keeps in storage is 0x066f71beba634ffcae0580b059480c173e506d71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x066f71beba634ffcae0580b059480c173e506d71'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-call
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  line: 566
  has: tokenReward.mint(msg.sender, tokens);
  says: donate, the only caller of the signature check, mints EPG tokens to the buyer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token
  call: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  fn: tokenReward()(address)
  is: '0xafbe321aa28ab653dd6d507acc38e71ee7b0c7c0'
  says: The token this sale mints is EPG
  for:
  - evidence-1
  - notes
- id: token-mint-owner
  source: '0xafbe321aa28ab653dd6d507acc38e71ee7b0c7c0'
  file: ElepigToken.sol
  line: 286
  has: function mint(address _to, uint256 _amount) onlyOwner canMint public returns (bool) {
  says: Only the token's owner can mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-owner
  call: '0xafbe321aa28ab653dd6d507acc38e71ee7b0c7c0'
  fn: owner()(address)
  is: '0xe6be085afbe3119907725e901679f0b9a5ebc6da'
  says: The token's owner is another ElepigCrowdsale, not this one, so every purchase here reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: token-owner-setter
  source: '0xe6be085afbe3119907725e901679f0b9a5ebc6da'
  file: ElepigCrowdsale.sol
  lines:
  - 662
  - 663
  has: 'function transferTokenOwnership(address _newOwner) public onlyOwner { tokenReward.transferOwnership(_newOwner);'
  says: The other sale's owner can hand the token to this sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: token-owner-owner
  call: '0xe6be085afbe3119907725e901679f0b9a5ebc6da'
  fn: owner()(address)
  is: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
  says: The other sale's owner is this sale's owner
  for:
  - what
  - evidence-2
  - notes
- id: end-setter
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  lines:
  - 670
  - 671
  has: 'function forwardEndTime(uint256 _endTime) public { endTime = _endTime;'
  says: Anyone can move the end time, so the ended sale period does not keep the path closed
  for:
  - notes
- id: owner
  call: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  fn: owner()(address)
  is: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
  says: The owner can replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
  min: 1
  says: The owner's transaction count at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (line 376) checks ecrecover only against stored signer; owner-only transferSigner (341) rotates it; signer 0x066f\u20266d71 has no code; no 1271 selectors."
  claims: "6c9d28d8759534bde04b9e8c871530dfa301fe344c95278e7a7592a67067b918"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: donate mints EPG (line 566), owned by sale 0xe6be\u2026; the same EOA owns both and can transferTokenOwnership there and transferSigner here"
  claims: "44ba4a51d261ff7ddf276ed7dd6da78774394e911ef60c51457dfb52ac09883a"
related: []
---

## What happens

ElepigCrowdsale's donate, its only signed function, is dormant: it mints EPG, and the token's owner is another sale. Their common owner can hand the token to this one; then donations need the stored signer's ECDSA signature, and fail if that signer takes real code.

## Evidence

- [donate](https://etherscan.io/address/0x4145492ad5039b802bd7e58098c8d71706a2cd14#code) checks an ECDSA signature against the stored signer, then mints EPG, which only the token's owner can do.
- [transferTokenOwnership](https://etherscan.io/address/0xe6be085afbe3119907725e901679f0b9a5ebc6da#code) on the other sale hands the token over; its owner is this sale's owner.
- EPG's owner is [0xe6be…c6da](https://etherscan.io/address/0xe6be085afbe3119907725e901679f0b9a5ebc6da); the owner is [0x6932…439c](https://etherscan.io/address/0x69328c1987a30e565f33b67b93e8f5fb93f8439c), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (ElepigCrowdsale.sol, line 368) recovers a signer on line 376 and tests it on line 376 against the signer it keeps in storage (signer() returns 0x066f71beba634ffcae0580b059480c173e506d71). Neither isValidSignature selector is in the code, so that account is never asked. transferSigner (ElepigCrowdsale.sol, line 341) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: donate mints EPG (line 566), EPG's mint is owner-only (ElepigToken.sol line 286) and EPG's owner is another ElepigCrowdsale (0xe6be…c6da), so every purchase reverts. Its owner, 0x6932…439c, also this sale's owner, an account without code with nonce 8, can hand EPG to this sale with transferTokenOwnership (line 662); the path is not closed for good. endTime() (1,538,351,999) has passed, but forwardEndTime (line 670) lets anyone move it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the token's mint belongs to another sale (the end time anyone can move) and the owner's transferTokenOwnership that reopens it; migration notice and rating stand.
