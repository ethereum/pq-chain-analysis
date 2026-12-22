---
id: jenoor-f85d606b-signed-shortcut-lost
format: 2
title: Jenoor token owner loses the signed trading switch if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops if the owner moves to real code; the owner's direct call does the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  name: Jenoor
  code: verified
  code_url: https://etherscan.io/address/0xf85d606b8bde991af09503a2b4f46e06336a1ca4#code
  copies: 2
  family: 7ac967978e0ed77c2f2231eba7fe9c7a
  upgradeable: 'no'
  admin: '0xe8681e0dbe0807624168e7933e64587fc90fe370'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use activateTrading or updateSwapEnabled by direct call once the owner account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  file: Jenoor.sol
  line: 631
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  file: Jenoor.sol
  line: 632
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitset
  source: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  file: Jenoor.sol
  lines:
  - 634
  - 635
  has: bSwapEnabled = true;
  says: the signed path turns trading and swaps on
  for:
  - what
- id: direct
  source: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  file: Jenoor.sol
  lines:
  - 603
  - 606
  has: function activateTrading() external onlyOwner {
  says: the owner turns trading and swaps on by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  source: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  file: Jenoor.sol
  lines:
  - 657
  - 659
  has: bSwapEnabled = enabled;
  says: the owner sets swaps on or off by direct call
  for:
  - action
  - what
- id: active
  call: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  fn: bTradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swapon
  call: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  fn: bSwapEnabled()(bool)
  is: true
  says: swaps are on at the block
  for:
  - what
- id: owner
  call: '0xf85d606b8bde991af09503a2b4f46e06336a1ca4'
  fn: owner()(address)
  is: '0xe8681e0dbe0807624168e7933e64587fc90fe370'
  says: the owner at the block
  for:
  - action
- id: ownereoa
  code: '0xe8681e0dbe0807624168e7933e64587fc90fe370'
  is: empty
  says: the owner's account has no code at the block, so its signature counts today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f85d606b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Jenoor: the owner-signed activateTradingWithPermit sets the same flags as the owner-only activateTrading,
    so the owner keeps the act by direct call. Moved to signed-shortcut-lost (PQ-19, INFORMATIONAL). Trading and
    swaps are on at the block; the owner (live, no code) could reopen the signed path by turning swaps off. The
    refuter agreed on every part, including the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit recovers via ecrecover and requires owner() (Jenoor.sol:631-635); activateTrading (603-606) sets the same flags by direct call; both flags true at the block"
  claims: "be6e655b8c078f5e36b77d3e99d9fa8e97596b3ad23e7de6a05f755e6b4df9b8"
related: []
---

## What happens

The JENOOR token turns trading and fee swaps on when anyone submits a signature that recovers to the owner. If the owner's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. Trading and swaps are already on, and the owner can set them by direct call.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0xf85d606b8bde991af09503a2b4f46e06336a1ca4#code) recovers an ECDSA signature and requires it to equal owner(); activateTrading does the same for the owner directly.

## Reviewer notes

### Mechanism

activateTradingWithPermit (lines 608-637) builds a fixed EIP-712 digest (nonce always 0), recovers it with ecrecover (line 631), requires the result to equal owner() (line 632), then sets bTradingActive and bSwapEnabled to true (lines 634-635). activateTrading (lines 603-606) sets the same two flags for the owner by direct call, and updateSwapEnabled (line 657) sets bSwapEnabled either way. No function sets bTradingActive back to false. At the block both flags are true and owner() is 0xe8681e0dbe0807624168e7933e64587fc90fe370, an account with no code; transferOwnership (line 38) lets it hand the role on.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the function has none (lines 608-637).
- Ruled out: PQ-17 (the old root issue): the owner keeps the same act by direct call (activateTrading, updateSwapEnabled), so only a signed shortcut is lost.
- Ruled out: a path closed for good: bTradingActive is already true, but the owner can turn bSwapEnabled off with updateSwapEnabled, after which the signed path turns it on again.
- Ruled out: a failure with nobody migrating: ecrecover is called as a Solidity builtin, which forwards all gas; no fixed gas amount.
- Ruled out: copies: the old row named one more address with this code; the dossier lists none and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
