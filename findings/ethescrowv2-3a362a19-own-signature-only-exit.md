---
id: ethescrowv2-3a362a19-own-signature-only-exit
format: 2
title: ETH escrow parties with real code cannot sign for arbitration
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
  address: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  name: ETHEscrowV2
  code: verified
  code_url: https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e466cdd9508103c12731e9243e2926a829033c9'
value:
  usd: 46205
  whose: mixed
  basis: held
activity:
  txs_90d: 25230
impact: liveness
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, or have disputes settled, before moving their accounts to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: every signature here is recovered with ECDSA only, with no ERC-1271 path
  line: 475
  for:
  - evidence-1
  - what
- id: release-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (msg.sender != seller) revert NotSeller();
  says: the seller releases a trade by calling release itself
  lines:
  - 188
  - 198
  for:
  - action
  - what
- id: cancel-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (msg.sender != buyer) revert NotBuyer();
  says: the buyer cancels a trade by calling buyerCancel itself
  lines:
  - 200
  - 210
  for:
  - action
  - what
- id: pay-buyer
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: Address.sendValue(buyer, escrowed - feeAmt);
  says: a release pays the buyer with all remaining gas, not a 2,300-gas transfer
  line: 499
  for:
  - notes
- id: pay-seller
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: Address.sendValue(seller, escrowed);
  says: a cancel pays the seller with all remaining gas
  line: 518
  for:
  - notes
- id: noeoa
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (a.seller.code.length != 0 || a.buyer.code.length != 0) revert NotEOA();
  says: a trade opens only while both parties' accounts have no code at all
  line: 171
  for:
  - notes
