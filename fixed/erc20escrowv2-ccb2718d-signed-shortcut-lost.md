---
id: erc20escrowv2-ccb2718d-signed-shortcut-lost
format: 2
title: Trade parties whose accounts take real code lose relayed release and cancel
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a party moves its account to real code; it can still release or cancel by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  name: ERC20EscrowV2
  code: verified
  code_url: https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e466cdd9508103c12731e9243e2926a829033c9'
value:
  usd: 151598
  whose: mixed
  basis: held
activity:
  txs_90d: 16254
impact: liveness
action: Tell sellers and buyers whose accounts take real code to call release or buyerCancel directly instead of
  signing.
evidence_level: source
checks:
- id: recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 513
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: each signature is recovered with ECDSA only
  for:
  - what
- id: no1271
  bytecode: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  says: the code holds no ERC-1271 selector, so a signer with code is never asked
  has: 1626ba7e
  absent: true
  for:
  - what
- id: release-direct
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 227
  has: if (msg.sender != seller) revert NotSeller();
  says: the seller releases a trade by calling release itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-direct
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 240
  has: if (msg.sender != buyer) revert NotBuyer();
  says: the buyer cancels a trade by calling buyerCancel itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserved-usdt
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: reserved(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '81438412422'
  says: 81,438 USDT sit in open trades
  for:
  - whose
- id: fees-usdt
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: feesAvailableForWithdraw(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '37896025985'
  says: 37,896 USDT are accrued fees of the operator
  for:
  - whose
- id: reserved-usdc
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: reserved(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '17021837044'
  says: 17,022 USDC sit in open trades
  for:
  - whose
- id: fees-usdc
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: feesAvailableForWithdraw(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '12386039326'
  says: 12,386 USDC are accrued fees of the operator
  for:
  - whose
- id: relay-recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 265
  has: address signer = _recoverInner(inner, v, r, s);
  says: relay recovers one signature
  for:
  - evidence-1
  - justification
  - what
- id: relay-cancel
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 267
  has: if (signer == buyer && instructionByte == BUYER_CANCELS) {
  says: a buyer's signature cancels the trade
  for:
  - evidence-1
  - what
- id: relay-release
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 272
  has: if (signer == seller && instructionByte == RELEASE_ESCROW) {
  says: a seller's signature releases the trade
  for:
  - evidence-1
  - what
- id: paused
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: pauseSettlement()(bool)
  is: 'false'
  says: settlement is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccb2718d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20EscrowV2: relay and batchRelay release or cancel on a party''s signature; release and buyerCancel
    do the same acts by direct call. Re-rated MEDIUM to INFORMATIONAL, PQ-19. Refuter agreed with no objection.'
related: []
---

## What happens

A relayer can release a trade on the seller's ECDSA signature, or cancel it on the buyer's. A party whose account takes real code loses that signed path; an EIP-7702 delegation keeps it. Each can still release or cancel by calling the escrow itself, so nothing locks.

## Evidence

- [relay](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) recovers one ECDSA signature and acts only when it is the buyer's cancel or the seller's release.
- [release and buyerCancel](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) do the same acts when called by the seller or the buyer.

## Reviewer notes

### Mechanism

relay (lines 244-279, also through batchRelay) recovers one personal_sign signature with OpenZeppelin ECDSA (_recoverInner, line 513); if it is the buyer with BUYER_CANCELS it runs _buyerCancel, if the seller with RELEASE_ESCROW it runs _release (lines 267-276). The same internal functions run from release (msg.sender must be the seller, line 227) and buyerCancel (msg.sender must be the buyer, line 240), with no signature. A party whose account takes real code keeps both acts by calling directly. Settlement is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no 0x1626ba7e selector and recovers with ECDSA only (line 513).
- Ruled out: a lock: release and buyerCancel check only the caller (lines 227, 240), so a party with real code still acts.
- Ruled out: the dispute signature in resolveDispute (line 341) has no direct path; it is a separate notice.
- Ruled out: the relayer invitation signatures (lines 501-502) check stored relayer keys the owner can replace; that is a separate notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
