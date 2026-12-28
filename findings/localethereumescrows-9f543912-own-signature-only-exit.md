---
id: localethereumescrows-9f543912-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the arbitrator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code
  copies: 2
  family: 19f602bc04cb48b2419d43e914a8712d
  upgradeable: 'no'
  admin: '0x8456d17ef805e5b75db839275356973e757f5a3e'
value:
  usd: 290
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Settle open trades, for example by the seller's release, before moving a buyer or seller account to real code.
evidence_level: source
checks:
- id: resolve
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 718
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: party
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 166
  has: require(_signature == _buyer || _signature == _seller
  says: resolveDispute needs a signature by the buyer or the seller
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: arb
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 80
  has: require(msg.sender == arbitrator
  says: only the arbitrator resolves disputes
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: release
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 200
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller releases by direct call
  for:
  - action
  - what
  - notes
- id: markpaid
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 218
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer marks paid by direct call
  for:
  - what
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  is: '160458033904150176'
  says: the escrow holds 0.1605 ETH
  for:
  - evidence-2
  - what
  - whose
  - notes
- id: fees
  call: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  fn: feesAvailableForWithdraw()(uint256)
  is: '71453248795150176'
  says: 0.0715 ETH of it is the owner's fees; the rest belongs to trades
  for:
  - evidence-2
  - whose
  - notes
- id: xfer
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 480
  has: _to.transfer(_value - _totalFees);
  says: a release or cancel pays out with transfer, which forwards 2,300 gas
  for:
  - notes
- id: resolve-gate
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 161
  has: ) external onlyArbitrator {
  says: resolveDispute carries the onlyArbitrator modifier
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: dispute-pay
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 181
  - 183
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a ruling pays the parties with 2,300-gas transfers the arbitrator sends
  for:
  - notes
- id: buyer-cancel
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 235
  - 236
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer cancels by a direct call
  for:
  - action
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus
    3,100 cold or 200 warm
  for:
  - justification
  - what
  - notes
- id: arb-owner
  call: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  fn: arbitrator()(address)
  is: '0x47b6a8ef7990089d2ae56ec462e2d10217214f46'
  says: the arbitrator is 0x47b6..., a set party distinct from the owner who takes fees
  for:
  - what
  - justification

- id: owner-addr
  call: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  fn: owner()(address)
  is: '0x8456d17ef805e5b75db839275356973e757f5a3e'
  says: the owner who takes collected fees is 0x8456...
  for:
  - what
  - justification

- id: fees-owner
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 324
  has: function withdrawFees(address _to, uint256 _amount) onlyOwner external {
  says: collected fees are withdrawn only by the owner, so the arbitrator earns nothing
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9f543912, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: payouts are 2,300-gas .transfer; a party with real code may be unable to receive its
    release or cancel at all, so ''can still release or cancel'' should say it works only if its code accepts ETH
    within 2,300 gas (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalEthereumEscrows (0.1605 ETH, 0.0715 of it the owner''s fees): the arbitrator resolves a
    dispute only with the buyer''s or seller''s own ECDSA signature; release and cancel stay direct calls, but every
    payout is a 2,300-gas transfer. Re-rated HIGH to INFORMATIONAL, PQ-16. The refuter objected that a party with
    code may not receive a 2,300-gas transfer even from its own release; the reader corrected what-2 with a source
    check.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator (lines 80, 161) and needs a buyer or seller ecrecover (166, 718); release, mark-paid and buyerCancel stay direct; node reads pass"
  claims: "b9b69075b1e68f88af5e2bbd1cb5cac9818ffe3be86cbff9d84167505d0a9f82"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the arbitrator (0x47b6) sends resolveDispute; collected fees go to the owner (0x8456), not the arbitrator, so the arbitrator is a set party that earns nothing and no-vouch stays"
  claims: "7bcb1ce4988ab013518282f35cb1e7febd6c6826500cfff43edf1feb20da4c6e"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "7bcb1ce4988ab013518282f35cb1e7febd6c6826500cfff43edf1feb20da4c6e"
related: []
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends it. The arbitrator is a set party and earns nothing by the call. A party with real code could vouch only if that transaction called its wallet first; release and cancel stay open.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code) runs only for the arbitrator and requires the recovered signer to be the trade's buyer or seller.
- The [escrow](https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75) holds 0.1605 ETH, of which 0.0715 ETH is the owner's fees.

## Reviewer notes

### Mechanism

resolveDispute (lines 151-183) carries onlyArbitrator (lines 80, 161). It recovers a signature with a plain ecrecover (line 718), requires it to be the trade's buyer or seller (line 166), and pays the parties by 2,300-gas transfers (lines 181, 183). Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction. The sender is always the arbitrator, a set party that earns nothing by resolveDispute: collected fees go to the owner (check fees-owner), and the arbitrator is a different address (check arb-owner). The arbitrator loses nothing if the check fails, so the party cannot count on a vouch and no-vouch stays under the owner's sender ruling; warming does not help because the recovery fails on the missing vouch. The parties keep their direct calls: release by the seller (line 200), marking paid (line 218) and cancel (lines 235-236) by the buyer. The escrow holds 0.1605 ETH, of which 0.0715 ETH is the owner's fees.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the party sending the ruling itself: resolveDispute admits only the arbitrator (lines 80, 161).
- Ruled out: an ERC-1271 path for a party with code: the recovery is a plain ecrecover (line 718).
- The 2,300-gas payouts of a ruling (lines 181, 183) are a second lock for a receiver whose code cannot take the stipend; it is not rated here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept in findings/ with unfixed: no-vouch under the lead's ruling: only the arbitrator sends resolveDispute, so the signing party cannot vouch.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the arbitrator sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

