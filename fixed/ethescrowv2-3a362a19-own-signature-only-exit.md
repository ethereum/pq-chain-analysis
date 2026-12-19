---
id: ethescrowv2-3a362a19-own-signature-only-exit
format: 2
title: ETHEscrowV2 parties whose accounts take real code cannot sign for arbitration
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a party moves its own account to real code; the other party or the owner's sweep still
  acts.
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
action: Tell buyers and sellers to settle open trades, or sign any dispute, before moving their accounts to real
  code.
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
related: []
---

## What happens

The arbitrator settles a disputed trade only with an ECDSA signature of its buyer or seller. A party whose account takes real code cannot sign; it then needs the other party's signature, or the owner's sweep after a delay the owner sets (180 days at the block).

## Evidence

- [resolveDispute](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) requires the recovered signer to be the buyer or the seller; recovery is ECDSA only.
- [claimStuck](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) lets the live owner send a trade's ETH to an address it sets, after a delay it sets.

## Reviewer notes

### Mechanism

resolveDispute (lines 285-327) is callable only by the arbitrator; it recovers a signature over the trade hash and deadline with ECDSA (_recoverInner, line 475) and requires the signer to be the buyer or the seller (line 305), then pays the buyer, the seller or withdrawTo as the arbitrator chooses. A party whose account takes real code no longer recovers, so it cannot ask for arbitration itself; either party's signature is enough, so this path locks only when both parties have real code, or when the party with code is the one that wants arbitration and the other refuses. The owner's claimStuck (lines 336-354) then sends the trade's ETH to withdrawTo after stuckDelaySeconds (180 days at the block), with no party signature; release and buyerCancel stay open by direct call and pay with all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a party with code: _recoverInner uses ECDSA.recover only (line 475).
- Ruled out: funds locked for good: the owner, a live account without code, can sweep a stuck trade with claimStuck after 180 days.
- Ruled out: a 2,300-gas exit: all payouts use Address.sendValue, which forwards all gas (lines 319-323, 499, 518).
- Ruled out: the relayed release and cancel are a separate finding (signed shortcut); the relayer signer keys checked at createEscrow are a separate card, and the dossier's replay 0xae0b8789 is a createEscrow signed by relayer signer 0x8e466cdd, so it is not cited here.
- Ruled out: new trades with a party that has any code, an EIP-7702 delegation included, already revert today (line 171): only parties who take real code after funding are affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
