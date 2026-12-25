---
id: localcryptosethescrows-ede26ccc-own-signature-only-exit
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
  address: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  name: LocalCryptosETHEscrows
  project: localcryptos
  code: verified
  code_url: https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e'
value:
  usd: 6170
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, by release or cancel, before moving their accounts to real code.
evidence_level: source
checks:
- id: resolve
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: require(_signature == _buyer || _signature == _seller, "Must be buyer or seller");
  says: resolveDispute goes on only if the recovered signer is the trade's buyer or seller
  line: 184
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: resolve-arb
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: ) external onlyArbitrator {
  says: only the arbitrator can call resolveDispute
  line: 179
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: recover
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover alone, with no ERC-1271 path
  line: 744
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: paid
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: escrows[_tradeHash].sellerCanCancelAfter = 0;
  says: marking a trade paid sets sellerCanCancelAfter to 0
  line: 560
  for:
  - notes
- id: no-cancel
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: if(_escrow.sellerCanCancelAfter <= 1 || _escrow.sellerCanCancelAfter > block.timestamp) {
  says: the seller cannot cancel a trade whose sellerCanCancelAfter is 0
  line: 625
  for:
  - notes
- id: release-direct
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller can release by calling directly, without a signature
  line: 218
  for:
  - action
  - what
  - notes
- id: buyer-cancel-direct
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer can cancel by calling directly, without a signature
  line: 254
  for:
  - action
  - what
  - notes
- id: owner-fees
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: require(_amount <= feesAvailableForWithdraw, "Amount is higher than amount available");
  says: the owner can withdraw ETH only up to the recorded fees
  line: 344
  for:
  - notes
- id: payable
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  has: ) payable external {
  says: createEscrow is the only payable function; escrowed ETH comes from sellers' deposits
  line: 132
  for:
  - whose
- id: fees-zero
  call: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: no ETH held is recorded as collected fees
  for:
  - whose
  - notes
- id: arbitrator
  call: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator is set
  for:
  - notes
- id: arbitrator-eoa
  code: '0xa38f728c9431a4248753c63423518faf4de63e18'
  is: empty
  says: the arbitrator is a key-held account with no code
  for:
  - notes
- id: resolve-msg
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 180
  - 183
  has: INSTRUCTION_RESOLVE
  says: the dispute signature is recovered inside resolveDispute, when the arbitrator submits it
  for:
  - notes
- id: no-reset
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 666
  has: if(_escrow.sellerCanCancelAfter != 1) {
  says: a seller's cancel request cannot reopen cancelling once a trade is marked paid
  for:
  - notes
- id: release-to-buyer
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 534
  has: transferMinusFees(_buyer, _value, _gasFees, _fee);
  says: a release pays the escrowed ETH to the buyer
  for:
  - notes
- id: cancel-to-seller
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 598
  has: transferMinusFees(_seller, _value, _gasFees, 0);
  says: a buyer's cancel pays the escrowed ETH back to the seller
  for:
  - notes
- id: arb-gate
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 98
  has: require(msg.sender == arbitrator, "Must be arbitrator");
  says: onlyArbitrator admits only the stored arbitrator as the sender
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: dispute-pay
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 198
  - 201
  has: payable(_buyer).transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a ruling pays the parties with 2,300-gas transfers the arbitrator sends
  for:
  - notes
- id: author
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 27
  has: /// @author LocalCryptos
  says: the verified source names LocalCryptos as its author
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus
    3,100 cold or 200 warm
  for:
  - justification
  - what
  - notes
- id: arb-owner
  call: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator is 0xa38f..., a set party distinct from the owner who takes fees
  for:
  - what
  - justification

- id: owner-addr
  call: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: owner()(address)
  is: '0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e'
  says: the owner who takes collected fees is 0x47d7...
  for:
  - what
  - justification

- id: fees-owner
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 342
  has: function withdrawFees(address payable _to, uint256 _amount) onlyOwner external {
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
- who: r-ede26ccc, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sent back once (the action suggested pre-signing, which cannot help; the lock condition named the
    wrong party); the new card fixes both. A fresh refuter agrees on every part; sheet read by Claude. INFORMATIONAL
    (was HIGH). Stays a candidate (open escrows not read).'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator (lines 98, 179), the arbitrator has no code, and it needs a buyer or seller ecrecover (184, 744); release and buyerCancel stay direct"
  claims: "99a4332a26a68527eba0dce56656684e6e786d0e8da73d7fe8e223604553aeb6"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the arbitrator (0xa38f) sends resolveDispute; collected fees go to the owner (0x47d7), not the arbitrator, so the arbitrator is a set party that earns nothing and no-vouch stays"
  claims: "e482714b7995b7f98ef91b1eb57e49b3b1cd458f596f92da90a0a462bb943ac5"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "e482714b7995b7f98ef91b1eb57e49b3b1cd458f596f92da90a0a462bb943ac5"
related: []
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends it. The arbitrator is a set party and earns nothing by the call. A party with real code could vouch only if that transaction called its wallet first; release and cancel stay open.

## Evidence

- [resolveDispute](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) runs only for the arbitrator and goes on only if the recovered signer is the trade's buyer or seller.

## Reviewer notes

### Mechanism

resolveDispute (lines 169-202) is onlyArbitrator (lines 98, 179). It recovers a signature over (tradeID, INSTRUCTION_RESOLVE) with a plain ecrecover (line 744) when the arbitrator submits it, requires it to be the buyer or the seller (line 184), and pays the parties by 2,300-gas transfers (lines 198-201). Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction, so a signature given in advance fails too. The sender is always the arbitrator, a set party that earns nothing by resolveDispute: collected fees go to the owner (check fees-owner), and the arbitrator is a different address (check arb-owner). The arbitrator loses nothing if the check fails, so the party cannot count on a vouch and no-vouch stays under the owner's sender ruling; warming does not help because the recovery fails on the missing vouch. The seller's release (line 218, paying the buyer, 534) and the buyer's cancel (254, paying the seller, 598) stay direct calls. Once the buyer marks paid (560), the seller cannot cancel (the no-cancel check) and a cancel request cannot reopen it (666). The owner can withdraw ETH only up to recorded fees, 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the party sending the ruling itself: resolveDispute admits only the arbitrator (lines 98, 179).
- Ruled out: an ERC-1271 path: recoverAddress is a plain ecrecover (line 744).
- Ruled out: an owner rescue of escrowed ETH: withdrawFees is capped by recorded fees, 0 at the block.
- The 2,300-gas payouts of a ruling (lines 198-201) are a second lock for a receiver whose code cannot take the stipend; it is not rated here.

### Questions

- Whether any escrow is still open at the block was not read: open trades are not enumerable without event logs. The contract holds 3.42 ETH with zero recorded fees and had no transactions in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept in findings/ with unfixed: no-vouch under the lead's ruling: only the arbitrator sends resolveDispute, so the signing party cannot vouch.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the arbitrator sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

