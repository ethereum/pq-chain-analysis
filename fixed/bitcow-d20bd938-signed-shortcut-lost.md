---
id: bitcow-d20bd938-signed-shortcut-lost
format: 2
title: BitCow's owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code, and the owner's direct calls still set the same flags.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  name: BitCow
  code: verified
  code_url: https://etherscan.io/address/0xd20bd93839da688eb08e713dfb35e0a0378d7b41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ee6e9b75400de6f33e0f254b28770bfa566bf09'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use milkCows or updateSwapEnabled directly instead of a signed enableTradingWithPermit once the owner account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  file: BitCow.sol
  lines:
  - 717
  - 718
  has: require(sender == owner(), "Invalid signature");
  says: enableTradingWithPermit recovers the signer with ecrecover and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: flags
  source: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  file: BitCow.sol
  lines:
  - 690
  - 722
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function is callable by anyone and sets tradingActive and swapEnabled to true
  for:
  - what
- id: milk
  source: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  file: BitCow.sol
  lines:
  - 685
  - 688
  has: function milkCows() external onlyOwner {
  says: milkCows sets tradingActive and swapEnabled to true on a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap
  source: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  file: BitCow.sol
  lines:
  - 778
  - 780
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner sets swapEnabled either way by a direct call
  for:
  - action
  - justification
- id: trading
  call: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is already active at the block
  for:
  - what
- id: swap-on
  call: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  fn: swapEnabled()(bool)
  is: 'true'
  says: fee swaps are enabled at the block
  for:
  - notes
- id: owner
  call: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  fn: owner()(address)
  is: '0x7ee6e9b75400de6f33e0f254b28770bfa566bf09'
  says: the owner at the block is a set address
  for:
  - action
  - what
- id: owner-eoa
  code: '0x7ee6e9b75400de6f33e0f254b28770bfa566bf09'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x7ee6e9b75400de6f33e0f254b28770bfa566bf09'
  is: 9
  says: the owner key has sent transactions
  for:
  - notes
- id: no-1271
  selector: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks the owner through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xd20bd93839da688eb08e713dfb35e0a0378d7b41'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks the owner through the legacy ERC-1271 interface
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
- who: r-d20bd938, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 INFORMATIONAL: BitCow enableTradingWithPermit checks owner(); the owner can set the
    same flags directly. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "96f65de7bd4eaf275ff7cfa60261c4fe6d711cad9990b13a16538eafe91f09c6"
related: []
---

## What happens

BitCow turns trading and fee swaps on when anyone submits the owner's ECDSA signature. If the owner's account takes real code, that signature stops counting; the owner still calls milkCows directly. Trading is already on.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xd20bd93839da688eb08e713dfb35e0a0378d7b41#code) recovers the signer with ecrecover and requires it to be the owner.
- [milkCows](https://etherscan.io/address/0xd20bd93839da688eb08e713dfb35e0a0378d7b41#code) sets the same two flags on a direct call from the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit (BitCow.sol lines 690-722) builds an EIP-712 digest of a fixed message (content 'Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner(); it then sets tradingActive and swapEnabled to true. milkCows (lines 685-688, onlyOwner) sets the same two flags by a direct call, and updateSwapEnabled (lines 778-780, onlyOwner) sets swapEnabled either way. Nothing sets tradingActive back to false. At the block tradingActive and swapEnabled are both true, and the owner is an account without code that has sent 9 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the runtime has neither isValidSignature selector.
- Ruled out: a stored signer distinct from the owner (the old root issue): the recovered address is compared with owner(), and the owner can still do the same act by a direct call, so this is a signed shortcut, not a key that must be rotated.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all remaining gas.
- Ruled out: no permit of the token's own: the only permit in the source is in the Uniswap pair interface.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