- id: reserved
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: reserved()(uint256)
  is: '12933625820000000000'
  says: 12.93 ETH sits in open trades (the parties' money)
  for:
  - whose
- id: fees
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: feesAvailableForWithdraw()(uint256)
  is: '12671170460000000000'
  says: 12.67 ETH is accrued fees (the operator's money)
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  is: '25604796280000000000'
  says: the escrow holds 25.60 ETH, open trades plus fees
  for:
  - whose
- id: paused
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: pauseSettlement()(bool)
  is: 'false'
  says: settlement is not paused at the block
  for:
  - notes
- id: arb
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (msg.sender != arbitrator) revert NotArbitrator();
  says: only the arbitrator resolves a dispute
  line: 297
  for:
  - what
  - evidence-1
  - justification
- id: dispute-sig
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (signer != buyer && signer != seller) revert InvalidDisputeSigner();
  says: a dispute resolves only with a signature that recovers to the buyer or the seller
  line: 305
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stuck
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (block.timestamp < e.fundedAt + stuckDelaySeconds) revert StuckNotReady();
  says: the owner's claimStuck moves a trade's ETH to withdrawTo once stuckDelaySeconds have passed since funding
  lines:
  - 342
  - 352
  for:
  - evidence-2
  - justification
  - what
- id: stuck-to
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: Address.sendValue(payable(withdrawTo), amt);
  says: claimStuck pays the operator's withdrawTo address, not a party
  line: 352
  for:
  - evidence-2
  - what
- id: delay
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: stuckDelaySeconds()(uint256)
  is: '15552000'
  says: the sweep delay is 180 days at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: owner()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the owner, who can call claimStuck
  for:
  - evidence-2
- id: owner-code
  code: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  min: 22647
  says: 'the owner key is live: it has sent 22,647 transactions'
  for:
  - evidence-2
  - justification
  - what
- id: withdrawto
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: withdrawTo()(address)
  is: '0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5'
  says: the sweep goes to this operator address
  for:
  - evidence-2
- id: delay-setter
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 395
  - 396
  has: stuckDelaySeconds = s_;
  says: the owner sets the sweep delay
  for:
  - evidence-2
  - what
- id: withdrawto-setter
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 382
  - 384
  has: withdrawTo = a;
  says: the owner sets the sweep's destination
  for:
  - evidence-2
- id: arbitrator
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: arbitrator()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the arbitrator is the same account as the owner
  for:
  - notes
- id: signed-sender
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  data: '0xbf6331e9ae1b7a5fec8d43da95f5a5811e7f23ae00000000000000000000000000000000000000000000000000000000ea877a08dff750c6d9f7fff9d458375f281b945a00000000000000000000000010f9e62b279f764777ddacabf217266a73c0b02800000000000000000000000000000000000000000000000000550e70a5ba94000000000000000000000000000000000000000000000000000000d7962cff60000000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c40f32754a1142b3c01002a72a37847605181f31fb9c168e702fd5f19d99cef89246b0e6ea75a27cf3346f3d38576e71473df841041ee159cb4dbb7f549de1260'
  from: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  at: 26437891
  is: 0x
  says: a recent dispute settled on a party's signature, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  data: '0xbf6331e9ae1b7a5fec8d43da95f5a5811e7f23ae00000000000000000000000000000000000000000000000000000000ea877a08dff750c6d9f7fff9d458375f281b945a00000000000000000000000010f9e62b279f764777ddacabf217266a73c0b02800000000000000000000000000000000000000000000000000550e70a5ba94000000000000000000000000000000000000000000000000000000d7962cff60000000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c40f32754a1142b3c01002a72a37847605181f31fb9c168e702fd5f19d99cef89246b0e6ea75a27cf3346f3d38576e71473df841041ee159cb4dbb7f549de1260'
  from: '0x000000000000000000000000000000000000beef'
  at: 26437891
  reverts_with: '0x667f86ef'
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0x34e6fa77b3850be07f6a71491781750c6a792c81c1ef5a51e29e02a91aa1b117'
  to: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  ok: true
  says: a recent dispute settled on a party's signature on chain
  for:
  - notes
- id: fee-dispute
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 318
  has: feesAvailableForWithdraw += feeAmt;
  says: a dispute settled for the buyer credits the trade's fee to the operator
  for:
  - notes
- id: fee-owner
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 329
  has: external onlyOwner nonReentrant
  says: the owner, the same account as the arbitrator, withdraws those fees
  for:
  - notes
- id: pause-setter
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 404
  has: function setPauseSettlement(bool p) external onlyOwner
  says: the owner can pause release and cancel
  for:
  - notes
- id: release-fee
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: ETHEscrowV2.sol
  line: 498
  has: feesAvailableForWithdraw += feeAmt;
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
- who: r-3a362a19, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-2: the 180 days is the owner''s setting (constructor value, setStuckDelaySeconds
    onlyOwner, unbounded) and withdrawTo is owner-set too; the card should say the live owner can sweep a stuck
    trade at once to any address, the party included (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthEscrowV2: the arbitrator settles a dispute only with the buyer''s or seller''s ECDSA signature;
    a party with real code then needs the other party''s signature, or the live owner''s sweep after a delay it
    sets (180 days at the block) to an address it sets: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-16. The refuter''s
    objection (the delay and the destination are the owner''s settings) was applied by the reader with checks, and
    the card passed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the arbitrator sends the dispute signature; it passes from it and reverts from another account. Release, cancel and the owner's sweep remain. Checks and header facts re-ran ok."
  claims: "2b5edf34bc8a945acb8f1c71094e0cc6e78a1600c4394b27f8ab71aa67ad7caf"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the arbitrator sends resolveDispute (arbitrator check); a refused dispute costs it nothing, as a release pays the same fee (release-fee) and its sweep pays withdrawTo"
  claims: "cdc96eaa7d67cda3e28b639a20644460634c3bb5e75408fbadfc3aef8a94df7a"
related: []
---

## What happens

Only the arbitrator can settle a disputed trade, and only on its buyer's or seller's signature. A party with real code cannot vouch in that call, so it needs the other party's signature. Else the trade ends by a release, a cancel, or the owner's sweep after a delay it sets, 180 days now.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) can be sent only by the arbitrator, and reverts unless the recovered signer is the trade's buyer or seller.
- [claimStuck](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) lets the owner send a trade's money to its withdrawal address after a delay the owner sets, 180 days at the block.

## Reviewer notes

### Mechanism

resolveDispute (ETHEscrowV2.sol 285-327) reverts unless the arbitrator sends it (297). It recovers one signature over the trade and a deadline (304) and requires the buyer or the seller (305), then pays as the arbitrator chooses. With real code at a party's account the recovery is empty, and that party cannot ask for arbitration. It does not send the call: the arbitrator, a set party, does, and a refused call costs it nothing (below), so nothing makes it call the party's wallet first: no-vouch, under the owner's sender rule of 2026-12-23. Either party's signature is enough, so the path is lost when both have real code, or when the party without code refuses to sign.

The other ways out: the seller releases (188-198) and the buyer cancels (200-210) by a direct call, each in the other party's favour. The owner sweeps a trade to withdrawTo with claimStuck (336-354) after stuckDelaySeconds. The owner sets that delay with no limit (395-396), so it can sweep at once or never. It can also pause release and cancel (404); settlement is not paused at the block.

What the sender earns: a dispute settled for the buyer credits the trade's fee to the operator (318), and the owner withdraws the fees (329). Owner and arbitrator are the same account, 0x8e466cdd, so the sender does earn on that outcome; it earns nothing when the seller wins. A refused dispute loses it nothing: a seller's release pays the same fee (498), and its own sweep pays the whole trade to withdrawTo.

Use: disputes are settled this way today; the one replayed is of block 26,437,892.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: covered by the sender rule (the owner, 2026-12-23): the arbitrator, a set party, sends the dispute signature and loses nothing by a refused call; a seller's release pays the same fee, and the owner's sweep pays the trade to withdrawTo.
- Ruled out: funds locked: the owner, who is also the arbitrator, can lower the delay and sweep the trade to withdrawTo at any time (336-354, 395-396).
- Ruled out: an ERC-1271 path: recovery is ECDSA only (line 475).
- The relayed release and cancel (relay) stay covered, on their own card: relay has no sender check, so the party can send it itself.
- The relayer signatures checked when a trade is created are a separate card.
- Ruled out: new trades with a party that has any code already revert today (line 171): only parties who take real code after funding are affected.
- Ruled out: a 2,300-gas exit: all payouts use Address.sendValue, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact stays liveness (#4311).
- 2026-12-23: kept no-vouch under the owner's sender rule (#4933, #4935): the arbitrator, a set party, sends the dispute call and loses nothing when it fails.
