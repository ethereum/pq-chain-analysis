---
id: bettensor-38adc7ce-signed-shortcut-lost
format: 2
title: Bettensor's owner loses its signed trading switch if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: the owner keeps direct calls that do the same; only the signed shortcut stops.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38adc7ced500391e10e55180090173977c0481d1'
  name: Bettensor
  code: verified
  code_url: https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled from the owner account, not the signed call, once that account has
  real code.
evidence_level: source
checks:
- id: permit
  source: '0x38adc7ced500391e10e55180090173977c0481d1'
  file: Bettensor.sol
  line: 677
  has: address sender = ecrecover(digest, v, r, s);
  says: the signed call recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x38adc7ced500391e10e55180090173977c0481d1'
  file: Bettensor.sol
  lines:
  - 678
  - 681
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner, and the call then sets tradingActive and swapEnabled
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x38adc7ced500391e10e55180090173977c0481d1'
  file: Bettensor.sol
  lines:
  - 645
  - 648
  has: function enableTrading() external onlyOwner {
  says: the owner sets the same two flags by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapset
  source: '0x38adc7ced500391e10e55180090173977c0481d1'
  file: Bettensor.sol
  lines:
  - 738
  - 740
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner sets swapEnabled directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x38adc7ced500391e10e55180090173977c0481d1'
  fn: owner()(address)
  args: []
  is: '0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: trading
  call: '0x38adc7ced500391e10e55180090173977c0481d1'
  fn: tradingActive()(bool)
  args: []
  is: true
  says: trading is on at the block
  for:
  - what
- id: swap
  call: '0x38adc7ced500391e10e55180090173977c0481d1'
  fn: swapEnabled()(bool)
  args: []
  is: true
  says: swaps are on at the block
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
- who: r-38adc7ce, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 INFORMATIONAL: Bettensor enableTradingWithPermit checks owner(); owner keeps direct
    enableTrading and updateSwapEnabled. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f1a9130d692e6dea9b4968c6f424fa677845f1134b7e0cf1b276d639157f144c"
related: []
---

## What happens

Bettensor's owner turns trading and swaps on by a direct call, or by an ECDSA signature anyone can submit. If the owner's account takes real code, the signed call fails; the direct calls still work, and an EIP-7702 delegation still signs. Trading and swaps are already on.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading and updateSwapEnabled](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) let the owner set the same flags by a direct call.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 650-683) builds an EIP-712 digest of a fixed message (content 'Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner(); it then sets tradingActive and swapEnabled to true. enableTrading (lines 645-648) sets the same two flags for the owner by a direct call, and updateSwapEnabled (lines 738-740) sets swapEnabled either way. tradingActive gates transfers of non-excluded accounts in _transfer (line 822). Under EIP-8151 an owner whose account has real code recovers nothing, so the signed call reverts with 'Invalid signature'; the owner-only direct calls are unaffected. At the block the owner is an account without code, tradingActive and swapEnabled are true, and only lines 646 and 680 write tradingActive.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key to rotate (the old root issue): the only address compared with the recovery is owner(), and the owner keeps direct onlyOwner calls for the same act, so this is a lost signed shortcut, not a key to rotate (lines 645-648, 678, 738-740).
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 650-683).
- Ruled out: a break with nobody migrating: the function forwards all gas to ecrecover and sets only flags that are already true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
