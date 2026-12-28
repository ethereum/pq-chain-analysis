---
id: localethereumescrows-330e24d4-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: confirmed
severity: INFORMATIONAL
justification: Only the arbitrator sends resolveDispute, which needs a party's ECDSA signature, so that party cannot
  vouch first.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  name: LocalEthereumEscrows
  project: localethereum
  code: verified
  code_url: https://etherscan.io/address/0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa38f728c9431a4248753c63423518faf4de63e18'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, by release or cancel, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: resolve-arb
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 253
  has: ) external onlyArbitrator {
  says: resolveDispute carries the onlyArbitrator modifier
  for:
  - evidence-1
  - justification
  - what
- id: arb-gate
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 49
  - 52
  has: require(msg.sender == arbitrator);
  says: onlyArbitrator admits only the stored arbitrator as the sender
  for:
  - evidence-1
  - justification
  - what
- id: resolve-recover
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 254
  has: address _signature = ecrecover(keccak256(_tradeID, ACTION_DISPUTE), _v, _r, _s);
  says: resolveDispute recovers the signer with ecrecover over the trade id and dispute action
  for:
  - action
  - evidence-1
  - justification
  - what
- id: resolve-party
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 255
  has: require(_signature == _buyer || _signature == _seller);
  says: the recovered signer must be the trade's buyer or seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: resolve-pay
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 265
  - 268
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: a ruling deletes the escrow and pays the buyer and seller by 2,300-gas transfers
  for:
  - what
- id: resolve-escrow
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 258
  has: require(_escrow.exists);
  says: a ruling requires the escrow to exist
  for:
  - notes
- id: resolve-fees
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 263
  has: feesAvailableForWithdraw += _totalFees; // Add the the pot for localethereum to withdraw
  says: a ruling credits its fee to the pot for localethereum to withdraw
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gas
  bytecode: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  has: 61646e5a03f1
  says: the three recovery calls are compiled as GAS minus 0x646e before CALL, not a fixed amount
  for:
  - notes
- id: direct-release
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 271
  - 274
  has: require(msg.sender == _seller);
  says: the seller releases the escrow to the buyer by a direct call
  for:
  - action
  - evidence-3
  - what
- id: direct-disable
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 275
  - 278
  has: require(msg.sender == _buyer);
  says: disableSellerCancel works by a direct call from the buyer
  for:
  - action
  - evidence-3
  - what
- id: direct-buyer-cancel
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 279
  - 282
  has: require(msg.sender == _buyer);
  says: buyerCancel works by a direct call from the buyer
  for:
  - action
  - evidence-3
  - what
- id: direct-seller-cancel
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 283
  - 286
  has: require(msg.sender == _seller);
  says: sellerCancel works by a direct call from the seller
  for:
  - action
  - evidence-3
  - what
- id: direct-seller-request
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 287
  - 290
  has: return doSellerRequestCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: sellerRequestCancel works by a direct call from the seller
  for:
  - action
  - evidence-3
  - what
- id: do-release
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 132
  - 137
  has: delete escrows[_tradeHash];
  says: doRelease deletes the escrow before paying the buyer
  for:
  - what
- id: do-buyer-cancel
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 179
  - 184
  has: delete escrows[_tradeHash];
  says: doBuyerCancel deletes the escrow before paying the seller
  for:
  - what
- id: do-seller-cancel
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 202
  - 208
  has: delete escrows[_tradeHash];
  says: doSellerCancel deletes the escrow before paying the seller
  for:
  - what
- id: fees-add
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 371
  - 376
  has: feesAvailableForWithdraw += _totalFees;
  says: payouts add the fee to feesAvailableForWithdraw and transfer the rest
  for:
  - what
- id: pay-transfer
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 375
  has: _to.transfer(_value - _totalFees);
  says: payouts use transfer, which forwards 2,300 gas
  for:
  - notes
- id: withdraw-fees
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 378
  - 385
  has: require(_amount <= feesAvailableForWithdraw);
  says: withdrawFees lets the owner take only up to feesAvailableForWithdraw
  for:
  - evidence-2
  - what
  - whose
- id: deposit
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 113
  has: require(msg.value == _value && msg.value > 0);
  says: each escrow is funded with the trade's ether when it is created
  for:
  - what
- id: project-name
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 9
  has: localethereum staff
  says: the verified source names localethereum as the team behind the contract
  for:
  - project
- id: create-relayer
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 111
  has: require(ecrecover(keccak256(_tradeHash, _paymentWindowInSeconds, _expiry), _v, _r, _s) == relayer);
  says: createEscrow requires a signature that recovers to the stored relayer
  for:
  - notes
- id: set-relayer
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 403
  - 409
  has: function setRelayer(address _newRelayer) onlyOwner external
  says: the owner can replace the relayer with setRelayer
  for:
  - notes
- id: relay-signer
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  line: 64
  has: return ecrecover(_hash, _v, _r, _s);
  says: the relayed path recovers its signer with ecrecover only
  for:
  - notes
- id: relay-match
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 321
  - 329
  has: if (_relayedSender == _buyer) {
  says: the relayed path acts only when the recovered signer is the buyer or seller
  for:
  - notes
- id: only-owner
  source: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  file: LocalEthereumEscrows.sol
  lines:
  - 44
  - 47
  has: require(msg.sender == owner);
  says: onlyOwner admits only the stored owner
  for:
  - notes
- id: fees
  call: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  fn: feesAvailableForWithdraw()(uint256)
  is: 235349078049234
  says: feesAvailableForWithdraw at the block is 0.000235 ETH
  for:
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  is: 235349078049234
  says: the contract's ETH balance at the block is 0.000235 ETH, equal to the fees
  for:
  - evidence-2
  - what
  - whose
- id: owner
  call: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  fn: owner()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the owner at the block
  for:
  - evidence-2
- id: arbitrator
  call: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator at the block
  for:
  - notes
- id: relayer
  call: '0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6'
  fn: relayer()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the relayer at the block
  for:
  - notes
- id: arb-code
  code: '0xa38f728c9431a4248753c63423518faf4de63e18'
  is: empty
  says: the arbitrator's account has no code at the block
  for:
  - notes
- id: arb-nonce
  nonce: '0xa38f728c9431a4248753c63423518faf4de63e18'
  is: 3577
  says: the arbitrator's account has nonce 3,577 at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-330e24d4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: LocalEthereumEscrows 0x330e24d4 (verified, not a proxy): resolveDispute (LocalEthereumEscrows.sol
    239-269) is onlyArbitrator and recovers the buyer''s or seller''s ECDSA signature with ecrecover (254-255),
    with no ERC-1271 path; it splits the escrow and pays with 2,300-gas transfers. PQ-16 migration notice, INFORMATIONAL,
    impact funds-locked, unfixed: no-vouch: the party whose signature is required loses the split, the arbitrator
    sends the call and nothing runs the party''s account before the check. release and the cancels stay open by
    direct call. At the block the balance equals feesAvailableForWithdraw (no escrow) and the owner/arbitrator/relayer
    is one live EOA (nonce 3,577). Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrator-sent resolveDispute recovers buyer/seller ECDSA with no ERC-1271 path; direct release/cancel stay; no other card."
  claims: "3db448da13a01b06b7b1b79ffcd88830a2d028beeef74830559cb4ef787798f2"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrator-sent resolveDispute recovers buyer/seller ECDSA with no ERC-1271 path; direct release/cancel stay; no other card."
  claims: "3db448da13a01b06b7b1b79ffcd88830a2d028beeef74830559cb4ef787798f2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The arbitrator sends the call and chooses the outcome; its fee does not count, as for every arbitrator, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "4c956ff72664e4f08aa489c502cf302e5a3d885f8e7ac87e8127dc2c9c2672b6"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "6c6be2830387bd64b85fa3576b8bc806afcd82b9572313c01f0634eb4caa1c57"
related: []
---

## What happens

Only the arbitrator settles a dispute with a buyer's or seller's ECDSA signature. A party with real code vouches only if the transaction runs its wallet first; resolveDispute never does; EIP-7702 still works. No trade is escrowed now; its 0.000235 ETH is owner fees; release and cancel stay direct.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6#code) runs only for the arbitrator and requires the recovered signer to be the trade's buyer or seller.
- The [owner](https://etherscan.io/address/0xa38f728c9431a4248753c63423518faf4de63e18) can withdraw only collected fees; at this block the whole balance, 0.000235 ETH, is fees.
- [release](https://etherscan.io/address/0x330e24d4aa0a60acac8f9fe6d674d3cf1e8042c6#code) and the cancel functions stay open as direct calls from the buyer or seller.

## Reviewer notes

### Mechanism

resolveDispute (lines 239-269) is onlyArbitrator (lines 50, 253): only the arbitrator (0xa38f728c9431a4248753c63423518faf4de63e18) can send it. It recovers the signer with ecrecover over keccak256(_tradeID, ACTION_DISPUTE) (line 254) and requires _buyer or _seller (line 255). It requires the escrow to exist (line 258), credits its fee to feesAvailableForWithdraw (line 263), deletes the escrow (line 265) and pays buyer and seller with 2,300-gas transfers (lines 267-268). Only the arbitrator can send resolveDispute. It chooses the outcome, so it stays a set party although the escrow pays it a fee, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. Direct calls stay: release, sellerCancel and sellerRequestCancel by the seller; buyerCancel and disableSellerCancel by the buyer (lines 271-290). At the block the balance is 235,349,078,049,234 wei, exactly feesAvailableForWithdraw; escrows are funded with msg.value > 0 (line 113) and paid out only when deleted (doRelease, doBuyerCancel, doSellerCancel, resolveDispute; transferMinusFees lines 371-376), so no trade is escrowed and the balance is the owner's withdrawable fees (withdrawFees lines 378-385).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the three ecrecover calls compile as GAS minus 0x646e before CALL (bytecode 61646e5a03f1), not a constant; nothing fails on activation day with nobody migrating.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the bytecode (1626ba7e, 20c13b0b absent); the recovery is plain ecrecover (line 254).
- Ruled out: the party sending the ruling: resolveDispute is onlyArbitrator (lines 50, 253), and the arbitrator at the block has no code (nonce 3577).
- Ruled out: an owner rescue: withdrawFees is capped by feesAvailableForWithdraw (lines 378-385); the owner is the same account with no code.
- Ruled out: a second path to the split: release and cancels pay one side in full (lines 137, 184, 208); the signature-rechecked issue does not apply because the signature is checked in the call that pays, and the signer can delete the escrow by a direct release or cancel.
- Ruled out: the 2,300-gas payout of a ruling (lines 267-268) is a second lock for a receiver whose code cannot take the stipend; not rated here.
- Ruled out: the contract is dormant at the block but not closed: owner, arbitrator and relayer are one live account with no code (nonce 3577), and nothing pauses createEscrow or resolveDispute.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: the arbitrator sends the call and chooses the outcome; its fee does not count, as for every arbitrator, so it stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.
