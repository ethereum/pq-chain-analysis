---
id: localcryptosethescrows-ede26ccc-signed-shortcut-lost
format: 2
title: "LocalCryptos ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: recover
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 744
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: every signature is recovered with ecrecover only, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: relay-buyer
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 453
  has: if (_relayedSender == _buyer) {
  says: a relayed instruction acts for the buyer only when the recovered signer is the buyer
  for:
  - evidence-1
  - justification
  - what
- id: relay-seller
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 462
  has: '} else if (_relayedSender == _seller) {'
  says: a relayed instruction acts for the seller only when the recovered signer is the seller
  for:
  - evidence-1
  - justification
  - what
- id: direct-release
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 218
  - 219
  has: return doRelease(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the seller can release directly, with no signature
  for:
  - action
  - evidence-2
  - what
- id: direct-disable
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 236
  - 237
  has: return doDisableSellerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the buyer can mark the trade paid directly
  for:
  - what
- id: direct-buyercancel
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 254
  - 255
  has: return doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the buyer can cancel directly
  for:
  - action
  - evidence-2
  - what
- id: direct-sellercancel
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 272
  - 273
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the seller can cancel directly
  for:
  - action
  - evidence-2
  - what
- id: direct-request
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 290
  - 291
  has: return doSellerRequestCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the seller can request a cancel directly
  for:
  - what
- id: payable
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 132
  has: ) payable external {
  says: createEscrow is the payable entry that funds trades
  for:
  - whose
- id: fees
  call: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: none of the ETH held is fees the owner can withdraw
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  is: '3418968700000000000'
  says: the escrow holds 3.4189687 ETH
  for:
  - whose
- id: team
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 27
  has: /// @author LocalCryptos
  says: the verified source names LocalCryptos as its author
  for:
  - project
- id: payout-transfer
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 503
  has: payable(_to).transfer(_value - _totalFees);
  says: release and cancel pay out with a 2,300-gas transfer
  for: [action, justification, what, notes]
- id: no-1271
  bytecode: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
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
- who: r-ede26ccc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2/justification: resolveDispute needs a buyer or seller ECDSA consent and has no
    direct call; a migrated trader cannot bring a dispute to the arbitrator; direct-path: once the buyer marks a
    trade paid, a seller with code cannot cancel, and its ETH stays locked unless the buyer releases or cancels;
    action/impact: tell traders to settle disputes or hand over a signed resolve consent before migrating, and to
    keep an account that accepts 2,300-gas transfers (every payout uses transfer);  (the card was edited after this
    answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). LocalCryptos'' ETH escrow lets a buyer or seller
    act through a relayed ECDSA instruction or by calling it directly, with no ERC-1271 path. Corrections by the
    reader, on the refuter''s objections: every payout (release, cancel) is a 2,300-gas transfer, so impact liveness
    to funds-locked, as on the LocalEthereum card; title, justification, action and What happens rewritten, with
    the refuter''s payout-transfer and no-1271 checks. The refuter''s dispute objection belongs to the own-signature-only-exit
    card already filed for this address, so it is noted in ruled-out and not added here.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay (lines 432-476) acts only when ecrecover of the instruction (line 744) is the buyer or seller; release, buyerCancel, sellerCancel and the rest check msg.sender directly (218-291); payouts use transfer"
  claims: "85f7e31a75eebae84a6ae36b214b536c28a80eec3051f8635d09a93ef3cbe515"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "2b361b81bff7246b6b4dfb145a8c901bc4af9740fac67ace9d417c06eb9e4b21"
related: []
---

## What happens

The direct trade actions remain open. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [relay](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) recovers the signer of each instruction with ECDSA and acts only when it is the trade's buyer or seller.
- [release, buyerCancel and sellerCancel](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) do the same acts when the seller or buyer calls them directly.

## Reviewer notes

### Mechanism

The direct trade actions remain open. release and cancel pay out with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
