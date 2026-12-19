---
id: bvbprotocol-e06a7765-entry-by-own-signature-only
format: 2
title: BullvBear makers whose accounts take real code can no longer post orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code cannot post orders; it keeps what it holds and can still take
  orders.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  name: BvbProtocol
  code: verified
  code_url: https://etherscan.io/address/0xe06a776516bd2e27a83e32a13064355e3f310f94#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2729ffb78aa67abbe6c9583328b73664699a6ee'
value:
  usd: 615
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that once their accounts take real code they can take, settle and reclaim contracts, but not
  post or sell.
evidence_level: source
checks:
- id: sig
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  line: 701
  has: return ECDSA.recover(orderHash, signature) == signer;
  says: a signature counts only if the ECDSA-recovered address is the signer named
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a recovery that returns zero is an invalid signature, which ECDSA.recover reverts on
  for:
  - what
- id: checkorder
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  line: 737
  has: require(isValidSignature(order.maker, orderHash, signature), "INVALID_SIGNATURE");
  says: matching an order requires its maker's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: checksell
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  line: 777
  has: require(isValidSignature(sellOrder.maker, sellOrderHash, signature), "INVALID_SIGNATURE");
  says: buying a position requires the seller's signature
  for:
  - action
  - evidence-1
  - what
- id: makerpays
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  line: 364
  has: IERC20(order.asset).safeTransferFrom(order.maker, address(this), makerPrice);
  says: the maker named in the signed order enters the contract and pays its side
  for:
  - what
- id: taker
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  lines:
  - 330
  - 342
  has: bear = msg.sender;
  says: the taker of an order is the caller, with no signature
  for:
  - action
  - justification
- id: settle
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  line: 392
  has: require(msg.sender == bear, "ONLY_BEAR");
  says: the bear settles by a direct call
  for:
  - action
  - justification
- id: reclaim
  source: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  file: src/BvbProtocol.sol
  lines:
  - 422
  - 458
  has: IERC20(order.asset).safeTransfer(bull, bullAssetAmount);
  says: reclaimContract takes no signature and pays the bull after expiry
  for:
  - action
  - justification
- id: asset
  call: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  fn: allowedAsset(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is still an allowed asset at the block
  for:
  - what
- id: collection
  call: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  fn: allowedCollection(address)(bool)
  args:
  - '0x0bcc509282a5fb44c32c59e2fa1ce613f51c86a2'
  is: true
  says: a collection is still allowed at the block
  for:
  - what
- id: last
  tx: '0x09b6be947873346941abfe11d6de73a87a4517afac51f0fb4dee27fca2e5e1b8'
  to: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  ok: true
  says: the latest matchOrder, block 17,039,152 (2023-04-13)
  for:
  - evidence-2
  - what
- id: fees
  call: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  fn: withdrawableFees(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 172705000000000000
  says: 0.1727 WETH of what it holds is the owner's fees
  for:
  - whose
- id: bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  is: 340705000000000000
  says: it holds 0.3407 WETH, the rest backing users' contracts
  for:
  - whose
- id: owner
  call: '0xe06a776516bd2e27a83e32a13064355e3f310f94'
  fn: owner()(address)
  is: '0xb2729ffb78aa67abbe6c9583328b73664699a6ee'
  says: the owner that sets assets, collections and fees
  for:
  - notes
- id: ownernonce
  nonce: '0xb2729ffb78aa67abbe6c9583328b73664699a6ee'
  is: 192
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e06a7765, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and evidence-2: ''the last order was matched in April 2023'' is unproven: the cited transaction
    shows only that one match succeeded, and the study''s records skip blocks 24.7M to about 25.79M; back it (for
    example withdrawableFees(WETH) read at block 17,039,152 and at the pinned block, equal) or drop ''last'' (the
    card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullvBear''s options market (verified): a contract opens from an order, or a position is sold,
    only with the maker''s ECDSA signature (isValidSignature is a plain comparison, no ERC-1271 selector); taking
    orders, settling, reclaiming, transferring and cancelling are direct calls. A maker whose account takes real
    code can no longer post orders or sell positions, and nothing it holds locks: a migration notice (PQ-21), re-rated
    from the old LOW to INFORMATIONAL, impact liveness. Holdings: 0.3407 WETH (0.1727 the owner''s fees, the rest
    users''). The refuter objected that ''the last matched order (April 2023)'' was not backed past block 24,700,000;
    the reader reworded it to the latest known match, with that transaction as evidence of a match. WETH and a collection
    are still allowed and the live owner could reopen it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchOrder and buyPosition need ECDSA.recover == maker (BvbProtocol.sol:701,737,777), no ERC-1271 or on-chain order; taking, settle and reclaim are direct calls"
  claims: "b3fe705481c6acf29ed4717f1ba5d692e2ac1a7c7e071976bbedb201960a8cf3"
related: []
---

## What happens

This options market opens a contract from an order, or sells a position, only with the maker's ECDSA signature. A maker whose account takes real code can no longer post orders or sell positions; an EIP-7702 delegation keeps working. Its latest known match is from April 2023; WETH is still allowed.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe06a776516bd2e27a83e32a13064355e3f310f94#code) compares the ECDSA-recovered address with the maker; matchOrder and buyPosition require it.
- [A matched order](https://etherscan.io/tx/0x09b6be947873346941abfe11d6de73a87a4517afac51f0fb4dee27fca2e5e1b8), April 2023.

## Reviewer notes

### Mechanism

matchOrder (lines 306-376) calls checkIsValidOrder, which requires isValidSignature(order.maker, orderHash, signature) (line 737); isValidSignature (lines 700-702) is OpenZeppelin 4.7 ECDSA.recover compared with the maker, and ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol 152-154, 27). The maker becomes the bull or bear and its tokens are pulled with transferFrom (line 364). buyPosition (lines 466-511) checks the sell order's maker the same way (line 777) and makes the buyer the new holder. Under EIP-8151 ecrecover returns zero for a maker whose account has real code, so both revert. The taker side of matchOrder is msg.sender (lines 330-342); settleContract needs only msg.sender == bear (line 392); reclaimContract can be called by anyone and pays the bull (lines 422-458); transferPosition moves a position by a direct call (lines 519-539); cancelOrder and the nonce setters are direct calls. The owner (an account with no code and nonce 192 at the block) sets assets, collections and fees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: isValidSignature has none (lines 700-702).
- Ruled out: a direct call that posts an order or a sell order on chain: no function stores an order before it is matched; matchOrder takes the maker only from the signed order.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 152).
- Ruled out: a signature another party already acted on: the order signature is checked in the same call that uses it.
- Ruled out: locked funds: open contracts settle (bear, direct call) or are reclaimed (anyone, pays the bull) with no signature.
- Ruled out: other addresses running this code: the dossier lists no copies and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
