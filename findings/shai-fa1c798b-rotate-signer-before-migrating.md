---
id: shai-fa1c798b-rotate-signer-before-migrating
format: 2
title: SHAI owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed switch stops accepting an owner with real code; ownership can be handed over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  name: SHAI
  code: verified
  code_url: https://etherscan.io/address/0xfa1c798b51031a219f325001624acbcfa9d87663#code
  copies: 3
  family: 7fd7d4f5b5cea5fe88f71be15536f40c
  upgradeable: 'no'
  admin: '0x3a971cee09fd8f4aae75854fc47e5f97eebbd83d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  line: 537
  has: contract SHAI is ERC20, Ownable {
  says: the contract is named SHAI
  for:
  - justification
  - what
- id: sigfn
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  line: 649
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: enableTradingWithPermit has no access modifier and takes a signature
  for:
  - what
- id: ecdsa
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  lines:
  - 676
  - 677
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and compared to owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  lines:
  - 644
  - 647
  has: function enableTrading() external onlyOwner {
  says: enableTrading sets the trading and swap flags for a direct call by the owner
  for:
  - what
- id: setter
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  line: 42
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership replaces the owner and is owner-only
  for:
  - action
  - justification
- id: guard
  source: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  file: SHAI.sol
  lines:
  - 33
  - 35
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
- id: owner
  call: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  fn: owner()(address)
  is: '0x3a971CEe09FD8f4aAe75854fc47e5f97eEbBD83d'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0x3a971cee09fd8f4aae75854fc47e5f97eebbd83d'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x3a971cee09fd8f4aae75854fc47e5f97eebbd83d'
  is: 7
  says: the owner's account has sent 7 transactions
  for:
  - notes
- id: trading
  call: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  fn: tradingActive()(bool)
  is: true
  says: tradingActive is true at the block
  for:
  - what
- id: swap
  call: '0xfa1c798b51031a219f325001624acbcfa9d87663'
  fn: swapEnabled()(bool)
  is: true
  says: swapEnabled is true at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfa1c798b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: enableTradingWithPermit trusts an ecrecover result equal to owner() (no
    ERC-1271 branch); the owner can hand ownership over with transferOwnership and can call enableTrading directly;
    trading is already on; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (SHAI.sol:676-677) requires ecrecover == owner(); owner has no code, enableTrading is onlyOwner, tradingActive and swapEnabled read true."
  claims: "457dce435254792f0980eb0093b30efa6f2630d3dc4bd915eb6c2a06f3a1466c"
related: []
---

## What happens

SHAI lets anyone enable trading with a signature that ecrecover ties to the owner. An owner whose account takes real code stops being recognised there; the owner can still call enableTrading directly. Trading and swaps are already on, so a signed call changes nothing now.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xfa1c798b51031a219f325001624acbcfa9d87663#code) recovers the signer with ecrecover and requires it to equal owner().

## Reviewer notes

### Mechanism

sigfn and ecdsa: the function recovers with ecrecover and compares to owner(). setter and guard: transferOwnership replaces the owner and only the owner may call it. direct: enableTrading sets the same two flags for the owner. owner, ownercode, ownernonce: the owner read at the block, its code and its transaction count. trading, swap: both flags read true.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: ecdsa recovers with ecrecover only and compares to owner(); no other branch in sigfn.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
