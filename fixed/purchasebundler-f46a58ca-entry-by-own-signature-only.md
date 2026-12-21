---
id: purchasebundler-f46a58ca-entry-by-own-signature-only
format: 2
title: Gondi makers whose accounts take real code can no longer post NFT orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code cannot post orders; it keeps what it holds and can still take
  and cancel.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  name: PurchaseBundler
  project: gondi
  code: verified
  code_url: https://etherscan.io/address/0xf46a58cada29ff34cf62f72357d2b37815506feb#code
  copies: 2
  family: 5fc9fbbfd048f93356fbc09de7dde6ab
  admin: '0xe9c9ef882f534a21d74b084845348044d03aca85'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 416
impact: liveness
action: Tell makers that once their accounts take real code they can still take and cancel orders, but not post
  them.
evidence_level: source
checks:
- id: sig
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 125
  - 127
  has: if (signer != order.maker) {
  says: an order counts only if the ECDSA-recovered address is its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 92
  - 93
  has: _hasValidSignature(order);
  says: validating an order checks the maker's signature
  for:
  - evidence-1
  - what
- id: taker
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/PurchaseBundler.sol
  lines:
  - 723
  - 724
  has: _executeOrder(order, msg.sender);
  says: executeOrder takes the caller as taker, with no signature of its own
  for:
  - action
  - justification
- id: cancel
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/TradeMarketplace.sol
  lines:
  - 65
  - 66
  has: cancelled[msg.sender][nonce] = true;
  says: a maker cancels an order by a direct call
  for:
  - action
  - justification
- id: makernft
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/TradeMarketplace.sol
  line: 46
  has: ERC721(order.collection).safeTransferFrom(order.maker, taker, order.tokenId);
  says: an ask moves the maker's NFT from the maker's own account
  for:
  - what
  - whose
- id: makerpays
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: src/lib/callbacks/TradeMarketplace.sol
  line: 48
  has: _transferCurrency(order.currency, order.maker, taker, order.price);
  says: a bid moves the maker's payment from the maker's own account
  for:
  - what
  - whose
- id: zero
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a recovery that returns zero is an invalid signature
  for:
  - what
- id: zerorevert
  source: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on an invalid signature
  for:
  - what
- id: paused
  call: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: team
  call: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  fn: name()(string)
  is: GONDI_PURCHASE_BUNDLER
  says: the contract names itself Gondi's purchase bundler on chain
  for:
  - project
  - what
- id: owner
  call: '0xf46a58cada29ff34cf62f72357d2b37815506feb'
  fn: owner()(address)
  is: '0xe9c9ef882f534a21d74b084845348044d03aca85'
  says: the owner that can pause and set taxes
  for:
  - notes
- id: ownernonce
  nonce: '0xe9c9ef882f534a21d74b084845348044d03aca85'
  is: 411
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
- who: r-f46a58ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gondi PurchaseBundler: executeOrder fills an order only when ECDSA recovers order.maker, no ERC-1271
    path, so a maker whose account takes real code can no longer post orders, but takes and cancels stay open by
    direct call and nothing is locked. Re-rated LOW to INFORMATIONAL PQ-21 (migration notice, impact liveness).
    Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _hasValidSignature (TradeMarketplace.sol 123-129) requires ECDSA.recover == order.maker, with no ERC-1271 or direct maker path; taker and cancel are direct calls (723-724, 65-78)"
  claims: "781bf006657947c770c26b6e583f4c21f091916cf8d10512f0e926d26fbd3cb9"
related: []
---

## What happens

Gondi's purchase bundler fills an NFT order only when the ECDSA-recovered address is the order's maker, whose NFT or tokens then move. A maker whose account takes real code can no longer post orders; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [_hasValidSignature](https://etherscan.io/address/0xf46a58cada29ff34cf62f72357d2b37815506feb#code) reverts unless the ECDSA-recovered address is the order's maker; executeOrder requires it.

## Reviewer notes

### Mechanism

executeOrder (PurchaseBundler.sol 723-725, whenNotPaused) calls TradeMarketplace._executeOrder with the caller as taker (TradeMarketplace.sol 40-63). _isValidOrder calls _hasValidSignature (lines 123-129): OpenZeppelin ECDSA.recover of the EIP-712 order hash must equal order.maker, otherwise InvalidSignature. ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol 190-192, 276-277). The maker's NFT (ask) or ERC-20 payment (bid) then moves from the maker's address by transferFrom (lines 44-50). Under EIP-8151 ecrecover returns zero for a maker whose account has real code, so its orders revert. The taker side is msg.sender with no signature; cancelOrder and cancelAllOrders are direct calls (lines 65-78). The owner (an account with no code, nonce 411 at the block) can pause and unpause and set taxes; nothing lets it or anyone post an order for a maker.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: _hasValidSignature has none (TradeMarketplace.sol 123-129), and it is the only recovery in this contract's own source.
- Ruled out: a direct call that posts an order on chain: no function stores an order; _executeOrder takes the maker only from the signed order.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses Solidity ecrecover with all gas (ECDSA.sol line 190).
- Ruled out: a signature another party already acted on: the order signature is checked in the same call that uses it, and the maker can cancel by a direct call.
- Ruled out: locked funds: the contract holds nothing at the block, and makers' assets stay in their own accounts until an order fills.
- Ruled out: signatures checked by other contracts on the bundler's paths (loan offers in MultiSourceLoan, Permit2): those are those contracts' own checks, not this address's.
- Ruled out: other addresses: the dossier lists one more address with this code and no copies or dependents to read here; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
