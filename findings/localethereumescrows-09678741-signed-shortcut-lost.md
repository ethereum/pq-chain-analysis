---
id: localethereumescrows-09678741-signed-shortcut-lost
format: 2
title: Escrow traders who take real code lose relayed calls and maybe payouts
status: confirmed
severity: INFORMATIONAL
justification: A trader with real code loses only the relayed calls; every payout is a 2,300-gas transfer its code
  may refuse.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  name: LocalEthereumEscrows
  project: localethereum
  label: LocalEthereum 2
  code: verified
  code_url: https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code
  copies: 2
  family: afcdcf8075a5ec2aba20a474929c3d82
  upgradeable: 'no'
  admin: '0x73d599aee68c8c30e07b4c07588d628c64c7afca'
value:
  usd: 8761
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Finish open trades before migrating, or keep account code that accepts a 2,300-gas ETH transfer; then use
  direct calls.
evidence_level: source
checks:
- id: recover
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 64
  has: return ecrecover(_hash, _v, _r, _s);
  says: the relayed signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match-buyer
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 322
  has: if (_relayedSender == _buyer) {
  says: buyer actions run only when the recovered address is the trade's buyer
  for:
  - evidence-1
  - justification
  - what
- id: match-seller
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 328
  has: '} else if (_relayedSender == _seller) {'
  says: seller actions run only when the recovered address is the trade's seller
  for:
  - evidence-1
  - justification
  - what
- id: relay-release
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 298
  - 300
  has: return relay(_tradeID, _seller, _buyer, _value, _fee, _maximumGasPrice, _v, _r, _s, ACTION_RELEASE, 0);
  says: relayRelease is an external function anyone can call with the seller's signature
  for:
  - what
- id: direct-release
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 271
  - 274
  has: require(msg.sender == _seller);
  says: release pays the buyer when the seller calls it directly
  for:
  - action
  - evidence-2
  - what
- id: direct-disable
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 275
  - 278
  has: require(msg.sender == _buyer);
  says: disableSellerCancel works when the buyer calls it directly
  for:
  - notes
- id: direct-buyer-cancel
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 279
  - 282
  has: return doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: buyerCancel returns the ETH to the seller when the buyer calls it directly
  for:
  - action
  - evidence-2
  - what
- id: direct-seller-cancel
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 283
  - 286
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: sellerCancel works when the seller calls it directly
  for:
  - action
  - evidence-2
  - what
- id: direct-request
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 287
  - 290
  has: return doSellerRequestCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: sellerRequestCancel works when the seller calls it directly
  for:
  - notes
- id: project
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 9
  has: localethereum staff
  says: the verified source names localethereum as the team behind the contract
  for:
  - project
  - what
- id: deposit
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 113
  has: require(msg.value == _value && msg.value > 0);
  says: a trade's ETH is deposited into the escrow when it is created
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  is: '4854955895280000000'
  says: the escrow holds about 4.85 ETH at the block
  for:
  - what
  - whose
- id: fees
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: feesAvailableForWithdraw()(uint256)
  is: '1495895280000000'
  says: about 0.0015 ETH of it is fees the operator can withdraw; the rest is not fees
  for:
  - whose
- id: gas
  bytecode: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  has: 61646e5a03f1
  says: the recovery call gets all remaining gas minus 25,710, not a fixed amount
  for:
  - notes
- id: pay-transfer
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 375
  has: _to.transfer(_value - _totalFees);
  says: every release or cancel pays the trader with a 2,300-gas transfer
  for:
  - action
  - justification
  - what
- id: dispute-transfer
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 267
  - 268
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a resolved dispute pays both parties with 2,300-gas transfers
  for:
  - notes
- id: dispute-sig
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 254
  - 255
  has: require(_signature == _buyer || _signature == _seller);
  says: the arbitrator resolves a dispute only with the buyer's or seller's ECDSA signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09678741, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification: the direct call is not kept unconditionally: every payout to buyer or seller
    is a 2,300-gas transfer (line 375, 267-268), so it reverts for account code that needs more gas to receive ETH;
    impact: with transfer as the only exit for a trader''s escrowed ETH and no other path, the notice''s impact
    should be funds-locked, not liveness; what-3/action: resolveDispute needs an ECDSA dispute signature from buyer
    or seller with no direct alternative; the card should say a party with  (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LocalEthereum escrow (verified): relayed release and cancel rest on the trader''s plain ecrecover
    signature (line 64), and the same acts work by direct call (lines 271-290). PQ-19, INFORMATIONAL. Corrections
    from the refuter: every payout to a trader is a 2,300-gas transfer (lines 267-268, 375), so a trader whose new
    code needs more gas to receive cannot get its escrowed ETH out: impact funds-locked. The card check then rejected
    the first version as a duplicate, because it also claimed the dispute path, which the own-signature-only-exit
    card covers; the reader removed every dispute claim from the title, justification and What happens, and the
    card check accepted it.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay (lines 308-339) acts only when ecrecover (line 64) gives _buyer or _seller; direct twins at lines 271-290 do the same acts; payouts use transfer (lines 375, 267-268)"
  claims: "fb53e979628105a588c4c2d3024cdcc44ce63c9bc7c53a99cb8bf6a2405612bc"
related: []
---

## What happens

LocalEthereum's escrow holds ETH for peer-to-peer trades. Traders release or cancel a trade by a relayed signed message or by a direct call. A trader with real code loses the signed ways. Every payout is a 2,300-gas transfer, which its code may refuse.

## Evidence

- [relay](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) recovers the signer with ECDSA and acts only when it is the trade's buyer or seller.
- [release, buyerCancel and sellerCancel](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) do the same acts when the seller or buyer calls them directly.

## Reviewer notes

### Mechanism

relayRelease, relayBuyerCancel, relaySellerCancel, relaySellerCannotCancel and relaySellerRequestCancel (lines 292-306) and batchRelay (lines 342-363) call relay (lines 308-339), which takes the signer from getRelayedSender: ecrecover over keccak256(tradeID, action, maximumGasPrice) (line 64). Buyer actions run when the signer equals _buyer (line 322), seller actions when it equals _seller (line 328); otherwise nothing happens. Each relayed act has a direct twin gated on msg.sender: release and sellerCancel/sellerRequestCancel by the seller, buyerCancel and disableSellerCancel by the buyer (lines 271-290). Anyone may submit a relay; the relayer only gets its gas charged to the trade. Under EIP-8151 a party with real code recovers nothing, so the relayed call returns false; the direct call still works. The contract holds 4.854955895 ETH at the block, of which 0.001495895 ETH is fees owed to the operator (feesAvailableForWithdraw); ETH enters only through createEscrow with msg.value equal to the trade value (line 113).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call gets all gas left minus 25,710 (GAS - 0x646e before CALL), not a constant.
- Ruled out: a direct path missing for a relayed act: all five relayed actions have direct functions gated on msg.sender (lines 271-290).
- Ruled out: the dispute path is a separate issue: resolveDispute (lines 239-269) is callable only by the arbitrator and needs a dispute signature of the buyer or the seller (lines 254-255), with no direct alternative; a party with real code cannot supply it. That belongs to its own notice, not this card.
- Ruled out: the relayer key in createEscrow (line 111) is a stored key the owner multisig can replace with setRelayer (lines 403-409); that is a separate rotate-before-migrating notice, not this card.
- Ruled out: the other address running this code is not described here; this card covers this address only.
- Ruled out: Disputes: raising one needs the trader's own signature, which is a separate card on this address (own-signature-only exit); this card does not cover it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
