---
id: contract-21602190-signed-shortcut-lost
format: 2
title: NFT order makers and matchers whose accounts take real code lose signed orders
status: candidate
severity: INFORMATIONAL
justification: A maker or named matcher that moves to real code loses its signatures; makers can still send trades
  or re-list.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x21602190e9698e59a930b66d9eca6c82f83087cc#code
  copies: 2
  family: 2a21f23622a8d3817a466b8f3be0e8fa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to cancel open signed orders, and sellers to re-list without a matcher, before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  is: contract
  bytes: 20127
  says: the address holds the 20,127-byte unverified market code
  for:
  - notes
- id: buy-direct
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 86516001600160a01b031633146126d057
  says: the buy order's maker is compared with the caller, and a match skips the buy signature check (jump to 0x26d0)
    when they are equal
  for:
  - evidence-1
  - justification
  - what
- id: sell-direct
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 85516001600160a01b031633146128895760006001
  says: the sell order's maker is compared with the caller; the sell signature check is skipped (jump to 0x2889)
    when they are equal
  for:
  - evidence-1
  - justification
  - what
- id: buy-recover
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 87600001516001600160a01b0316816001600160a01b0316146126ce57
  says: the address the precompile returns must equal the buy order's maker (field 0), else the call reverts
  for:
  - evidence-2
  - justification
  - what
- id: maker-cancel
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 5b80516001600160a01b031633146118eb57
  says: an order is cancelled only by a direct call from its maker
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-sel
  selector: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  fn: owner()(address)
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: cancelled-map
  selector: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  fn: cancelledOrFinalized(bytes32)(bool)
  says: the code tracks cancelled or filled order hashes
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  is: 100000000000000
  says: the contract holds 0.0001 ETH at the block
  for:
  - notes
- id: tx-2023
  tx: '0xe1df6295aa6de9847b6d40cf40bd70c3535a859a05d4936ff271b4d243e56245'
  to: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  ok: true
  says: a 2023 match call (selector 0xfe70285d) to this contract that succeeded
  for:
  - evidence-3
- id: matcher-gate
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 60408601516001600160a01b031615612ad657
  says: when the sell order's matcher (field 2) is nonzero, the matcher check runs; no caller test precedes it
  for:
  - action
  - justification
  - what
- id: matcher-recover
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 87604001516001600160a01b0316816001600160a01b031614612ad357
  says: the address recovered from the Match signature must equal the sell order's matcher, else revert
  for:
  - justification
  - what
- id: matcher-msg
  bytecode: '0x21602190e9698e59a930b66d9eca6c82f83087cc'
  has: 6d617463686572207369676e617475726520646f65736e2774206d61746368
  says: the revert text "matcher signature doesn't match" is in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21602190, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the match also requires an ECDSA Match signature from the sell order''s matcher, with
    no direct-call bypass; the card should name this third signer; justification: not only makers lose out; a matcher
    with real code blocks every match naming it, direct calls included, so ''it can still trade by sending the match
    itself'' is false for such orders; action: should also tell sellers that orders naming a matcher need that matcher''s
    ECDSA key, and to cancel or re-list without a matcher before the  (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: an NFT order market where each maker signs its order
    with ECDSA or sends the trade itself, and cancels directly. Refuter objection resolved: a sell order that names
    a matcher also needs the matcher''s ECDSA signature with no direct alternative; title, justification, what happens
    and action now say so, with the refuter''s bytecode checks, and the matcher question is removed. Holdings question
    stays (candidate). Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: maker orders recover with ecrecover beside a direct send, and a named matcher's signature is required (bytecode checks); cancel is direct"
  claims: "e2cf53377f4aac1c53f8626665f7065864440050659290183f417b78e64be716"
related: []
---

## What happens

This NFT marketplace settles a buy order against a sell order; each order's maker either signs it with ECDSA or sends the trade itself. A maker whose account takes real code loses the signed path but can send the trade or cancel; a sell order naming a matcher also needs its ECDSA signature.

## Evidence

- [The match function](https://etherscan.io/address/0x21602190e9698e59a930b66d9eca6c82f83087cc#code) skips a maker's signature check when that maker sends the transaction.
- [The code](https://etherscan.io/address/0x21602190e9698e59a930b66d9eca6c82f83087cc#code) recovers each maker with ECDSA and never asks a maker's account through ERC-1271.
- [A trade in 2023](https://etherscan.io/tx/0xe1df6295aa6de9847b6d40cf40bd70c3535a859a05d4936ff271b4d243e56245) called this contract's match function and succeeded.

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.11). Selector 0xfe70285d takes a buy order, a sell order (EIP-712 type Order(address maker,address taker,address matcher,address authorizer,...), hashed with the value of slot 1), a match struct and three (v,r,s) signatures. After marking each order hash in the cancelledOrFinalized mapping (slot 2), it loads the order's maker and compares it with CALLER (0x25f8 buy, 0x27b1 sell); only when they differ does it call the ecrecover precompile with all gas (GAS before STATICCALL, address 1) on keccak(0x1901, slot 1, order hash) and require the result to equal the maker (0x266c, revert 'buy signature doesn't match'). The sell side is the same. Selector 0x39a270c1 cancels an order only when CALLER is its maker (0x1886). When both orders name the same non-zero matcher (field 2, compared at 0x33a2), a matcher signature over the match is required with no CALLER bypass (0x296d-0x2a88); selector 0x8a67a973 lets the matcher cancel a match by direct call (0x1f3f). When the authorizer field is set, the trade is stored (slot-3 mapping) and selectors 0x7c6a772d and 0xc28d36dd release it to the stored parties on a direct call from a stored address (0x1c01, 0x228a), with no signature. No owner, admin or upgrade path appears in the selector table.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code holds neither 1626ba7e nor the legacy 20c13b0b, and no EXTCODESIZE branch precedes the recovery.
- Ruled out: a fixed gas budget for the precompile: the STATICCALL to address 1 forwards GAS, so the 6,100-gas price breaks nothing by itself.
- Ruled out: the old row note (a zkLink ChangePubKey template): the code at this address is an NFT order-matching market, not zkLink; this card describes the code that runs here.
- Ruled out: a lost exit: cancelling an order, cancelling a match and releasing a stored trade are direct calls checked against CALLER, with no signature.
- Ruled out: fee and seller payouts in ETH use 2,300-gas transfers; this does not depend on EIP-8151 and is not part of this notice.

### Questions

- Does the contract hold NFTs or open stored trades (slot-3 entries) at the block? Only its logs and token transfer lists show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
