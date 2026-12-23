---
id: bossexchange-04230463-signed-shortcut-lost
format: 2
title: BossExchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its account to real code loses signed orders; orders posted on chain still
  fill.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04230463b2553e559e3588ec970460a1d305d145'
  name: BossExchange
  code: verified
  code_url: https://etherscan.io/address/0x04230463b2553e559e3588ec970460a1d305d145#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() instead of signing them before moving their accounts to
  real code.
evidence_level: source
checks:
- id: signed-order
  source: '0x04230463b2553e559e3588ec970460a1d305d145'
  file: BossExchange.sol
  line: 366
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked(
  says: trade accepts an order posted on chain or one whose ECDSA signature recovers the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x04230463b2553e559e3588ec970460a1d305d145'
  file: BossExchange.sol
  lines:
  - 356
  - 358
  has: orders[msg.sender][hash] = true;
  says: order() posts an order for the caller by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fees-on-path
  source: '0x04230463b2553e559e3588ec970460a1d305d145'
  file: BossExchange.sol
  line: 386
  has: tokens[tokenGet][user] = tokens[tokenGet][user].add(amount.add(feeRebateXfer).sub(feeMakeXfer));
  says: the maker fee is subtracted on every fill; only feeMake and feeTake are global values on the trade path
  for:
  - what
- id: fee-make
  call: '0x04230463b2553e559e3588ec970460a1d305d145'
  fn: feeMake()(uint256)
  args: []
  is: '0'
  says: the maker fee is zero at the block, so no fill reverts on it
  for:
  - what
- id: fee-take
  call: '0x04230463b2553e559e3588ec970460a1d305d145'
  fn: feeTake()(uint256)
  args: []
  is: '0'
  says: the taker fee is zero at the block
  for:
  - what
- id: live-code
  code: '0x04230463b2553e559e3588ec970460a1d305d145'
  is: contract
  says: the exchange's code is present at the block
  for:
  - what
- id: no-1271
  bytecode: '0x04230463b2553e559e3588ec970460a1d305d145'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-04230463, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BossExchange fills an order its maker posted on chain or signed with ECDSA; order() is the direct
    twin, both fees are 0 and can only be lowered, so the path is live. PQ-19 migration notice, INFORMATIONAL (was
    LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts a posted order or an ECDSA signature from the maker (line 366), order() posts it without one; both fees read 0 and only lowerable"
  claims: "dbe97ad136fafc9f48826fb75c7e76c1a8d231054231e97a0c482982e8c456f7"
related: []
---

## What happens

This exchange fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working, and on-chain orders still fill. Both its fees are zero at the block, so signed and posted orders still fill.

## Evidence

- [trade](https://etherscan.io/address/0x04230463b2553e559e3588ec970460a1d305d145#code) accepts an order posted on chain or one whose ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x04230463b2553e559e3588ec970460a1d305d145#code) lets a maker post the same order by a direct call, with no signature.

## Reviewer notes

### Mechanism

trade (lines 362-373) hashes the order with this contract's address and accepts it if orders[user][hash] is set or the prefixed hash recovers to user; it also requires block.number <= expires and that the fill stays within amountGet. tradeBalances (375-390) then moves the maker's tokenGive balance to the taker, charging feeMake and feeTake, which line 386 subtracts; the owner can only lower either fee (308-316). order (356-360) sets orders[msg.sender][hash] for the same hash, with no signature. cancelOrder (420-425) accepts a posted order or a signature from the caller; a maker with real code posts the order first, then cancels. Deposits and withdrawals are keyed on msg.sender and take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: none in the source, and the selector 0x1626ba7e is absent from the code.
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the maker named in the call, and order() is the direct twin.
- Ruled out: a signature relied on before the check (PQ-15): the taker fills in the same call that checks the signature.
- Ruled out: a pause, phase, cap or owner switch on trade: none in the source; the only global values on the path are feeMake and feeTake, which the owner can only lower.
- Ruled out: withdraw pays ETH with a 2,300-gas transfer; a depositor whose new real code needs more gas cannot withdraw ETH directly. This does not come from EIP-8151 and is not this card's issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
