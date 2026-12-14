---
id: catinbun-802789e9-signed-shortcut-lost
format: 2
title: Cat in bun owner loses its signed trading switch if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the same act stays open to it by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  name: Catinbun
  code: verified
  code_url: https://etherscan.io/address/0x802789e9305b181d4f2ae453a82f8d06b5832ea7#code
  copies: 16
  family: 02b46b2a3859ac537df0cb896c822ecb
  upgradeable: 'no'
  admin: '0x70a7b1e7df2368e5f71a9513b7d0b7aa6ab99999'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled directly, not the signed enableTradingWithPermit, once the owner
  account has real code.
evidence_level: source
checks:
- id: permit
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  line: 639
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: anyone can call the signed trading switch
  for:
  - what
- id: recover
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  line: 666
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer of the fixed message is recovered with ECDSA, with all gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  line: 667
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: flags
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  lines:
  - 669
  - 670
  has: swapEnabled = true;
  says: on a match the signed path turns trading and swaps on
  for:
  - evidence-1
  - what
- id: enable
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  lines:
  - 634
  - 637
  has: function enableTrading() external onlyOwner {
  says: the owner turns trading and swaps on by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  source: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  file: Catinbun.sol
  lines:
  - 731
  - 733
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can turn swaps off or on by a direct call
  for:
  - action
  - justification
  - what
- id: trading
  call: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is on at the block
  for:
  - what
- id: swap
  call: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  fn: swapEnabled()(bool)
  is: 'true'
  says: swaps are on at the block
  for:
  - what
- id: owner
  call: '0x802789e9305b181d4f2ae453a82f8d06b5832ea7'
  fn: owner()(address)
  is: '0x70A7B1E7dF2368E5F71A9513B7d0B7aa6AB99999'
  says: the owner is this address
  for:
  - what
- id: eoa
  code: '0x70a7b1e7df2368e5f71a9513b7d0b7aa6ab99999'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: live
  nonce: '0x70a7b1e7df2368e5f71a9513b7d0b7aa6ab99999'
  is: 11
  says: the owner key has sent 11 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-802789e9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19: the owner can switch trading and swaps on directly with enableTrading and updateSwapEnabled.
    Refuter agrees.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: enableTradingWithPermit is callable by anyone (639), recovers with ecrecover and requires owner() (666-667) and sets both flags (669-670); enableTrading and updateSwapEnabled set them directly for the owner (634-637, 731-733); both flags read true and the owner is a live account without code."
  claims: "c4bfa81bba546b62730607f349bdbc054654f983ee8f8b9674be8ab162380dee"
related: []
---

## What happens

Anyone can submit the owner's signature to enableTradingWithPermit, which turns trading and swaps on. If the owner's account takes real code, this stops; its direct calls enableTrading and updateSwapEnabled still work. Both flags are on at the block: the signed path is dormant, not closed.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x802789e9305b181d4f2ae453a82f8d06b5832ea7#code) recovers the signer with ecrecover and requires it to equal owner(); enableTrading sets the same flags.

## Reviewer notes

### Mechanism

enableTradingWithPermit (Catinbun.sol lines 639-671) builds a fixed EIP-712 digest (content 'Enable Trading', nonce 0, no deadline), recovers its signer with ecrecover and all gas, requires it to equal owner(), then sets tradingActive and swapEnabled. enableTrading (lines 634-637) sets the same two flags for the owner by a direct call; updateSwapEnabled (lines 731-733) sets swapEnabled for the owner. No function sets tradingActive back to false. At the block both flags are true; the owner 0x70a7b1e7df2368e5f71a9513b7d0b7aa6ab99999 has no code and has sent 11 transactions, so its key is live. If it turns swaps off, the signed path can turn them on again, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for an owner with real code: the recovered address is compared directly with owner() (line 667) and nothing else is asked.
- Ruled out: a fixed gas amount: ecrecover is called directly with all gas (line 666), so nothing breaks with nobody migrating.
- Ruled out: removal as a closed path: the owner key is live (no code, nonce 11) and updateSwapEnabled(false) can turn swaps off, after which the signed path changes state again.
- Ruled out: the old root issue (rotate the signer): the holder keeps the same act by direct calls, so this is a lost signed shortcut, not a key that must be rotated.
- Ruled out: the 15 other addresses running this code: not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
