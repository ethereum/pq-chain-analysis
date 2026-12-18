---
id: localethereumescrows-09678741-signed-shortcut-lost
format: 2
title: "LocalEthereum ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "f056f8df8e8f591eb91da3e22c9c4af3d4be0de31344f7818d1ae2e5dd2ea703"
related: []
---

## What happens

Release and cancel stay open as direct calls. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [relay](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) recovers the signer with ECDSA and acts only when it is the trade's buyer or seller.
- [release, buyerCancel and sellerCancel](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) do the same acts when the seller or buyer calls them directly.

## Reviewer notes

### Mechanism

Release and cancel stay open as direct calls. every release or cancel pays the trader with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
