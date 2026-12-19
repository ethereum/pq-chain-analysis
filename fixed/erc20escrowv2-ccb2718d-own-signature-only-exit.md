---
id: erc20escrowv2-ccb2718d-own-signature-only-exit
format: 2
title: Trade parties whose accounts take real code can no longer open a dispute
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer or seller moves its account to real code; either party's signature still opens
  a dispute.
category: migration-notice
pattern: PQ-16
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
action: Tell buyers and sellers to finish open trades or sign any dispute before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 513
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: each signature is recovered with ECDSA only
  for:
  - justification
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
  - what
- id: cancel-direct
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 240
  has: if (msg.sender != buyer) revert NotBuyer();
  says: the buyer cancels a trade by calling buyerCancel itself
  for:
  - action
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
- id: arb
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 333
  has: if (msg.sender != arbitrator) revert NotArbitrator();
  says: only the arbitrator calls resolveDispute
  for:
  - evidence-1
  - what
- id: dispute-signer
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 341
  has: if (signer != buyer && signer != seller) revert InvalidDisputeSigner();
  says: the recovered signer must be the trade's buyer or seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispute-recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 340
  has: address signer = _recoverInner(inner, v, r, s);
  says: resolveDispute recovers one signature
  for:
  - what
- id: stuck-delay
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 383
  has: if (block.timestamp < e.fundedAt + stuckDelaySeconds) revert StuckNotReady();
  says: claimStuck waits the stuck delay after funding
  for:
  - evidence-2
  - what
- id: stuck-to
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 389
  has: IERC20(token).safeTransfer(withdrawTo, amt);
  says: claimStuck sends the trade's tokens to the withdrawal address
  for:
  - evidence-2
  - what
- id: delay
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: stuckDelaySeconds()(uint256)
  is: '15552000'
  says: the stuck delay is 180 days
  for:
  - evidence-2
  - what
- id: owner
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: owner()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the owner is 0x8e46
  for:
  - evidence-2
- id: arbitrator
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: arbitrator()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the arbitrator is the same account as the owner
  for:
  - notes
- id: owner-live
  nonce: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  min: 22647
  says: the owner and arbitrator account has sent 22,647 transactions
  for:
  - notes
- id: dai-res
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: reserved(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '2265355004413369240000'
  says: 2,265 DAI sit in open trades (users')
  for:
  - whose
- id: dai-fee
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: feesAvailableForWithdraw(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '717611771388129761355'
  says: 718 DAI are the operator's accrued fees
  for:
  - whose
- id: delay-setter
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  lines:
  - 433
  - 435
  has: stuckDelaySeconds = s_;
  says: the owner sets the stuck delay
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ccb2718d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the 180-day delay is a setting the live owner can lower to zero at any time (setStuckDelaySeconds,
    no bound); say ''the owner''s sweep to its withdrawal address, after a delay it sets (180 days at the block)'';
    whose: DAI (2,265 reserved, 718 fees) was not read; it matches ''users'' and the operator''s'' but should be
    checked (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20EscrowV2: the arbitrator (also the owner) settles a dispute only with the buyer''s or seller''s
    ECDSA signature; no ERC-1271, no direct dispute path. Once both parties have code, a contested trade ends only
    by a direct release or cancel, or the owner''s sweep after a delay it sets (180 days at the block): liveness.
    Re-rated MEDIUM to INFORMATIONAL, PQ-16. The refuter''s two objections (the delay is the owner''s setting; DAI
    was not read) were applied by the reader with checks, and the card passed.'
related: []
---

## What happens

The arbitrator settles a disputed trade only with an ECDSA signature of its buyer or seller. A party with real code cannot sign; a 7702 delegation still can. Once both have, a contested trade ends only by a direct release or cancel, or the owner's sweep after a delay it sets (180 days now).

## Evidence

- [resolveDispute](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) is open to the arbitrator only and requires the recovered signer to be the trade's buyer or seller.
- [claimStuck](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) lets the owner send a trade's tokens to its withdrawal address once the stuck delay, 180 days at the block, has passed.

## Reviewer notes

### Mechanism

resolveDispute (lines 320-363) is callable by the arbitrator only (line 333). It recovers one personal_sign signature over the dispute message with OpenZeppelin ECDSA (_recoverInner, line 513) and requires the signer to be the trade's buyer or seller (line 341), then pays the outcome the arbitrator chose. No ERC-1271 path and no direct-call way to open a dispute. So a buyer whose account takes real code cannot sign; a dispute still opens on the seller's signature, and only when both have real code is no dispute possible. Outside disputes, the seller releases (release, line 227) and the buyer cancels (buyerCancel, line 240) by direct calls, and the owner's claimStuck (lines 372-391) sends a trade's tokens to withdrawTo after stuckDelaySeconds (180 days at the block). The owner and arbitrator is the EOA 0x8e46 (nonce 22,647).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no 0x1626ba7e selector and recovers with ECDSA only (line 513).
- Ruled out: funds locked for good: claimStuck lets the live owner move an open trade's tokens after the stuck delay (lines 372-391).
- Ruled out: the relayed release and cancel in relay (lines 244-279) are a separate notice: both acts stay open by direct call.
- Ruled out: the relayer invitation signatures (lines 501-502) check stored relayer keys the owner can replace; that is a separate notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
