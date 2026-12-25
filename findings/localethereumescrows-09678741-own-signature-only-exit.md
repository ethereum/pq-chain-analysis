---
id: localethereumescrows-09678741-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the arbitrator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code
  copies: 2
  family: afcdcf8075a5ec2aba20a474929c3d82
  upgradeable: 'no'
  admin: '0x73d599aee68c8c30e07b4c07588d628c64c7afca'
value:
  usd: 8761
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers with open trades to finish them, by release or cancel, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: arbitrator-only
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 253
  has: ) external onlyArbitrator {
  says: only the arbitrator calls resolveDispute
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: dispute
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 254
  - 255
  has: require(_signature == _buyer || _signature == _seller);
  says: a dispute needs an ECDSA signature of the buyer or the seller
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: release
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 271
  - 273
  has: require(msg.sender == _seller);
  says: the seller releases by a direct call
  for:
  - action
  - what
  - notes
- id: buyer-cancel
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 279
  - 281
  has: require(msg.sender == _buyer);
  says: the buyer cancels by a direct call
  for:
  - action
  - what
  - notes
- id: no-1271
  bytecode: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  is: '4854955895280000000'
  says: the contract holds 4.85 ETH
  for:
  - evidence-2
  - what
  - whose
  - notes
- id: fees
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: feesAvailableForWithdraw()(uint256)
  is: '1495895280000000'
  says: only 0.0015 ETH of it is fees; the rest is escrowed for trades
  for:
  - evidence-2
  - what
  - whose
  - notes
- id: arbitrator
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator at the block
  for:
  - notes
- id: arbitrator-eoa
  code: '0xa38f728c9431a4248753c63423518faf4de63e18'
  is: empty
  says: the arbitrator's account has no code
  for:
  - notes
- id: arb-gate
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 50
  has: require(msg.sender == arbitrator);
  says: onlyArbitrator admits only the stored arbitrator as the sender
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: dispute-pay
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 267
  - 268
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a ruling pays the parties with 2,300-gas transfers the arbitrator sends
  for:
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
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator is 0xa38f..., a set party distinct from the owner who takes fees
  for:
  - what
  - justification

- id: owner-addr
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: owner()(address)
  is: '0x73d599aee68c8c30e07b4c07588d628c64c7afca'
  says: the owner who takes collected fees is 0x73d5...
  for:
  - what
  - justification

- id: fees-owner
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 378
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
- who: r-09678741, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalEthereumEscrows: a disputed trade is resolved by the arbitrator only on an ECDSA dispute
    request from the buyer or seller (no ERC-1271), so a party that moves to real code before signing one leaves
    its side of a disputed trade stuck; release and cancel stay direct calls. Re-rated HIGH to INFORMATIONAL, PQ-16.
    Candidate: which of its 4.85 ETH sits in open disputed trades needs logs. Refuter agreed with no objection.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator (lines 50, 253), the arbitrator has no code, and it needs a buyer or seller ecrecover (254-255); release and buyerCancel stay direct"
  claims: "cd5868ffd1c7bc728b1283b58fdcf3a36c32ce676b94c9152b4886d31ec86eb4"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the arbitrator (0xa38f) sends resolveDispute; collected fees go to the owner (0x73d5), not the arbitrator, so the arbitrator is a set party that earns nothing and no-vouch stays"
  claims: "2ad7b18ce0297361ea1368e6a867b959f6607eb6f4e11a6519f70feb38a4eb6b"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "2ad7b18ce0297361ea1368e6a867b959f6607eb6f4e11a6519f70feb38a4eb6b"
related: []
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends it. The arbitrator is a set party and earns nothing by the call. A party with real code could vouch only if that transaction called its wallet first; release and cancel stay open.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) runs only for the arbitrator and requires an ECDSA signature of the buyer or the seller.
- The [escrow](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d) holds 4.85 ETH, of which only 0.0015 ETH is fees.

## Reviewer notes

### Mechanism

resolveDispute (lines 239-269) is onlyArbitrator (lines 50, 253). It recovers a signature over (tradeID, ACTION_DISPUTE) with ecrecover and requires it to be the buyer or the seller (lines 254-255), then pays both parties by 2,300-gas transfers (lines 267-268). Neither isValidSignature selector is in the code. Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction. The sender is always the arbitrator, a set party that earns nothing by resolveDispute: collected fees go to the owner (check fees-owner), and the arbitrator is a different address (check arb-owner). The arbitrator loses nothing if the check fails, so the party cannot count on a vouch and no-vouch stays under the owner's sender ruling; warming does not help because the recovery fails on the missing vouch. The seller's release (lines 271-273) and the buyer's cancel (279-281) stay direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the party sending the ruling itself: resolveDispute admits only the arbitrator (lines 50, 253).
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: the other party's signature: either party's suffices, so the trade locks only when the other party also refuses to act or sign.
- The 2,300-gas payouts of a ruling (lines 267-268) are a second lock for a receiver whose code cannot take the stipend; it is not rated here.

### Questions

- Which trades are still open at block 26,438,999 (Created events not followed by Released, CancelledByBuyer, CancelledBySeller or DisputeResolved for the same trade hash)? That shows whose ETH the 4.85 ETH is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept in findings/ with unfixed: no-vouch under the lead's ruling: only the arbitrator sends resolveDispute, so the signing party cannot vouch.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the arbitrator sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

