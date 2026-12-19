---
id: exchangewhitelist-63091244-entry-by-own-signature-only
format: 2
title: Exchange makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Orders exist only as the maker's ECDSA signature; a maker whose account takes real code cannot place
  one.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  name: ExchangeWhitelist
  code: verified
  code_url: https://etherscan.io/address/0x63091244180ae240c87d1f528f5f269134cb07b3#code
  copies: 5
  family: 46cfaea9ae1e0dd212ac8dde0b0b20e5
  upgradeable: 'no'
value:
  usd: 3173
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Ask depositors to withdraw their ETH before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 171
  has: ecrecover(hash,v,r,s) == user &&
  says: trade accepts an order only when its signature recovers to the maker
  for:
  - evidence-1
  - justification
  - what
- id: noorder
  selector: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: the code has no order function that places an order by a direct call
  for:
  - justification
  - what
- id: deposit
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 139
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: ETH held is credited to the depositing users
  for:
  - action
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63091244180ae240c87d1f528f5f269134cb07b3'
  is: '1758063856100000000'
  says: the contract holds 1.758 ETH at the block
  for:
  - what
- id: send-152
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 152
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves only by a 2,300-gas send to the caller
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63091244, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked; the only ETH exit is withdraw''s 2,300-gas send to msg.sender,
    and other routes need someone else''s signed order; action: empty; should tell depositors to withdraw ETH from
    the exchange before moving their account to code (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ExchangeWhitelist (verified, EtherDelta-style without an order function): trade fills only orders
    the maker signed with ECDSA (line 171, no ERC-1271), and no function places one directly, so a maker with real
    code can no longer trade as maker: moved from signed-shortcut-lost to entry-by-own-signature-only, INFORMATIONAL
    PQ-21. The refuter''s objection is taken: ETH leaves only by a 2,300-gas send to the caller (line 152), so impact
    is funds-locked (AGENTS.md), with the action to withdraw first. Holds 1.758 ETH of deposits.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass and the verified source confirms trade accepts maker orders only by ecrecover == user with no direct order function (PQ-21, INFORMATIONAL migration notice); funds-locked follows the rule since the only ETH exit is a 2,300-gas send and other paths need the signature."
  claims: "6da69a61600315d7ed51df6bedefd471713747fd12109ed6f58f3203e24afbfc"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the whitelisted sender of a trade calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "6da69a61600315d7ed51df6bedefd471713747fd12109ed6f58f3203e24afbfc"
related: []
---

## What happens

This exchange fills an order only if its maker signed it with ECDSA, and no function places one directly, so a maker with real code can no longer trade as maker. It holds about 1.76 ETH of deposits; ETH leaves only by a 2,300-gas send to the caller, which code may refuse.

## Evidence

- [trade](https://etherscan.io/address/0x63091244180ae240c87d1f528f5f269134cb07b3#code) requires the recovered signer to be the order's maker.

## Reviewer notes

### Mechanism

trade (lines 167-192) hashes the order fields and requires ecrecover(hash,v,r,s) == user (line 171), then moves balances between the maker (user) and the whitelisted taker. cancelOrder (lines 209-214) requires the recovered signer to be msg.sender. There is no function that records an order by the maker's own call. Deposits and withdrawals (lines 137-157) are direct calls by the balance holder and need no signature; ETH leaves by send (2,300 gas, line 152).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: trade and cancelOrder call ecrecover only (lines 171, 211)
- Ruled out: a fixed gas for the recovery: the scanner found no constant gas given to the precompile
- Ruled out: loss of deposits: withdraw needs no signature (lines 148-157), though its ETH send forwards 2,300 gas, which a maker's new code must accept
- Ruled out: 4 other addresses run the same code; this card covers this address only

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
