---
id: localcryptosethescrows-ede26ccc-signed-shortcut-lost
format: 2
title: LocalCryptos traders lose relayed instructions and maybe payouts on real code
status: confirmed
severity: INFORMATIONAL
justification: A trader with real code loses the relayed path; the buyer's release payout is a 2,300-gas transfer
  the seller sends.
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
action: Finish open trades before migrating, or keep code that accepts a 2,300-gas ETH transfer; then call release
  or cancel directly.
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
  says: only the seller can call release, which pays the buyer; the buyer cannot send this payout itself
  for:
  - action
  - evidence-2
  - justification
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
  says: buyerCancel is called by the buyer and returns the ETH to the seller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sellercancel
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 272
  - 273
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: sellerCancel is called by the seller and returns the escrow's ETH to the seller
  for:
  - action
  - evidence-3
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
  says: release and cancel pay out with a 2,300-gas transfer, which reverts release on failure so the escrow keeps the ETH
  for:
  - action
  - evidence-3
  - justification
  - what
- id: release-pays-buyer
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 523
  - 534
  has: transferMinusFees(_buyer, _value, _gasFees, _fee);
  says: release pays the buyer
  for:
  - evidence-2
  - justification
  - what
- id: seller-cancel-pays
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  lines:
  - 625
  - 638
  has: transferMinusFees(_seller, _value, _gasFees, 0);
  says: sellerCancel returns the escrow's ETH to the seller once the payment window has passed
  for:
  - justification
  - notes
  - what
- id: no-1271
  bytecode: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card holds: release is seller-only and pays the buyer by a 2,300-gas transfer; the seller keeps the escrow if it fails and can cancel it back, so unfixed: no-signature fits."
  claims: "65921b7151cb937d4658281ed95a2cf051cf7af7f2923fc9715fcf1c974aeacb"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the seller alone sends release, paying the buyer by a 2,300-gas transfer, and keeps the ETH either way; no signature is checked, so a vouch cannot help: unfixed: no-signature holds."
  claims: "65921b7151cb937d4658281ed95a2cf051cf7af7f2923fc9715fcf1c974aeacb"
related: []
---

## What happens

LocalCryptos' escrow holds trade ETH. A trader with real code loses the relayed calls; direct calls stay. The seller sends release, paying the buyer by a 2,300-gas transfer; if the buyer's code refuses it, the seller keeps the ETH. No signature is checked, so a vouch does not help.

## Evidence

- [relay](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) recovers the signer of each instruction with ECDSA and acts only when it is the trade's buyer or seller.
- [release](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) is sent only by the seller and pays the buyer by a 2,300-gas transfer; the buyer cannot send it.
- [sellerCancel](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) returns the escrow's ETH to the seller after the window, so release's failure costs the seller no ETH.

## Reviewer notes

### Mechanism

batchRelay (lines 307-337) calls relay for each instruction. relay (lines 432-476) gets the signer from getRelayedSender, which recovers an EIP-191 prefixed hash of trade id, instruction byte and maximum gas price with ecrecover (lines 686-703, 736-745). A buyer's signature can mark the trade paid or cancel it (lines 453-461); a seller's can release, cancel or request a cancel (lines 462-473). Each of these five acts has a direct function that checks msg.sender against the buyer or seller named in the call (release 218, disableSellerCancel 236, buyerCancel 254, sellerCancel 272, sellerRequestCancel 290), with no signature. Under EIP-8151 a trader whose account has real code no longer recovers, so relayed instructions from it return false; the direct calls stay open. release is gated on the seller (line 218) and pays the buyer by transfer (line 503); on failure it reverts and the seller keeps the ETH, which sellerCancel (lines 625-638) returns to the seller after the window. The buyer cannot call release; the seller sends that push and does not lose the ETH, so the buyer's payout is locked. At the block the escrow holds 3.4189687 ETH and the fees withdrawable by the owner are zero; the only payable function is createEscrow, so the ETH is in trades.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: recoverAddress (lines 736-745) calls only ecrecover, and there is no other check.
- Ruled out: A missing direct path: each relayed instruction has a direct function gated on msg.sender (lines 218, 236, 254, 272, 290).
- The 2,300-gas lock: the seller sends release (direct-release, lines 218-219) and keeps the ETH if it fails (seller-cancel-pays, lines 625-638); the buyer has no call that pays itself (direct-buyercancel, direct-disable).
- Ruled out: a vouch or warm signer: release checks no signature and the buyer does not send its transaction.
- Ruled out: resolveDispute (lines 169-184) needs a RESOLVE signature of the buyer or the seller with no direct call; that is the own-signature-only-exit card, not this one.
- Ruled out: createEscrow (line 145) needs inviterAddress's signature, which the owner can replace with setInviterAddress; a separate rotate notice.
- Ruled out: Nothing breaks with nobody migrating: the recovery forwards all gas (a plain ecrecover in Solidity 0.7), and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: read again under the owner's #3455 ruling: the buyer's release payout is a 2,300-gas transfer the seller sends and does not lose by; kept in findings/ with unfixed: no-signature.
