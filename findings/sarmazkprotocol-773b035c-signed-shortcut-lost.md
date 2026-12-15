---
id: sarmazkprotocol-773b035c-signed-shortcut-lost
format: 2
title: SZK token owner loses its signed trading switch once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signed shortcut is lost; the owner still switches trading on by a direct call, and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  name: sarmazkprotocol
  code: verified
  code_url: https://etherscan.io/address/0x773b035cb1c0c3de2b26e25ca034f479cf9016bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3192d1795757a60da3322e3275446e8780303e2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading or updateSwapEnabled directly instead of signing enableTradingWithPermit once the owner
  account has real code.
evidence_level: source
checks:
- id: permit
  source: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  file: sarmazkprotocol.sol
  lines:
  - 677
  - 678
  has: require(sender == owner(), "Invalid signature");
  says: enableTradingWithPermit recovers the signer with ecrecover and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-effect
  source: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  file: sarmazkprotocol.sol
  lines:
  - 680
  - 681
  has: tradingActive = true;
  says: a valid signature turns trading and swaps on
  for:
  - evidence-1
  - what
- id: direct
  source: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  file: sarmazkprotocol.sol
  lines:
  - 645
  - 648
  has: function enableTrading() external onlyOwner {
  says: the owner can turn trading and swaps on by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap-direct
  source: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  file: sarmazkprotocol.sol
  lines:
  - 738
  - 740
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can set swapEnabled by a direct call
  for:
  - action
  - justification
- id: owner
  call: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  fn: owner()(address)
  is: '0x3192d1795757a60da3322e3275446e8780303e2a'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x3192d1795757a60da3322e3275446e8780303e2a'
  is: empty
  says: the owner account has no code at the block, so its signature counts today
  for:
  - what
- id: trading
  call: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is already on at the block
  for:
  - what
- id: swap
  call: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  fn: swapEnabled()(bool)
  is: 'true'
  says: swaps are on at the block
  for:
  - what
- id: bad-sig
  call: '0x773b035cb1c0c3de2b26e25ca034f479cf9016bd'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a signature that does not recover the owner is refused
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
- who: r-773b035c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to signed-shortcut-lost (PQ-19): Sarmaz zkProtocol''s enableTradingWithPermit
    recovers the owner''s ECDSA signature, and the owner (keyless, 12 txs) can do the same directly with enableTrading
    or updateSwapEnabled. Trading and swaps already on. whose empty: /bin/bash priced. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "cb6d756dc042c86429c35629fda629a7b5dfc436b445bb0edd5387d02d5057d8"
related: []
---

## What happens

The SZK token lets its owner turn trading and swaps on by a direct call, or by an ECDSA signature of the owner that anyone can submit. If the owner's account takes real code, the signature stops counting; the direct call keeps working. Trading is already on.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x773b035cb1c0c3de2b26e25ca034f479cf9016bd#code) requires the ECDSA signer to be the owner; enableTrading does the same act for the owner directly.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 650-682) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner() (lines 677-678), then sets tradingActive and swapEnabled to true (lines 680-681). enableTrading (lines 645-648) sets the same two flags for msg.sender == owner(); updateSwapEnabled (lines 738-740) lets the owner set swapEnabled either way. No function sets tradingActive back to false. At the block the owner is an account without code that has sent 12 transactions, and tradingActive and swapEnabled are both true. Under EIP-8151 a signature of an owner whose account has real code recovers nothing and the call reverts with 'Invalid signature'; the owner keeps the direct functions, which an account with code can call. The owner can be handed over (transferOwnership, lines 43-46).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the source has no isValidSignature call.
- Ruled out: a stored signer key to rotate (the old root issue): the recovered address is compared with owner(), and the same act stays open to the owner by a direct call, so this is a lost shortcut, not a key to rotate.
- Ruled out: a path closed for good: trading is on and cannot be turned off, but the owner can turn swapEnabled off and the signed path turns it on again, so the path still has an effect.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (a plain ecrecover in Solidity), and no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
