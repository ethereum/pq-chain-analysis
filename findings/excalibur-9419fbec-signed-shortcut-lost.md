---
id: excalibur-9419fbec-signed-shortcut-lost
format: 2
title: Excalibur makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop filling for a maker with real code; posting the order on-chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  name: Excalibur
  code: verified
  code_url: https://etherscan.io/address/0x9419fbecfa0a9e38a96be2d818daa13dca72396e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91bc50bf233dfca1ffd166b15df7e6d6866ccc5b'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders with order() instead of signing them before their accounts take real code.
evidence_level: source
checks:
- id: signed-order
  source: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  file: Excalibur.sol
  line: 134
  has: orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user
  says: trade() takes an order posted on-chain or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  file: Excalibur.sol
  lines:
  - 125
  - 129
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  file: Excalibur.sol
  line: 149
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts an order the caller posted on-chain without a signature
  for:
  - what
- id: withdraw
  source: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  file: Excalibur.sol
  lines:
  - 98
  - 103
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller its own balance with no signature
  for:
  - what
  - whose
- id: deposits
  source: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  file: Excalibur.sol
  line: 94
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH the contract holds is credited to its depositors
  for:
  - whose
- id: state
  call: '0x9419fbecfa0a9e38a96be2d818daa13dca72396e'
  fn: tradeState()(bool)
  is: true
  says: deposits are open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9419fbec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Excalibur exchange (verified): trade() fills an order its maker either posted with order() or
    signed with ECDSA, with no ERC-1271 path; order(), cancel and withdraw need no signature, so a maker with real
    code loses only the signed path. Holds 0.008751 ETH credited to depositors. PQ-19, re-rated LOW to INFORMATIONAL.
    Fix: makers moving to real code post orders with order(). Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() (Excalibur.sol:134) accepts orders[user][hash] or ecrecover==user; order() (125-129) posts without a signature, cancel/withdraw need none; no ERC-1271"
  claims: "6e2944d8afa7c927d1b13adda27b8af86cec8bd77bee96a28414a7a25d336405"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() accepts orders[user][hash] or ecrecover == user (Excalibur.sol:134) with no ERC-1271 path, and order(), cancelOrder and withdraw need no signature; deposits credited to callers re-read ok"
  claims: "6e2944d8afa7c927d1b13adda27b8af86cec8bd77bee96a28414a7a25d336405"
related: []
---

## What happens

Excalibur, an order-book exchange, fills an order if its maker posted it on-chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders; posting them on-chain, cancelling and withdrawing still work. An EIP-7702 delegation keeps signing.

## Evidence

- trade() in the [verified source](https://etherscan.io/address/0x9419fbecfa0a9e38a96be2d818daa13dca72396e#code) accepts an order posted with order() or one whose ECDSA signature recovers the maker.

## Reviewer notes

### Mechanism

trade() (lines 131-138) hashes the order and accepts it if orders[user][hash] is set or ecrecover of the signed-message hash equals user; tradeBalances then moves the maker's tokenGive balance to msg.sender. order() (lines 125-129) sets orders[msg.sender][hash] with no signature, so a maker with real code still posts orders directly. cancelOrder (lines 147-152) accepts the same two forms for msg.sender; an order the maker posted on-chain is cancelled without a signature. withdraw and withdrawToken (lines 98-119) pay the caller its own balance with no signature. No ERC-1271 path. At the block tradeState is true (deposits open; trade is not gated by it); the contract holds 0.008751 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: trade and cancelOrder have none (lines 134, 149).
- Ruled out: a lock: withdraw and withdrawToken take no signature, so nothing is locked for a maker with real code (lines 98-119).
- Ruled out: a rated issue: the recovery is a plain ecrecover with no fixed gas in this 0.4 source, and no other party acts on a signature that is checked later: a taker's trade checks the maker's signature in the same call.
- Ruled out: a pause: tradeState() is true at the block, and it gates only deposits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
