---
id: mesh-1cb42500-signed-shortcut-lost
format: 2
title: MESH owner's signed trading switch stops if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed switch stops for an owner with real code; the owner can still turn trading on directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  name: MESH
  code: verified
  code_url: https://etherscan.io/address/0x1cb42500c26ff883635c68682f06de20657fcc46#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4a849b2753e52323bb6ec1e320a41d3bac70259'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Turn trading on with activateTrading from the owner account, not a signed message, once that account has
  real code.
evidence_level: source
checks:
- id: permit
  source: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  file: MESH.sol
  line: 621
  has: function activateTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: anyone can submit the owner's signature to turn trading on
  for:
  - what
- id: ecdsa
  source: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  file: MESH.sol
  lines:
  - 644
  - 648
  has: require(sender == owner(), "Invalid signature");
  says: the signer is recovered with ecrecover, must be the owner, and trading and swaps are then turned on
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  file: MESH.sol
  lines:
  - 616
  - 619
  has: function activateTrading() external onlyOwner {
  says: the owner can set the same two flags by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trading-off
  call: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  fn: bTradingActive()(bool)
  args: []
  is: false
  says: trading is off at the block
  for:
  - what
- id: owner
  call: '0x1cb42500c26ff883635c68682f06de20657fcc46'
  fn: owner()(address)
  args: []
  is: '0xc4a849b2753e52323bb6ec1e320a41d3bac70259'
  says: the owner is set at the block
  for:
  - action
- id: owner-code
  code: '0xc4a849b2753e52323bb6ec1e320a41d3bac70259'
  is: empty
  says: the owner account has no code at the block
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
- who: r-1cb42500, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MESH token: activateTradingWithPermit takes the owner''s ECDSA signature over a fixed message, and
    the owner-only activateTrading sets the same flags by a direct call. Moved from PQ-17 to PQ-19 (signed shortcut
    lost), INFORMATIONAL: the key checked is the owner itself and the direct call stays open. Trading is off at
    the block and the owner is a live account without code. The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit (MESH.sol:621-648) requires ecrecover == owner() and sets the same two flags as onlyOwner activateTrading (616-619); trading is off and the owner has no code at the block."
  claims: "7f801d93e7fcba105f6995c85c82be350e8301972d14aaa4810a2dfda0f3fae7"
related: []
---

## What happens

MESH turns trading on when its owner signs a fixed message with ECDSA, or when the owner calls activateTrading. Trading is off at this date. An owner account with real code stops counting for the signature; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0x1cb42500c26ff883635c68682f06de20657fcc46#code) recovers the signer with ecrecover and requires it to be the owner; activateTrading does the same for the owner directly.

## Reviewer notes

### Mechanism

activateTradingWithPermit (MESH.sol, lines 621-649) builds an EIP-712 digest of a fixed message (content 'Enable Trading', nonce 0), recovers it with ecrecover (line 644) and requires the result to equal owner() (line 645), then sets bTradingActive and bSwapEnabled. activateTrading (lines 616-619) sets the same two flags for msg.sender == owner (onlyOwner). The owner at the block is 0xc4a849b2753e52323bb6ec1e320a41d3bac70259, an account without code; ownership can be handed over with transferOwnership. Under EIP-8151 an owner whose account takes real code no longer recovers, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the source has no isValidSignature call; the only recovery is line 644.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: a path closed for good: trading is off at the block and the owner is a live account without code (nonce 10), so either path can still be used.
- Ruled out: a signature another party relies on: the message only turns trading on, which the owner can do directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
