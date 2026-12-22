---
id: degens-88888888-entry-by-own-signature-only
format: 2
title: Degens makers whose accounts take real code can no longer post orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; its positions still settle by direct calls.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  name: Degens
  code: verified
  code_url: https://etherscan.io/address/0x8888888883585b9a8202db34d8b09d7252bfc61c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 39730
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell makers to stop posting orders before moving their accounts to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: sig
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 176
  has: require(ecrecoverPacked(signatureHash, packed[2], packed[3]) == o.maker, "DERR_INVALID_ORDER_SIGNATURE");
  says: every order's signature must recover to its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selftrade
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 557
  - 558
  has: if (msg.sender == o.maker) {
  says: a maker calling directly cannot fill its own order
  for:
  - justification
  - what
- id: claimfin
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 389
  has: function claimFinalized(uint matchId, uint256[] calldata targets) external {
  says: a finalized match pays out by a direct call without a signature
  for:
  - justification
- id: pull
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 450
  has: transferFrom(addr, address(this), uint(-1 * delta))
  says: the tokens held are pulled from traders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-88888888, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Degens: every order must recover to its maker and a maker cannot fill its own order by direct call
    (cancelAll, claim and taking stay direct). Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL; the graders''
    signatures stay on the fixed-signer card of this address. Refuter agreed.'
related: []
---

## What happens

Degens fills an order only if its ECDSA signature recovers to the maker named in it, and a maker cannot fill its own order. A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working.

## Evidence

- [unpackOrder](https://etherscan.io/address/0x8888888883585b9a8202db34d8b09d7252bfc61c#code) reverts unless ecrecover returns the order's maker.

## Reviewer notes

### Mechanism

trade and matchOrders (Degens.sol, lines 233-330) read every order through unpackOrder (lines 148-180), which recovers the EIP-712 or personal-sign hash and requires the maker (line 176). tradeCore refuses a fill when the caller is the maker (lines 557-558), so no direct path posts an order. A taker trades by its own call, cancel and cancelAll are direct calls, and settled positions pay out through claimFinalized (line 389) by token transfer, so a maker with real code keeps its existing positions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct order path (signed-shortcut-lost): every order is recovered in unpackOrder and the maker cannot fill its own order.
- Ruled out: grader signatures in claim (line 365): a separate fixed-signer card covers them; recoverFunds lets anyone settle at the cancel price after the recovery time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
