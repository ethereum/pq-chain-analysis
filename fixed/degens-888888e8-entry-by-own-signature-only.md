---
id: degens-888888e8-entry-by-own-signature-only
format: 2
title: Degens order makers whose accounts take real code lose their signed orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888888e88e027e5585fa504954dad6246271aa81'
  name: Degens
  project: degens
  code: verified
  code_url: https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell order makers to have their open orders filled before their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: order-sig
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 170
  has: require(ecrecoverPacked(signatureHash, packed[2], packed[3]) == o.maker, "DERR_INVALID_ORDER_SIGNATURE");
  says: each order's signature must recover to the maker named in it, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 679
  has: return ecrecover(hash, uint8(27 + (sv >> 255)), bytes32(r), bytes32(sv & ((1<<255) - 1)));
  says: the order signature is recovered with the ecrecover precompile alone, with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 128
  has: o.maker = address(packed[0] >> (12*8));
  says: the maker address comes from the packed order the caller supplies
  for:
  - evidence-1
  - what
- id: trade-loop
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 227
  - 238
  has: Order memory o = unpackOrder(matchId, token, packedOrders[i]);
  says: trade is external and unpacks every submitted order through unpackOrder
  for:
  - evidence-2
  - justification
  - what
- id: match
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 254
  - 260
  has: Order memory leftOrder = unpackOrder(matchId, token, packedLeftOrder);
  says: matchOrders checks the left order and, in its loop, each right order through unpackOrder
  for:
  - evidence-2
  - justification
  - what
- id: self-trade
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 534
  - 537
  has: if (msg.sender == o.maker) {
  says: tradeCore marks an order SELF_TRADE when its maker sends the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self-trade-effect
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 240
  - 248
  has: emit LogTradeError(msg.sender, o.maker, o.matchId, o.token, o.fillHash, uint16(t.status));
  says: trade logs and skips an order that tradeCore refuses, so a maker's own call does not fill its order
  for:
  - what
- id: match-left
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 285
  - 287
  has: require(leftTrade.status == TradeStatus.OK, "DERR_LEFT_TRADE_FAIL");
  says: matchOrders requires the left order's trade to succeed, so its maker cannot send it either
  for:
  - what
- id: pull
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 429
  has: require(IERC20Token(token).transferFrom(addr, address(this), uint(-1 * delta)), "DERR_TOKEN_TRANSFERFROM_FAIL");
  says: tokens traded are pulled from users' own accounts by allowance
  for:
  - whose
- id: cancel
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 317
  - 321
  has: filledAmounts[fillHash] = uint(-1);
  says: a maker can cancel its own order directly without a signature
  for:
  - notes
- id: no-1271
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-3
- id: no-1271-legacy
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: no-owner
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-proxy
  storage: '0x888888e88e027e5585fa504954dad6246271aa81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - notes
- id: trade-open
  call: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: trade(uint256,uint256,uint256,address,uint256[4][])
  args:
  - 2
  - 0
  - 0
  - '0x0000000000000000000000000000000000000001'
  - - - 7719472615821079694904732333912527190217998977704089058462887978021305712640
      - 680564733921105089441013552457080373248
      - 0
      - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: DERR_INVALID_ORDER_SIGNATURE
  says: a call to trade with an order whose signature does not recover to its maker reaches the check and reverts
  for:
  - what
- id: project
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 1
  has: Degens Protocol (C) degens.com
  says: the verified source names Degens Protocol and degens.com
  for:
  - project
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 737 recoveries on this code, the last at block 8,875,723
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888888e8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Degens order makers are a PQ-21 migration notice (INFORMATIONAL, liveness): unpackOrder requires
    each order''s signature to recover to the order''s maker with plain ecrecover and no ERC-1271, and tradeCore
    marks an order SELF_TRADE when its maker sends the call, so a taker sends the trade and the maker''s code cannot
    run first to vouch: unfixed no-vouch. The grader signature path is the separate fixed-signer card. Refuter agreed;
    no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unpackOrder requires each order signature to recover to its maker with plain ecrecover and tradeCore marks maker-sent orders SELF_TRADE, so a taker sends and the maker cannot vouch; checks pass."
  claims: "18a0b5d18e9136fada82f74201b63a58e190a6027037c02903824355423eab8b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "be39f3184cea2d6cff4a8cbb5ef7fa2c1c4760be535160e63cb4c025b9ce9977"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: order-sig and self-trade show the taker cannot fill its own order and loses the trade when a maker's signature fails: covered"
  claims: "be39f3184cea2d6cff4a8cbb5ef7fa2c1c4760be535160e63cb4c025b9ce9977"
related: []
---

## What happens

Degens fills orders only when each signature recovers to the order's maker, who cannot fill its own order. The taker sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [unpackOrder](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) requires each order's signature to recover to the maker named in it, with ecrecover alone.
- [tradeCore](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) refuses a maker that sends its own order; the call that fills the maker's order comes from another account.
- [The deployed code](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) has no ERC-1271 check and no upgrade function.

## Reviewer notes

### Mechanism

trade (Degens.sol 227-252) loops over packedOrders and calls unpackOrder (142-174) for each. unpackOrder reads the maker from packed[0] (128), hashes the EIP-712 order (150-168) and requires ecrecoverPacked(signatureHash, packed[2], packed[3]) == o.maker (170); ecrecoverPacked is a plain ecrecover (678-680). matchOrders (254-315) checks both orders the same way (257, 260). tradeCore returns SELF_TRADE when msg.sender == o.maker (534-537): trade skips the order (240-248) and matchOrders reverts DERR_LEFT_TRADE_FAIL for the left order (285-287). So an order is filled only when its maker is not the sender of the call. Under EIP-8151 the precompile returns nothing for a recovered account with real code, so a maker whose account took real code fails every order it signed. The taker sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for makers with real code: line 170 is the only order check, ecrecoverPacked is a plain ecrecover (679), and neither isValidSignature selector is present.
- Ruled out: A direct call by the maker to fill its own order: tradeCore returns SELF_TRADE when msg.sender == o.maker (534-537); trade skips the order (240-248), matchOrders skips a right order or reverts DERR_LEFT_TRADE_FAIL for the left (276-287); cancel and cancelAll (317-327) only void orders.
- Ruled out: A signature another party already relied on: the order is checked and settled in the same call, and the maker can void it without migrating (cancel, 317-327).
- Ruled out: A path closed for good: trade (227) and matchOrders (254) are external, with no pause, window or cap in the source; trade reaches the signature check and reverts DERR_INVALID_ORDER_SIGNATURE (trade-open).
- Ruled out: A fixed gas amount: ecrecoverPacked calls Solidity's ecrecover, which forwards all remaining gas (679).
- Ruled out: Funds locked here: the contract holds 0 ETH and 0 priced tokens at the block; unpriced tokens were not listed, so the card does not say it holds nothing. Trades pull tokens from users' own accounts by allowance (429), and a maker can cancel.
- Ruled out: The grader signature path in claim: a separate migration notice on this address, not this card's issue.
- Ruled out: Copies: none listed. The census records 737 recoveries on this code, the last at block 8,875,723.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
