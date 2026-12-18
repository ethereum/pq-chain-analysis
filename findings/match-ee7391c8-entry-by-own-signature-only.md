---
id: match-ee7391c8-entry-by-own-signature-only
format: 2
title: 'Opium Match: makers whose accounts take real code cannot sign orders'
status: confirmed
severity: INFORMATIONAL
justification: A maker that moves to real code can no longer have orders filled here; it can still cancel them by
  a direct call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  name: Match
  code: verified
  code_url: https://etherscan.io/address/0xee7391c8a24e256ef73108caaf8d806d501e649c#code
  copies: 2
  family: 768064ceb0186931fe58471c90d49968
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers that an account with real code cannot sign orders on this matcher; an EIP-7702 delegation still
  works.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: create-buy
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3640
  has: validateSignature(orderHashes[0], _buyOrder);
  says: create checks the buy order signature
  for:
  - evidence-1
  - what
- id: create-sell
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3644
  has: validateSignature(orderHashes[1], _sellOrder);
  says: create checks the sell order signature
  for:
  - what
- id: swap-left
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3891
  has: validateSignature(orderHashes[0], _leftOrder);
  says: swap checks the left order signature
  for:
  - evidence-1
  - what
- id: validate-call
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3499
  has: verifySignature(orderHash, _order.signature, _order.makerAddress)
  says: the signature is checked against the maker
  for:
  - evidence-1
  - what
- id: verify-sig
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3343
  has: function verifySignature(bytes32 _hash, bytes memory _signature, address _address) internal view returns
    (bool) {
  says: signature verification
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3380
  has: return ecrecover(_hash, v, r, s);
  says: plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cancel-maker
  source: '0xee7391c8a24e256ef73108caaf8d806d501e649c'
  file: Match.sol
  line: 3438
  has: require(msg.sender == _order.makerAddress, ERROR_MATCH_CANCELLATION_NOT_ALLOWED);
  says: the maker cancels by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - action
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
- who: r-ee7391c8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to entry-by-own-signature-only (PQ-21): Opium Match create (Match.sol 3610) and swap (3871)
    fill orders only after validateSignature (3640, 3644, 3891, 3895), which recovers the maker with plain ecrecover
    (3380) and compares it with makerAddress (3348); no ERC-1271 selector in the runtime code. No direct call opens
    a position without the order signature, so this is not a signed shortcut with a direct twin (PQ-19); the signature
    lets the maker enter a position, as on the filed Opium SwaprateMatch cards. cancel (3437) lets the maker cancel
    by a direct call (3438). INFORMATIONAL. Draft written by the reader; the refuter agreed with no objection, and
    the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create and swap validate both orders' signatures (3640, 3644, 3891, 3895) via verifySignature against makerAddress with plain ecrecover at 3380; cancel at 3437 is the maker's direct call; no ERC-1271 selector"
  claims: "007fcad64021117aa8fa3e4daf7dda0dfc7bff0be4f7e113e0365dd574c29ba2"
related: []
---

## What happens

This Opium matcher opens or swaps positions only if both makers signed their orders with ECDSA. A maker whose account takes real code can no longer have orders filled here; an EIP-7702 delegation still works, and the maker can still cancel its orders by a direct call.

## Evidence

- [create](https://etherscan.io/address/0xee7391c8a24e256ef73108caaf8d806d501e649c#code) and swap check each order with validateSignature, which requires the ECDSA signer to equal the order's maker; there is no ERC-1271 path.
- [cancel](https://etherscan.io/address/0xee7391c8a24e256ef73108caaf8d806d501e649c#code) lets a maker cancel its own order by a direct call, with no signature.

## Reviewer notes

### Mechanism

create (Match.sol 3610) and swap (3871) check both orders with validateSignature (3640, 3644, 3891, 3895): an order not yet verified must carry a signature that verifySignature (3343) recovers with a plain ecrecover (3380) and compares with the order's makerAddress (3348); otherwise the call reverts (3501). Under EIP-8151 a maker whose account has real code recovers to no address, so its orders fail; neither ERC-1271 selector is in the runtime code. No function lets a maker open a position by a direct call without its order signature. cancel (3437) lets the maker cancel its own order by a direct call (3438). The old row named this a signed shortcut (PQ-19), but no direct twin of the signed order exists, and the signature lets the maker enter a position, so the row is PQ-21.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: neither selector is in the runtime code.
- Ruled out: a direct way to open a position: create and swap both require the order signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
