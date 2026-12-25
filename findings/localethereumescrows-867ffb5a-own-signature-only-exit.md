---
id: localethereumescrows-867ffb5a-own-signature-only-exit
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
  address: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  name: LocalEthereumEscrows
  project: localethereum
  label: LocalEthereum 1
  code: verified
  code_url: https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code
  copies: 2
  family: 583c5a3723df423540d14111dee85852
  upgradeable: 'no'
  admin: '0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e'
value:
  usd: 11923
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, by release or cancel, before moving their accounts to real code.
evidence_level: source
checks:
- id: resolve-arbitrator
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 160
  has: ) external onlyArbitrator {
  says: resolveDispute can be called only by the arbitrator
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: resolve-hash
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  lines:
  - 161
  - 164
  has: INSTRUCTION_RESOLVE
  says: the permission signs only the trade id and the resolve instruction
  for:
  - notes
- id: resolve-recover
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 161
  has: address _signature = recoverAddress(keccak256(abi.encodePacked(
  says: resolveDispute recovers the signer of the permission
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: resolve-party
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 165
  has: require(_signature == _buyer || _signature == _seller, "Must be buyer or seller");
  says: the recovered signer must be the trade's buyer or seller
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: ecrecover
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 717
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: recoverAddress is a plain ecrecover, with no ERC-1271 fallback
  for:
  - justification
  - what
  - notes
- id: direct-release
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  lines:
  - 199
  - 200
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller can release the escrow to the buyer by a direct call
  for:
  - action
  - what
  - notes
- id: direct-buyer-cancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  lines:
  - 235
  - 236
  has: return doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the buyer can cancel by a direct call, returning the ether to the seller
  for:
  - action
  - what
  - notes
- id: direct-seller-cancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  lines:
  - 253
  - 254
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the seller can cancel by a direct call when the payment window allows it
  for:
  - what
  - notes
- id: deposit
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 130
  has: require(msg.value == _value && msg.value > 0, "Incorrect ether sent");
  says: each escrow is funded with the trade's ether when it is created
  for:
  - whose
- id: fees-cap
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 325
  has: require(_amount <= feesAvailableForWithdraw, "Amount is higher than amount available");
  says: the owner can withdraw ether only up to the collected fees
  for:
  - evidence-2
  - notes
- id: fees
  call: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  fn: feesAvailableForWithdraw()(uint256)
  is: 2922583526635070226
  says: 2.92 ETH of the balance are fees the owner can withdraw
  for:
  - evidence-2
  - whose
  - notes
- id: owner
  call: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  fn: owner()(address)
  is: '0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e'
  says: the owner at the block
  for:
  - evidence-2
- id: arb-gate
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 79
  has: require(msg.sender == arbitrator, "Must be arbitrator");
  says: onlyArbitrator admits only the stored arbitrator as the sender
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: dispute-pay
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  lines:
  - 180
  - 182
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a ruling pays the parties with 2,300-gas transfers the arbitrator sends
  for:
  - notes
- id: author
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 10
  has: /// @author localethereum.com
  says: the verified source names localethereum.com as its author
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
  call: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator is 0xa38f..., a set party distinct from the owner who takes fees
  for:
  - what
  - justification

- id: fees-owner
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 323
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
- who: r-867ffb5a, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Author and refuter agree; sheet read by Claude. LocalEthereumEscrows: resolveDispute needs the buyer''s
    or seller''s ECDSA signature; release and cancel are direct; the owner can take only capped fees. INFORMATIONAL.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator (lines 79, 160) and needs a buyer or seller ecrecover (165, 717); direct release and cancels stay; fees 2.92 ETH read on the node"
  claims: "614a675e2630b4d40c5c4782fc62e953571be85f6c59335bcd6685653bcccc65"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the arbitrator (0xa38f) sends resolveDispute; collected fees go to the owner (0x47d7), not the arbitrator, so the arbitrator is a set party that earns nothing and no-vouch stays"
  claims: "e5661ae61f161d96c5526e629f91e309b14935da18110acb83f1a68141c2726a"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "e5661ae61f161d96c5526e629f91e309b14935da18110acb83f1a68141c2726a"
related: []
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends it. The arbitrator is a set party and earns nothing by the call. A party with real code could vouch only if that transaction called its wallet first; release and cancel stay open.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) runs only for the arbitrator and requires the recovered signer to be the trade's buyer or seller.
- The [owner](https://etherscan.io/address/0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e) can withdraw only collected fees, 2.92 ETH at this block, not escrowed ether.

## Reviewer notes

### Mechanism

resolveDispute (lines 150-183) is onlyArbitrator (lines 79, 160). It recovers a signature over (tradeID, INSTRUCTION_RESOLVE) with recoverAddress, a plain ecrecover (line 717), requires it to be the trade's buyer or seller (line 165), and pays the parties by 2,300-gas transfers (lines 180, 182). Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction. The sender is always the arbitrator, a set party that earns nothing by resolveDispute: collected fees go to the owner (check fees-owner), and the arbitrator is a different address (check arb-owner). The arbitrator loses nothing if the check fails, so the party cannot count on a vouch and no-vouch stays under the owner's sender ruling; warming does not help because the recovery fails on the missing vouch. The parties keep their direct calls: release by the seller (lines 199-200), buyerCancel by the buyer (235-236) and sellerCancel by the seller (253-254). The owner can withdraw ether only up to the collected fees (line 325), 2.92 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the party sending the ruling itself: resolveDispute admits only the arbitrator (lines 79, 160).
- Ruled out: an ERC-1271 path for a party with code: recoverAddress is a plain ecrecover (line 717).
- Ruled out: an owner rescue of escrowed ether: withdrawFees is capped by the collected fees (line 325).
- The 2,300-gas payout of a ruling (lines 180, 182) is a second lock for a receiver whose code cannot take the stipend; it is not rated here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept in findings/ with unfixed: no-vouch under the lead's ruling: only the arbitrator sends resolveDispute, so the signing party cannot vouch.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the arbitrator sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

