---
id: contract-4aea7cf5-entry-by-own-signature-only
format: 2
title: EtherDelta 1 makers with real code can no longer have orders filled
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a maker moving its own account to real code; its deposits stay withdrawable by direct
  call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  code: decompiled
  code_url: code/0xdddd24caa3ce6f676c1cd70f375444d2dacf4a7b5fdfdefa28118fd8da9c282a.sol
  copies: 12
  family: 2e0f2234d7bc886b1695b8148a38607f
  upgradeable: 'no'
value:
  usd: 397691
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: 'Makers: let orders fill or cancel them, and plan on no new orders, before moving the account to real code;
  withdrawals keep working.'
evidence_level: bytecode
checks:
- id: trade
  bytecode: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  has: 60019360a0818101949293601f19840193928390039091019190866161da5a03f11561000257505060206040510351600160a060020a031614801561051b575087431115
  says: trade calls precompile 1 (ecrecover), requires the recovered address to equal the order's maker and the
    block to be at most the expiry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ordersel
  selector: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  fn: order(address,uint256,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: 'the order function takes the maker''s v, r, s: it publishes a signed order'
  for:
  - what
- id: noorderbook
  selector: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  fn: orders(address,bytes32)
  absent: true
  says: no on-chain order mapping that a maker could set by a direct call
  for:
  - action
  - justification
  - what
- id: noorder6
  selector: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: no direct order function without a signature
  for:
  - what
- id: withdraw
  bytecode: '0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65'
  has: 6185025a03f1
  says: the ETH withdrawal forwards all gas but 0x8502, not a 2,300-gas stipend
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4aea7cf5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EtherDelta 1 (unverified): an order fills only on the maker''s own ECDSA signature and order() only
    logs, so a maker with real code gets no order filled; withdrawals forward full gas. Moved to entry-by-own-signature-only,
    PQ-21, INFORMATIONAL (candidate: unverified code). Refuter agreed with no objection.'
related: []
---

## What happens

EtherDelta 1 fills an order only when its ECDSA signature recovers to the maker named in the trade. It has no on-chain order book, so a maker whose account takes real code gets no order filled; an EIP-7702 delegation still works. Withdrawals are the maker's own call and forward all gas.

## Evidence

- [trade](https://etherscan.io/address/0x4aea7cf559f67cedcad07e12ae6bc00f07e8cf65#code) recovers the order signature with ecrecover and requires it to equal the order's maker.

## Reviewer notes

### Mechanism

trade (0x0a19b14a) hashes the order with the sha256 precompile, calls ecrecover (precompile 1) at 0x4f7, masks the result and requires it to equal the maker argument, then checks the expiry block. No CALLER comparison precedes or bypasses it. order (0x93f0bb51) takes v, r, s and only logs the order; there is no orders(address,bytes32) mapping and no 6-argument on-chain order function, so a maker cannot post an order by a direct call. withdraw (0x2e1a7d4d) pays msg.sender with a call that forwards gas minus 0x8502, not a 2,300-gas transfer; withdrawToken is also the holder's own call.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: a direct order path (PQ-19): no orders(address,bytes32) getter and no order(address,uint256,address,uint256,uint256,uint256) selector in the code.
- Ruled out: a 2,300-gas ETH exit: withdraw forwards all gas but 0x8502.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
