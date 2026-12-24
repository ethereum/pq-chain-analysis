---
id: ownedupgradeabilityproxy-cafea538-entry-by-own-signature-only
format: 2
title: Limit orders stall if the buyer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for buyers with real code; the mutual''s solver sends and its pool is paid, so it calls their wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafea53852e9f719c424ec2fe1e7add27304210f'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0xcafea69b744f907c22ad7f17aa5a94546f6b5d13#code
  proxy_of: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcafea2c575550512582090aa06d0a069e7236b9e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell buyers to finish or cancel open limit orders before moving accounts to code, or accept ERC-1271 in
  executeOrder.
evidence_level: source
checks:
- id: impl
  call: '0xcafea53852e9f719c424ec2fe1e7add27304210f'
  fn: implementation()(address)
  args: []
  is: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  says: implementation() returns the verified LimitOrders 0xcafea69b at the block
  for:
  - proxy_of
- id: delegate
  source: '0xcafea53852e9f719c424ec2fe1e7add27304210f'
  file: contracts/modules/governance/external/Proxy.sol
  line: 22
  has: let result := delegatecall(gas(), _impl, ptr, calldatasize(), 0, 0)
  says: the proxy delegates every call to its implementation
  for:
  - notes
- id: solver
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 61
  has: require(msg.sender == internalSolver, OnlyInternalSolver());
  says: executeOrder and the other functions require the internal solver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 86
  has: ) external onlyInternalSolver returns (uint coverId) {
  says: executeOrder has the onlyInternalSolver modifier
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: exec-sig
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 92
  has: address buyer = ECDSA.recover(orderId, signature);
  says: executeOrder recovers the buyer from the order signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-buyer
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 94
  has: require(executionDetails.buyer == buyer, InvalidBuyerAddress());
  says: executeOrder requires the recovered buyer to equal executionDetails.buyer
  for:
  - evidence-1
  - justification
  - what
- id: exec-pay
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 129
  has: coverId = _buyCoverEthPayment(buyer, params, poolAllocationRequests, settlementDetails);
  says: executeOrder buys cover paid from the buyer
  for:
  - what
- id: ecdsa
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: '@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - evidence-1
  - what
- id: cancel
  source: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  file: contracts/modules/cover/LimitOrders.sol
  line: 157
  has: require(signer == msg.sender, NotOrderOwner());
  says: cancelOrder requires the signer to be the caller
  for:
  - action
  - what
- id: solver-call
  call: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  fn: internalSolver()(address)
  args: []
  is: '0xa2db05ab09b00725f0c0327df6efcbda3f584c97'
  says: internalSolver() returns 0xa2db05ab09b00725f0c0327df6efcbda3f584c97 at the block
  for:
  - evidence-2
- id: proxy-owner
  call: '0xcafea53852e9f719c424ec2fe1e7add27304210f'
  fn: proxyOwner()(address)
  args: []
  is: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  says: proxyOwner() returns 0xcafea2c575550512582090aa06d0a069e7236b9e at the block
  for:
  - admin
- id: upgrade-src
  source: '0xcafea53852e9f719c424ec2fe1e7add27304210f'
  file: contracts/modules/governance/external/OwnedUpgradeabilityProxy.sol
  line: 64
  has: function upgradeTo(address _implementation) public onlyProxyOwner {
  says: the proxy owner can upgrade the implementation
  for:
  - upgradeable
- id: no-1271
  bytecode: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xcafea69b744f907c22ad7f17aa5a94546f6b5d13'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: "pool"
  call: "0x01bfd82675dbcc7762c84019ca518e701c0cd07e"
  fn: "getLatestAddress(bytes2)(address)"
  args: ["0x5031"]
  is: "0xcafea91714e55756c125b509274ede9bc91697cb"
  says: "the mutual's registry names 0xcafea917 as its capital pool (P1)"
  for:
  - what
  - justification
- id: "registry"
  call: "0xcafea53852e9f719c424ec2fe1e7add27304210f"
  fn: "master()(address)"
  is: "0x01bfd82675dbcc7762c84019ca518e701c0cd07e"
  says: "this contract reads that registry"
  for:
  - notes
- id: "premium"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cafea53852e9f719c424ec2fe1e7add27304210f", "0x000000000000000000000000cafea91714e55756c125b509274ede9bc91697cb"]
  from: 25953743
  to: 25953743
  count: 1
  says: "an executed order paid its USDC premium into that pool"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cafea538, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. The proxy 0xcafea538 runs LimitOrders
    0xcafea69b (implementation() at the block; proxyOwner 0xcafea2c5 live, upgradeTo onlyProxyOwner): executeOrder
    (LimitOrders.sol 86 onlyInternalSolver, 92 ECDSA.recover, 94 buyer check, 129 pay from buyer) is sent by the
    internal solver 0xa2db05ab..., so a buyer with real code cannot vouch; cancelOrder (157) is sent by the buyer.
    No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "dfea254e29544cc7723a855e980396c51e029fdb82f0f6a7bb20f57a7726fdca"
- who: "CPerezz:lead-01a252b1.NoVouchFix4221, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder is onlyInternalSolver (solver, exec) and recovers the buyer separately (exec-sig, exec-buyer), so the internal solver sends while the buyer cannot: no-vouch holds, no other card covers this address"
  claims: "10fbf2601f2de4fecef63a031bda305eb736cbd05fffcf81c04b0d8b61c57a07"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Nexus Mutual's own solver sends each order and its capital pool is paid the premium, so that side loses the sale by a failure and calls the buyer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The mutual's internal solver sends executeOrder and the premium goes to the mutual's pool (pool, premium), so by the sender ruling the buyer's wallet can vouch first."
  claims: "34849288d2452ee415bf80c90db9520d605dbf4fa7552fe0ad201a1817ccccc7"
related: []
---

## What happens

LimitOrders' executeOrder buys cover from the buyer's funds after recovering the buyer's ECDSA signature. Only Nexus Mutual's internal solver calls it, and the premium goes to the mutual's pool. That side loses the sale if the check fails, so it can call the buyer's wallet first, which vouches.

## Evidence

- [executeOrder](https://etherscan.io/address/0xcafea69b744f907c22ad7f17aa5a94546f6b5d13#code) recovers the buyer from the order signature and requires it to equal executionDetails.buyer.
- [onlyInternalSolver](https://etherscan.io/address/0xcafea69b744f907c22ad7f17aa5a94546f6b5d13#code) requires the internal solver to send, so the mutual's side sends every order.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The proxy 0xcafea538 delegates (Proxy.sol 22) to implementation() 0xcafea69b at the block; proxyOwner is 0xcafea2c575550512582090aa06d0a069e7236b9e and upgradeTo is onlyProxyOwner (OwnedUpgradeabilityProxy.sol 64). LimitOrders.executeOrder (80-144) is onlyInternalSolver (60-63; 86); it hashes the order, recovers the buyer with ECDSA.recover (92; ECDSA.sol 157 ecrecover), requires executionDetails.buyer == buyer (94), then buys cover from the buyer (129/132). The internal solver 0xa2db05ab09b00725f0c0327df6efcbda3f584c97 sends. The buyer pays the premium into the mutual's capital pool in the same call, so the mutual loses the sale when the check fails; its solver can call the buyer's wallet first. cancelOrder (146-169) recovers the signer and requires signer == msg.sender (157) and executionDetails.buyer == msg.sender (159), so the buyer can cancel directly. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so executeOrder reverts InvalidBuyerAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: A direct path: cancelOrder only cancels; executeOrder is the only function that buys cover and it is solver-only.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that buys the cover.
- Ruled out: Unused implementation: the proxy in use points to 0xcafea69b at the block (impl, delegate).
- Ruled out: Fixed gas (PQ-14): ECDSA.recover calls ecrecover with all gas.
- Ruled out: Admin upgrade: proxyOwner 0xcafea2c5... is live and upgradeTo is onlyProxyOwner; the action names the fix.
- Payments (XATU): all 31 executed orders paid a premium into the mutual; the extra solver fee was 0 in each, so the premium, not that fee, is what its side earns.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed third-party -> no-vouch, after parithosh's second reading on #4221 (the lead's interim rule, #209 15:00)
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: Nexus Mutual's own solver sends each order and its capital pool is paid the premium, so that side loses the sale by a failure and calls the buyer's wallet first.
