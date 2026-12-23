---
id: erc20escrowv2-ccb2718d-own-signature-only-exit
format: 2
title: ERC20 escrow parties with real code cannot sign for arbitration
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a party with real code: the arbitrator sends its signature, so it cannot vouch;
  other ways out remain.'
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
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, or have disputes settled, before moving their accounts to
  real code.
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
  - what
  - evidence-1
  - justification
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
  - evidence-2
  - what
  - notes
- id: signed-sender
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  data: '0x1296469b1bff432b85b24b2580e70da7cac970b600000000000000000000000000000000000000000000000000000000b2b65f640a60607297a979319bb48d9722da1aea000000000000000000000000cb0ef6035d9dfbcd443931da516e0cf678b5c57c00000000000000000000000000000000000000000000000000000000128c3b4b00000000000000000000000000000000000000000000000000000000002f7b79000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69c172ca1f6aeea32ae84b9383caae56b13cfb0512c03ce9bb2184a65289d2f176dca79fd445ed623a075d20656fc759001b4664a66ecc779ee24030899dc8fb'
  from: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  at: 26437048
  is: 0x
  says: a recent dispute settled on a party's signature, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  data: '0x1296469b1bff432b85b24b2580e70da7cac970b600000000000000000000000000000000000000000000000000000000b2b65f640a60607297a979319bb48d9722da1aea000000000000000000000000cb0ef6035d9dfbcd443931da516e0cf678b5c57c00000000000000000000000000000000000000000000000000000000128c3b4b00000000000000000000000000000000000000000000000000000000002f7b79000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c69c172ca1f6aeea32ae84b9383caae56b13cfb0512c03ce9bb2184a65289d2f176dca79fd445ed623a075d20656fc759001b4664a66ecc779ee24030899dc8fb'
  from: '0x000000000000000000000000000000000000beef'
  at: 26437048
  reverts_with: '0x667f86ef'
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0x47b43aced505820e8d2224d965b3bdf2c6c8b079b64f7ff0ef7228f210482ea0'
  to: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  ok: true
  says: a recent dispute settled on a party's signature on chain
  for:
  - notes
- id: fee-dispute
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 354
  has: feesAvailableForWithdraw[token] += feeAmt;
  says: a dispute settled for the buyer credits the trade's fee to the operator
  for:
  - notes
- id: fee-owner
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 365
  has: external onlyOwner nonReentrant
  says: the owner, the same account as the arbitrator, withdraws those fees
  for:
  - notes
- id: pause-setter
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 442
  has: function setPauseSettlement(bool p) external onlyOwner
  says: the owner can pause release and cancel
  for:
  - notes
- id: paused
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: pauseSettlement()(bool)
  is: false
  says: settlement is not paused
  for:
  - notes
- id: release-fee
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: ERC20EscrowV2.sol
  line: 537
  has: feesAvailableForWithdraw[token] += feeAmt;
  says: a seller's release credits the same trade fee to the operator
  for:
  - notes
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the arbitrator sends the dispute signature; it passes from it and reverts from another account. Release, cancel and the owner's sweep remain. Checks and header facts re-ran ok."
  claims: "d161cb43f25ade21daa6ea2a8b6e9a00a2fa0b5ba02ee463d9ca547634e89807"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the arbitrator sends resolveDispute (arbitrator check); a refused dispute costs it nothing, as a release pays the same fee (release-fee) and its sweep pays withdrawTo"
  claims: "46da5c7049e0c8268f0535826f3df010cc5151224481ecbca7b159ad1bbe2555"
related: []
---

## What happens

Only the arbitrator can settle a disputed trade, and only on its buyer's or seller's signature. A party with real code cannot vouch in that call, so it needs the other party's signature. Else the trade ends by a release, a cancel, or the owner's sweep after a delay it sets, 180 days now.

## Evidence

- [resolveDispute](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) can be sent only by the arbitrator, and reverts unless the recovered signer is the trade's buyer or seller.
- [claimStuck](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) lets the owner send a trade's money to its withdrawal address after a delay the owner sets, 180 days at the block.

## Reviewer notes

### Mechanism

resolveDispute (ERC20EscrowV2.sol 320-363) reverts unless the arbitrator sends it (333). It recovers one signature over the trade and a deadline (340) and requires the buyer or the seller (341), then pays as the arbitrator chooses. With real code at a party's account the recovery is empty, and that party cannot ask for arbitration. It does not send the call: the arbitrator, a set party, does, and a refused call costs it nothing (below), so nothing makes it call the party's wallet first: no-vouch, under the owner's sender rule of 2026-12-23. Either party's signature is enough, so the path is lost when both have real code, or when the party without code refuses to sign.

The other ways out: the seller releases (227) and the buyer cancels (240) by a direct call, each in the other party's favour. The owner sweeps a trade to withdrawTo with claimStuck (372-391) after stuckDelaySeconds. The owner sets that delay with no limit (433-435), so it can sweep at once or never. It can also pause release and cancel (442); settlement is not paused at the block.

What the sender earns: a dispute settled for the buyer credits the trade's fee to the operator (354), and the owner withdraws the fees (365). Owner and arbitrator are the same account, 0x8e466cdd, so the sender does earn on that outcome; it earns nothing when the seller wins. A refused dispute loses it nothing: a seller's release pays the same fee (536-537), and its own sweep pays the whole trade to withdrawTo.

Use: disputes are settled this way today; the one replayed is of block 26,437,049.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: covered by the sender rule (the owner, 2026-12-23): the arbitrator, a set party, sends the dispute signature and loses nothing by a refused call; a seller's release pays the same fee, and the owner's sweep pays the trade to withdrawTo.
- Ruled out: funds locked: the owner, who is also the arbitrator, can lower the delay and sweep the trade to withdrawTo at any time (372-391, 433-435).
- Ruled out: an ERC-1271 path: recovery is ECDSA only (line 513).
- The relayed release and cancel (relay) stay covered, on their own card: relay has no sender check, so the party can send it itself.
- The relayer signatures checked when a trade is created are a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact stays liveness (#4311).
- 2026-12-23: kept no-vouch under the owner's sender rule (#4933, #4935): the arbitrator, a set party, sends the dispute call and loses nothing when it fails.
