---
id: wallstreetpepe-509ee03d-signed-shortcut-lost
format: 2
title: WallStreetPepe's signed trading switch stops if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the owner keeps enableTrading as a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  name: WallStreetPepe
  code: verified
  code_url: https://etherscan.io/address/0x509ee03dc5fc5cf856c3596c2689be04eaa774f8#code
  copies: 3
  family: c6cbb43d5738e20d68e633011844903c
  upgradeable: 'no'
  admin: '0xe7e0df324157567f8eba34b8a48ec6a693842b74'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading from the owner account instead of the signed permit once that account takes real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  file: WallStreetPepe.sol
  line: 641
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: anyone can submit a signed permit to enable trading
  for:
  - justification
  - what
- id: ecdsa
  source: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  file: WallStreetPepe.sol
  line: 668
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  file: WallStreetPepe.sol
  line: 669
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  file: WallStreetPepe.sol
  lines:
  - 636
  - 639
  has: function enableTrading() external onlyOwner {
  says: the owner can enable trading by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading-off
  call: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  fn: WallStreetPepeTradingActive()(bool)
  is: false
  says: trading is not enabled at the block
  for:
  - what
- id: owner
  call: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  fn: owner()(address)
  is: '0xE7E0Df324157567F8Eba34b8A48ec6a693842b74'
  says: the owner is this address
  for:
  - notes
- id: owner-code
  code: '0xe7e0df324157567f8eba34b8a48ec6a693842b74'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-bal
  call: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xE7E0Df324157567F8Eba34b8A48ec6a693842b74'
  is: 1000000000000000000000000000
  says: the owner holds tokens
  for:
  - notes
- id: supply
  call: '0x509ee03dc5fc5cf856c3596c2689be04eaa774f8'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the owner's balance equals the whole supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-509ee03d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WallStreetPepe''s signed trading switch stops if its owner takes real code. Trading is not enabled
    yet; this token''s owner can enable it with a signature that anyone can submit. If the owner account takes real
    code, that signature stops counting; enableTrading still works as a direct call by the owner. Call enableTrading
    from the owner account instead of the signed permit once that account takes real code. INFORMATIONAL PQ-19 (confirmed),
    moved from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money
    it is).'
related: []
---

## What happens

Trading is not enabled yet; this token's owner can enable it with a signature that anyone can submit. If the owner account takes real code, that signature stops counting; enableTrading still works as a direct call by the owner.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x509ee03dc5fc5cf856c3596c2689be04eaa774f8#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0x509ee03dc5fc5cf856c3596c2689be04eaa774f8#code) does the same act with no signature, for the owner only.

## Reviewer notes

### Mechanism

enableTradingWithPermit(v,r,s) (lines 641-673) builds an EIP-712 digest for a fixed 'Enable Trading' message, recovers it with ecrecover and requires the recovered address to equal owner(), then sets WallStreetPepeTradingActive and WSPSwapEnabled. enableTrading() (lines 636-639) sets the same two flags for the owner with no signature. Under EIP-8151 an owner account with real code recovers nothing, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a stored signer that a function replaces (PQ-17): the code compares with owner(), and the same act is open by the direct enableTrading, so it is PQ-19.
- Ruled out: an ERC-1271 path for an owner with real code: enableTradingWithPermit has none (lines 641-673).
- Ruled out: a fixed gas amount or a recovery that breaks with nobody acting: the ecrecover call at line 668 sets no gas and is reached only by the owner's signature.
- Ruled out: the contract holds no ETH or tokens; at the block the owner holds the whole supply and the owner account has no code and is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
