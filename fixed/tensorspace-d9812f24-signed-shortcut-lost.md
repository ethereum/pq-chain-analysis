---
id: tensorspace-d9812f24-signed-shortcut-lost
format: 2
title: Token owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the owner still opens trading by a direct call, and trading is
  already open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  name: TensorSpace
  code: verified
  code_url: https://etherscan.io/address/0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa29f27402d6d3f8df2e1276683e7570855108500'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 112
impact: liveness
action: Call openTrading or updateSwapEnabled directly from the owner account once it has real code; the signed
  shortcut then stops.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  file: TensorSpace.sol
  lines:
  - 631
  - 632
  has: require(sender == owner(), "Invalid signature");
  says: openTradingWithPermit recovers the signer with ecrecover and requires it to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  file: TensorSpace.sol
  lines:
  - 634
  - 635
  has: tradingActive = true;
  says: a valid signature turns trading and swapping on
  for:
  - evidence-1
  - what
- id: direct
  source: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  file: TensorSpace.sol
  lines:
  - 599
  - 602
  has: function openTrading() external onlyOwner {
  says: the owner sets the same two flags by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  source: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  file: TensorSpace.sol
  lines:
  - 651
  - 653
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner turns swapping on or off by a direct call
  for:
  - action
- id: owner
  call: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  fn: owner()(address)
  is: '0xa29f27402d6d3f8df2e1276683e7570855108500'
  says: the owner whose signature the shortcut accepts
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xa29f27402d6d3f8df2e1276683e7570855108500'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: trading
  call: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is already open at the block
  for:
  - evidence-2
  - justification
  - what
- id: swap
  call: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  fn: swapEnabled()(bool)
  is: 'true'
  says: swapping is already on at the block
  for:
  - evidence-2
  - justification
  - what
- id: fees
  source: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  file: TensorSpace.sol
  lines:
  - 720
  - 721
  has: address(marketingWallet).call
  says: fee tokens the contract holds are sold for ETH sent to the development and marketing wallets
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: tpu
  call: '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603'
  is: '69684348984342710481098'
  says: the contract holds 69,684.348984342710481098 TPU (18 decimals) of its own fee tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9812f24, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. TensorSpace 0xd9812f24''s openTradingWithPermit
    requires the owner''s ECDSA signature, but the owner (a live code-less account) does the same act directly with
    openTrading and updateSwapEnabled; trading has been open since 2024 and cannot close, the owner can turn swaps
    off, and the signed call would turn them back on, so the shortcut is dormant, not closed. The old row''s signer
    was a fee-swap amount (swapBackThreshold, lines 660-663), not a key. The contract holds only its own fee tokens
    (operator''s). The refuter agreed with no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit (TensorSpace.sol:631-635) needs ecrecover==owner(); onlyOwner openTrading (599-602) sets the same flags; node: both flags true, owner has no code (nonce 48)"
  claims: "33bb93082f1c40707eec3a71692a4379a42061b89455fcc16588383916519451"
related: []
---

## What happens

TensorSpace lets anyone open trading with an ECDSA signature of its owner; the owner can do the same by calling openTrading directly. Trading is already open at the block, so the shortcut is dormant. If the owner's account takes real code, the shortcut stops; an EIP-7702 delegation keeps working.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603#code) recovers the signer with ecrecover and requires it to be owner(); openTrading does the same act by direct call.
- [tradingActive and swapEnabled](https://etherscan.io/address/0xd9812f24f34e0d727bbf6ea7caaee05b7f7a2603#readContract) are true, and the owner is an account without code.

## Reviewer notes

### Mechanism

openTradingWithPermit (lines 604-636) builds a fixed EIP-712 digest (name 'Trading Token', content 'Enable Trading', nonce 0), recovers it with ecrecover (line 631) and requires the result to equal owner() (line 632); it then sets tradingActive and swapEnabled to true (lines 634-635). No ERC-1271 path exists. openTrading (lines 599-602, onlyOwner) sets the same two flags by direct call, and updateSwapEnabled (lines 651-653, onlyOwner) sets swapEnabled either way. No function sets tradingActive back to false (assignments only at lines 600 and 634). At the block owner() is 0xa29f27402d6d3f8df2e1276683e7570855108500, an account without code (nonce 48), and both flags are true, so the signed function only repeats what is already set unless the owner turns swapping off. The owner can hand the role to another key with transferOwnership or drop it with renounceOwnership (lines 35-42). The transfer hook's antiDrainer check is not on the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier note that swapBackThreshold or updateswapBackThreshold is a signer: they set a fee-swap amount, not a key (line 660-663).
- Ruled out: a key-rotation notice: the owner keeps the same act by direct call (openTrading, lines 599-602), so nothing is locked if it migrates.
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover, which forwards all gas, and the dossier lists no replays.
- Ruled out: a value at stake: the contract holds no ETH and about 69,684 of its own TPU fee tokens, which swapBack sells for the development and marketing wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
