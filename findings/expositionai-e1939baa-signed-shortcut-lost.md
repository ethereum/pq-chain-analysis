---
id: expositionai-e1939baa-signed-shortcut-lost
format: 2
title: EXPO owner loses its signed trading switch once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed shortcut stops, and only if it moves to real code; its direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  name: ExpositionAI
  code: verified
  code_url: https://etherscan.io/address/0xe1939baa652aa2510a753dddd6fb612c8a3cd23d#code
  copies: 2
  family: 50abc0021aaad6ac499e278da7109868
  upgradeable: 'no'
  admin: '0x6e888c56dff550ae5d869453d637f926edf3f37b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use activateTrading or updateSwapEnabled by direct call instead of the signed switch once the owner account
  takes real code.
evidence_level: source
checks:
- id: permitfn
  source: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  file: ExpositionAI.sol
  lines:
  - 521
  - 545
  has: function activateTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed switch has no caller restriction and sets the trading and swap flags
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  file: ExpositionAI.sol
  lines:
  - 540
  - 541
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  file: ExpositionAI.sol
  lines:
  - 516
  - 519
  has: function activateTrading() external onlyOwner {
  says: the owner sets the same two flags by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapset
  source: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  file: ExpositionAI.sol
  lines:
  - 563
  - 566
  has: bSwapEnabled = enabled;
  says: the owner sets the swap flag by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  fn: owner()(address)
  is: '0x6e888c56dff550ae5d869453d637f926edf3f37b'
  says: the owner at the block
  for:
  - action
- id: ownereoa
  code: '0x6e888c56dff550ae5d869453d637f926edf3f37b'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: trading
  call: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  fn: bTradingActive()(bool)
  is: true
  says: trading is already on at the block
  for:
  - what
- id: swap
  call: '0xe1939baa652aa2510a753dddd6fb612c8a3cd23d'
  fn: bSwapEnabled()(bool)
  is: true
  says: fee swaps are already on at the block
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
- who: r-e1939baa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ExpositionAI token whose activateTradingWithPermit checks an ECDSA signature against owner(); the
    owner, an account without code, can do the same directly with activateTrading and updateSwapEnabled, and both
    switches are already on at the block. Moved from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19):
    the owner loses only a signed shortcut if its account takes real code. INFORMATIONAL. The refuter agreed; no
    corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit (ExpositionAI.sol:521-545) requires ecrecover == owner(); activateTrading (516-519) and updateSwapEnabled (563-566) are onlyOwner direct twins; flags true at block"
  claims: "b8c38edc9692fc7f0b8bdfc202506149dd0ab7f186e56d66eb66dc0f3da92e82"
related: []
---

## What happens

Anyone can turn on EXPO trading and fee swaps with an ECDSA signature that must recover to the stored owner. If the owner's account takes real code, that signature stops counting; an EIP-7702 delegation still works. The owner keeps direct calls for both, and trading is already on at the block.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0xe1939baa652aa2510a753dddd6fb612c8a3cd23d#code) recovers the signer with ecrecover and requires it to equal owner().
- [activateTrading and updateSwapEnabled](https://etherscan.io/address/0xe1939baa652aa2510a753dddd6fb612c8a3cd23d#code) do the same by a direct call from the owner.

## Reviewer notes

### Mechanism

activateTradingWithPermit (lines 521-545) builds a fixed EIP-712 digest (nonce 0), recovers it with ecrecover and requires the result to equal owner(); it then sets bTradingActive and bSwapEnabled to true. activateTrading (lines 516-519, onlyOwner) sets the same two flags by a direct call, and updateSwapEnabled (lines 563-566, onlyOwner) sets bSwapEnabled. At the block owner() is 0x6e888c56dff550ae5d869453d637f926edf3f37b, an account with no code and nonce 19; bTradingActive and bSwapEnabled are both true. Under EIP-8151 an owner whose account takes real code can no longer use the signed path, but keeps both direct calls. The owner can also hand over the role with transferOwnership (lines 49-52).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored signer that a function can replace (the old root issue): the recovered address is compared with owner(), and the same act is open to the owner by direct call, so the loss is a signed shortcut, not a key that must be rotated.
- Ruled out: an ERC-1271 path: activateTradingWithPermit has none (lines 540-541).
- Ruled out: funds at stake: the address holds 0 ETH and no priced tokens at the block, and the signed path moves no funds; it only sets two flags.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
