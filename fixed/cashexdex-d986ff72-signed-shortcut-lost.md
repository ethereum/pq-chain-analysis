---
id: cashexdex-d986ff72-signed-shortcut-lost
format: 2
title: CashexDex makers whose accounts take real code lose signed orders
status: candidate
severity: INFORMATIONAL
justification: Signed orders stop matching once a maker's account takes real code; orders placed on chain still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  name: CashexDex
  code: verified
  code_url: https://etherscan.io/address/0xd986ff72c4ab509fd50b405d85e32dc68e655eb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56bb2fc92c6ad05aa9a60db56afa50a4de785471'
value:
  usd: 978
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask makers whose accounts take real code to place their orders on chain with order() instead of signing
  them.
evidence_level: source
checks:
- id: trade-sig
  source: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  file: CashexDex.sol
  line: 145
  has: (orders[user][hash] || ecrecover(
  says: trade accepts an order stored on chain or an ECDSA signature by the maker
  for:
  - evidence-1
  - justification
  - what
- id: order-direct
  source: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  file: CashexDex.sol
  lines:
  - 130
  - 137
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order on chain without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  file: CashexDex.sol
  line: 207
  has: require (orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the caller's on-chain order without a signature
  for:
  - what
- id: withdraw-transfer
  source: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  file: CashexDex.sol
  line: 100
  has: msg.sender.transfer(withdrawAmount);
  says: ETH withdrawal is a 2,300-gas transfer
  for:
  - notes
- id: no-1271
  bytecode: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: fee-account
  call: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  fn: feeAccount()(address)
  args: []
  is: '0x56bb2fc92c6ad05aa9a60db56afa50a4de785471'
  says: the fee account
  for:
  - whose
- id: fee-balance
  call: '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x56bb2fc92c6ad05aa9a60db56afa50a4de785471'
  is: '541800000000000000'
  says: the fee account is credited 0.5418 ETH
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd986ff72c4ab509fd50b405d85e32dc68e655eb7'
  is: '542000000000000000'
  says: the contract holds 0.542 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d986ff72, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the only ETH exit is a 2,300-gas transfer (withdraw line 100), so impact should be funds-locked;
    whose: 0.5418 of 0.542 ETH is the feeAccount''s balance (the admin, an EOA), so whose should be operator (the
    card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CashexDex (verified, EtherDelta-style): trade fills an order its maker stored on chain with order()
    or signed with ECDSA (no ERC-1271), so a maker with real code loses only signed orders. Re-rated from LOW to
    INFORMATIONAL PQ-19, as the author found and the refuter agrees. The card check rejected the first text''s funds-locked
    impact: withdraw pays by a 2,300-gas transfer, but a maker''s ETH can also leave through an order placed on
    chain with no signature, so the impact is liveness.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 130-137, 145, 207 and the absent ERC-1271 selector back a PQ-19 signed-order shortcut with on-chain order/cancel kept; liveness fits since ETH can still leave via direct-call orders and token withdrawals, and operator whose is backed by the fee-account balance."
  claims: "f5897968f487c92c2a88e7cc57275f87d99c59b38ab3e8b5490a008c79d7bd43"
related: []
---

## What happens

CashexDex fills an order when its maker placed it on chain or signed it with ECDSA. A maker with real code can no longer sign orders but can still place or cancel them on chain; an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0xd986ff72c4ab509fd50b405d85e32dc68e655eb7#code) accepts an order stored on chain by its maker or an ECDSA signature that recovers to the maker.
- [order](https://etherscan.io/address/0xd986ff72c4ab509fd50b405d85e32dc68e655eb7#code) lets a maker store an order on chain with a direct call, with no signature.

## Reviewer notes

### Mechanism

trade (lines 139-153) hashes the order and requires orders[user][hash] or an ecrecover of the signed-message hash equal to user; availableVolume (line 178) repeats the test. order (lines 130-137) sets orders[msg.sender][hash] by a direct call. cancelOrder (line 207) accepts the caller's stored order or its signature. Recovery forwards all gas; there is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder use ecrecover only (lines 145, 178, 207).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call.
- Ruled out: funds-locked: withdraw pays ETH by a 2,300-gas transfer (line 100), but a maker's ETH can also leave through an order placed on chain with no signature, so not every other path needs the signature.

### Questions

- The contract had no calls in the 90 days to the block (a lead from the study's data, not backed by a check here); is it still used?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
