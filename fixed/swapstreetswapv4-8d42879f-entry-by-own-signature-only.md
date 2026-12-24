---
id: swapstreetswapv4-8d42879f-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer place orders here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the maker moves to real code; the taker sends the fill and loses the trade, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  name: SwapStreetSwapV4
  code: verified
  code_url: https://etherscan.io/address/0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf8579039db3bbb14acb2ec8942dc9573c0b649b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers that once their account has real code, orders they signed stop filling and they cannot place
  new ones.
evidence_level: source
checks:
- id: validate
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4428
  has: _validateOrder(order, hash, sig);
  says: fillOrder validates the order and its signature before any transfer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4594
  has: if (ECDSA.recover(hash, sig) != order.maker) revert InvalidSignature();
  says: an order counts only if ECDSA recovers the maker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 840
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - notes
- id: selfill
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4425
  has: if (msg.sender == order.maker) revert CannotFillOwnOrder();
  says: the maker cannot send the fill of its own order
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4433
  has: _transferAssets(order.makerAssets, order.maker, msg.sender);
  says: the maker's assets move straight from the maker's account to the taker
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: taker-gets
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  lines:
  - 4433
  - 4434
  has: _transferAssets(order.makerAssets, order.maker, msg.sender);
  says: fillOrder moves the maker's assets to the taker who sends and the taker's to the maker
  for:
  - justification
  - what
- id: cancel
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4444
  has: if (msg.sender != order.maker) revert NotOrderMaker();
  says: a maker cancels an order by calling directly, without a signature
  for:
  - evidence-2
- id: cancelsalt
  source: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  file: SwapStreetSwapV4.sol
  line: 4454
  has: cancelledSalts[msg.sender][salt] = true;
  says: a maker cancels a salt by calling directly
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: paused
  call: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  fn: paused()(bool)
  args: []
  is: false
  says: the exchange is not paused at the block
  for:
  - what
- id: filled
  call: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  fn: totalOrdersFilled()(uint256)
  args: []
  is: 3
  says: the exchange has filled 3 orders
  for:
  - what
- id: owner
  call: '0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4'
  fn: owner()(address)
  args: []
  is: '0xdf8579039db3bbb14acb2ec8942dc9573c0b649b'
  says: the owner who can pause and invalidate orders
  for:
  - notes
- id: owner-code
  code: '0xdf8579039db3bbb14acb2ec8942dc9573c0b649b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - notes
- id: owner-nonce
  nonce: '0xdf8579039db3bbb14acb2ec8942dc9573c0b649b'
  min: 1729
  says: the owner's account has sent transactions
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d42879f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwapStreetSwapV4 (verified, not a proxy): fillOrder swaps a maker''s tokens and NFTs to a taker only
    when ECDSA recovers the maker named in the order, refuses a fill sent by the maker, and has no ERC-1271 path;
    not paused, 3 orders filled at the block; makers cancel directly. PQ-21, INFORMATIONAL, impact liveness, whose
    users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194, details on
    #209): only a taker sends the checking call (check selfill). Corrections by the reader: the author left unfixed
    out and the refuter agreed; I applied the ruling, rewrote the second sentence of What happens to name the sender,
    and added whose users (check pull).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: fillOrder recovers the maker's ECDSA signature (line 4594) and refuses a fill the maker sends (line 4425), the code holds no ERC-1271 selector, assets move straight from the maker to the taker, and at the block the exchange is not paused and has filled 3 orders. Only a taker sends the checking call, so the maker's wallet code never runs first, and unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "7cac809eccdb9b1583ca42d334cbdb1f1dd40308f55be2f0c6957b23fce39ece"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends fillOrder and loses the trade if the maker's signature fails, so it can call the maker's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the taker sends fillOrder and loses the trade if the signature fails, so it can call the maker's wallet first; checks ok on node"
  claims: "4e6717c5bf3eba8e4a3ec11fcb057b040a2514a03ffdb58c2f83a7524dc91110"
related: []
---

## What happens

This exchange swaps tokens and NFTs when a taker sends an order its maker signed with ECDSA; it is not paused and has filled 3 orders. The taker sends every fill and loses the trade if the signature fails, so it can call the maker's wallet first. A maker can still cancel orders by a direct call.

## Evidence

- [fillOrder](https://etherscan.io/address/0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4#code) accepts an order only if ECDSA recovers its maker, and refuses a fill the maker sends itself.
- [The contract](https://etherscan.io/address/0x8d42879fbf6b00182d88bc8daaaef3d2bfa6c6e4#code) pulls the maker's assets from the maker's own account; a maker can still cancel orders by a direct call.

## Reviewer notes

### Mechanism

fillOrder (lines 4424-4441) refuses a call from the order's maker (line 4425), hashes the order with EIP-712 and calls _validateOrder (line 4428). _validateOrder (lines 4582-4610) checks expiry, the order's status, the maker's cancelled salts, the asset and royalty counts and the assets, then requires ECDSA.recover(hash, sig) == order.maker (line 4594); the library calls ecrecover (line 840) and has no ERC-1271 branch. fillOrder then marks the order filled and moves the maker's assets from the maker's own account to the taker, and the taker's assets to the maker, by transferFrom/safeTransferFrom (lines 4433-4434), plus WETH royalties. No function places or approves an order by a direct call, so a maker's only way in is its ECDSA signature. Under EIP-8151 a maker with real code recovers nothing and its orders revert with InvalidSignature. The taker sends fillOrder and loses the trade if the signature fails (lines 4433-4434 move the maker's assets to the taker and the taker's to the maker (check taker-gets)); under the owner's sender ruling it can call the maker's wallet first, whose code vouches: covered by the amended EIP-8151. cancelOrder (line 4444) and cancelSalt/cancelSalts (lines 4452-4467) work by msg.sender, so a maker can still cancel; the taker side needs no signature. The owner (an EOA with an EIP-7702 delegation, nonce 1,729) can pause and invalidate orders but cannot place one. Not paused at the block; totalOrdersFilled is 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the source has no isValidSignature and the runtime code lacks the 1626ba7e magic value.
- Ruled out: a direct way to place an order: the external functions are fillOrder, cancelOrder, cancelSalt(s), views and owner functions; none records an order without the maker's signature.
- Ruled out: a proxy or unused implementation: no delegatecall, the address runs its own code, is not paused and has filled 3 orders.
- Ruled out: a rated finding: the recovery forwards all gas (Solidity ecrecover), and no replay or trace is listed for this address; nothing fails with nobody migrating.
- Covered by the amended text: the taker sends fillOrder and loses the trade if the maker's signature fails (checks selfill, taker-gets), so it can call the maker's wallet first.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the taker sends the fill and loses the trade; covered by the amended text, moves to fixed/.
