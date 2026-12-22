---
id: topg-3a692315-signed-shortcut-lost
format: 2
title: Top G owner's signed trading switch stops if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: the owner keeps the same switch by direct call, and trading is already
  on.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  name: TOPG
  code: verified
  code_url: https://etherscan.io/address/0x3a6923156bf63fb19a1daedf838d5de61a33ec90#code
  copies: 2
  family: a8306b067034a1fcfca499d4305ff702
  upgradeable: 'no'
  admin: '0xdefb663da76b0e9d85216cf69b029c25b714cd58'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use enableTrading or updateSwapEnabled by direct call, not a signature, once the owner's account has real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  file: TOPG.sol
  lines:
  - 764
  - 765
  has: require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must equal the owner
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  file: TOPG.sol
  lines:
  - 739
  - 768
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: enableTradingWithPermit is callable by anyone and sets tradingActive and swapEnabled after the owner check
  for:
  - evidence-1
  - what
- id: direct
  source: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  file: TOPG.sol
  lines:
  - 702
  - 705
  has: function enableTrading() external onlyOwner {
  says: enableTrading sets tradingActive and swapEnabled for the owner by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap-setter
  source: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  file: TOPG.sol
  lines:
  - 824
  - 825
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can set swapEnabled by direct call
  for:
  - action
- id: direct-call
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  data: '0x8a8c523c'
  from: '0xdefb663da76b0e9d85216cf69b029c25b714cd58'
  reverts: false
  says: a direct call of enableTrading from the owner passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  data: '0x8a8c523c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: enableTrading refuses anyone but the owner
  for:
  - evidence-2
- id: sig-ok
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001cbf61a150376241d35403578bfe9d1e4e7cefa882fa0027890a9906c2675b488a4886c5900510f7763a4e4a523b8c3601e823c172d64e6b4ced952f64844a51ff'
  from: '0x0000000000000000000000000000000000000001'
  reverts: false
  override:
    '0x3a6923156bf63fb19a1daedf838d5de61a33ec90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the owner slot set to a test key, that key's signature over the digest, sent by another account, passes
  for:
  - evidence-1
  - what
- id: sig-bad
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001cbf61a150376241d35403578bfe9d1e4e7cefa882fa0027890a9906c2675b488a4886c5900510f7763a4e4a523b8c3601e823c172d64e6b4ced952f64844a51ff'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: the same signature at the real state is refused because it is not the owner's
  for:
  - evidence-1
- id: trading
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  fn: tradingActive()(bool)
  args: []
  is: true
  says: trading is on at the block
  for:
  - justification
  - what
- id: swap
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  fn: swapEnabled()(bool)
  args: []
  is: true
  says: fee swaps are on at the block
  for:
  - what
- id: owner
  call: '0x3a6923156bf63fb19a1daedf838d5de61a33ec90'
  fn: owner()(address)
  args: []
  is: '0xdefb663da76b0e9d85216cf69b029c25b714cd58'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0xdefb663da76b0e9d85216cf69b029c25b714cd58'
  is: empty
  says: the owner's account has no code at the block, so its signature counts today
  for:
  - what
- id: owner-nonce
  nonce: '0xdefb663da76b0e9d85216cf69b029c25b714cd58'
  min: 27
  says: the owner key has sent transactions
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
- who: r-3a692315, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TOPG token, used alone: enableTradingWithPermit accepts the owner''s ECDSA signature (no ERC-1271
    path) to set the trading and fee-swap flags, which the owner can also set by direct call (enableTrading, updateSwapEnabled).
    Moved from rotate-signer to signed-shortcut-lost (PQ-19, INFORMATIONAL, re-rated from LOW): if the owner''s
    account takes real code it loses only the signed shortcut. Trading is already on; the signed path can still
    switch fee swaps back on after the owner turns them off. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: permit recovers owner's ECDSA signature to set flags that enableTrading/updateSwapEnabled set directly; trading on. PQ-19 INFORMATIONAL fits."
  claims: "c64072a10f1f3065648db92dd8d6aad1289b0433482248506561bea99271bd7d"
related: []
---

## What happens

The Top G token lets its owner turn trading on by a direct call or by an owner signature that anyone can submit. Trading and fee swaps are already on. If the owner's account takes real code, its signature stops counting; the direct call keeps working, and so does an EIP-7702 delegation.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x3a6923156bf63fb19a1daedf838d5de61a33ec90#code) recovers an EIP-712 signature, requires the owner, then turns trading and fee swaps on.
- [enableTrading](https://etherscan.io/address/0x3a6923156bf63fb19a1daedf838d5de61a33ec90#code) sets the same two flags on a direct call from the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit (TOPG.sol, lines 739-769) builds an EIP-712 digest over the fixed message 'Enable Trading' with nonce 0, recovers it with the ecrecover precompile (line 764), requires the result to equal owner() (line 765), and sets tradingActive and swapEnabled to true (lines 767-768). Anyone can submit the owner's signature. enableTrading (lines 702-705) sets the same flags for a direct call from the owner (onlyOwner, line 35); updateSwapEnabled (lines 824-825) sets swapEnabled either way. At the block the owner (slot 5) is 0xdefb663d…, an account with no code and nonce 27; tradingActive and swapEnabled are both true, so the signed path today only switches fee swaps back on after the owner turns them off. Under EIP-8151 an owner whose account takes real code no longer recovers, so the signature reverts 'Invalid signature', while its direct calls still pass onlyOwner. A probe with the owner slot overridden to a test key shows a signature of that key over the digest passes; the same call at the real state reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the check is a plain ecrecover compared with owner() (lines 764-765).
- Ruled out: a proxy or an implementation used by proxies: the address has no proxy slots and no other address runs its code (runs list: no proxies, one direct copy); it is used alone.
- Ruled out: a fixed gas amount for the recovery: Solidity's ecrecover forwards the available gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party relies on later: the signature acts in the same call, so it is not a re-checked signature.
- Ruled out: a stored signer key (the old root issue): the key is the owner, who keeps the same act by direct call, so the signed shortcut is what is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
