---
id: simnetai-eea4944f-signed-shortcut-lost
format: 2
title: SIMNETAI owner loses its signed trading switch once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed shortcut breaks if it moves to real code; a direct owner call still does
  the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  name: SIMNETAI
  code: verified
  code_url: https://etherscan.io/address/0xeea4944f0fefd74bd7fbfea20e619c0609a0401e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe43dc42dd92b98214a3f31d2c48d061459343664'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading or updateSwapEnabled directly once the owner account has real code; the signed enableTradingWithPermit
  will refuse it.
evidence_level: source
checks:
- id: permit
  source: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  file: SIMNETAI.sol
  lines:
  - 687
  - 688
  has: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
  says: the signed call recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: flags
  source: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  file: SIMNETAI.sol
  lines:
  - 690
  - 691
  has: tradingActive = true; swapEnabled = true;
  says: the signed call turns on trading and fee swaps
  for:
  - evidence-1
  - what
- id: direct
  source: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  file: SIMNETAI.sol
  lines:
  - 655
  - 658
  has: function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
  says: the owner sets the same two flags by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  source: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  file: SIMNETAI.sol
  lines:
  - 755
  - 757
  has: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
  says: the owner sets fee swaps on or off directly
  for:
  - action
- id: directcall
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  data: '0x8a8c523c'
  from: '0xe43dc42dd92b98214a3f31d2c48d061459343664'
  is: 0x
  says: enableTrading called from the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  fn: owner()(address)
  is: '0xe43dc42dd92b98214a3f31d2c48d061459343664'
  says: the owner at the block
  for:
  - justification
  - what
- id: ownercode
  code: '0xe43dc42dd92b98214a3f31d2c48d061459343664'
  is: empty
  says: the owner account has no code, so its signature counts today
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xe43dc42dd92b98214a3f31d2c48d061459343664'
  is: 11
  says: the owner account has sent 11 transactions
  for:
  - what
- id: active
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swapon
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  fn: swapEnabled()(bool)
  is: true
  says: fee swaps are on at the block
  for:
  - what
- id: badsig
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a signature that does not recover the owner is refused
  for:
  - evidence-1
- id: tokens
  call: '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeea4944f0fefd74bd7fbfea20e619c0609a0401e'
  is: 3916655684849407127802629
  says: the token contract holds some of its own tokens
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
- who: r-eea4944f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 INFORMATIONAL: SimnetAI enableTradingWithPermit checks owner(); the owner keeps enableTrading
    and updateSwapEnabled directly. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d452ea1b131b8ff7310b95a3ecfaf887864c388e8a49a528c551d33281df524f"
related: []
---

## What happens

This SIMNETAI token turns on trading and fee swaps when its owner signs a fixed message, checked with ECDSA. Once the owner's account has real code, that signature stops counting; the owner can still call enableTrading directly. Trading is already on at the block.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xeea4944f0fefd74bd7fbfea20e619c0609a0401e#code) recovers the signer with ECDSA and requires the owner; enableTrading does the same by a direct owner call.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 660-692) builds an EIP-712 digest of a fixed message ('Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner() (lines 687-688); it then sets tradingActive and swapEnabled to true. enableTrading (lines 655-658) sets the same two flags for the owner directly, and updateSwapEnabled (lines 755-757) lets the owner set swapEnabled either way. At the block the owner is an account with no code and 11 transactions, and both flags are already true, so the signed path today can only turn fee swaps back on after the owner turned them off. Under EIP-8151 an owner whose account takes real code no longer recovers, so the signed call reverts with 'Invalid signature', while the direct owner functions keep working. The owner can also be handed over with transferOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 687-688).
- Ruled out: path closed for good: tradingActive is already true, but the owner can turn swapEnabled off with updateSwapEnabled, and the signed call then turns it on again, so the path still has an effect.
- Ruled out: a rated issue (fixed gas): the recovery is Solidity's ecrecover with no gas amount in the source (line 687).
- Ruled out: holdings: 0 ETH, but the token contract holds 3,916,655.68 of its own tokens (unpriced fees), so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
