---
id: weseeghosts-496f441b-rotate-signer-before-migrating
format: 2
title: 'WeSeeGhosts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both sales are closed. If the owner reopens one, a signer with real code breaks coupon mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  name: WeSeeGhosts
  code: verified
  code_url: https://etherscan.io/address/0x496f441bc37f896b033af00fc7061dd4ad097471#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71aab3e43c47c52e46e61614f1ebe74dd0d99c04'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWSGSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: WeSeeGhosts.sol
  line: 2074
  has: address decodedSigner = ecrecover(prefixedMsg, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: WeSeeGhosts.sol
  line: 2076
  has: if(decodedSigner != address(0) && decodedSigner == wsgSigner){
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: WeSeeGhosts.sol
  line: 1885
  has: function setWSGSigner
  says: setWSGSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: 'WeSeeGhosts.sol'
  line: 1942
  has: 'require(presaleIsActive || saleIsActive, "WeSeeGhosts: Can only mint during an active sale");'
  says: 'A coupon mint runs only during the presale or sale'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sales-off
  storage: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  slot: 16
  is: '0x00000000000000004d8cdff007c1217feab2eabc44d199f3a995898f0000002d'
  says: 'Both sale flags (bytes 2 and 3) are zero at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: next-id
  call: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  fn: 'nextTokenId()(uint16)'
  is: 177
  says: 'Supply is under the cap'
  for:
  - notes
- id: presale-setter
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: 'WeSeeGhosts.sol'
  lines:
  - 1879
  - 1882
  has: 'function flipPresaleState() public onlyOwner {'
  says: 'The owner can reopen the presale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: sale-setter
  source: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  file: 'WeSeeGhosts.sol'
  line: 1873
  has: 'function flipSaleState() public onlyOwner {'
  says: 'The owner can reopen the sale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x496f441bc37f896b033af00fc7061dd4ad097471'
  fn: 'owner()(address)'
  is: '0x71aab3e43c47c52e46e61614f1ebe74dd0d99c04'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x71aab3e43c47c52e46e61614f1ebe74dd0d99c04'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x71aab3e43c47c52e46e61614f1ebe74dd0d99c04'
  min: 1
  says: 'The owner''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ecrecover at WeSeeGhosts.sol:2074 must equal stored wsgSigner (2076), no 1271 selector; owner-only setWSGSigner (1885) replaces it and owner is a live EOA, so sale can reopen"
  claims: "887a07b42ed72045e361907a06e06143746c82ccb47611b953ecb549c9d0d052"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidCoupon (WeSeeGhosts.sol:2074-2076) checks wsgSigner; both sale flags off (slot 16); owner EOA can flip sales and setWSGSigner (:1885); no 1271"
  claims: "a04f96b6f6c3f1db3cfb001f6f6ed414140d708a741ea44b8826b37670e65b23"
related: []
---

## What happens

WeSeeGhosts' coupon mint, its only signed function, is closed: neither presale nor sale is active. The owner can reopen one; then coupons need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintCoupon](https://etherscan.io/address/0x496f441bc37f896b033af00fc7061dd4ad097471#code) runs only during the presale or sale and checks ECDSA coupons against the stored signer.
- [flipPresaleState, flipSaleState, setWSGSigner](https://etherscan.io/address/0x496f441bc37f896b033af00fc7061dd4ad097471#code) reopen a sale and replace the signer; only the owner can call them.
- Both sales are off; the owner is [0x71aa…9c04](https://etherscan.io/address/0x71aab3e43c47c52e46e61614f1ebe74dd0d99c04), an account without code.

## Reviewer notes

### Mechanism

_isValidCoupon (WeSeeGhosts.sol, line 2056) recovers a signer on line 2074 and tests it on line 2076 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWSGSigner (WeSeeGhosts.sol, line 1885) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 16 holds saleIsActive and presaleIsActive (bytes 2 and 3), both zero, and mintCoupon (line 1942) needs one of them; nextTokenId() is 177, under the cap of 444. The owner, an account without code that has sent transactions, can reopen a sale with flipPresaleState (line 1879) or flipSaleState; the path is not closed for good. The unsigned mint charges the full price, not the coupon terms.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both sales closed and the owner's flipPresaleState and flipSaleState that reopen them; migration notice and rating stand.
