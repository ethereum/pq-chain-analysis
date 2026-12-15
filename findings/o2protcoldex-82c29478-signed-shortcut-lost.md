---
id: o2protcoldex-82c29478-signed-shortcut-lost
format: 2
title: o2protcolDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; placing the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82c294782dc106e763a7489755c18b71ab69014b'
  name: o2protcolDEX
  code: verified
  code_url: https://etherscan.io/address/0x82c294782dc106e763a7489755c18b71ab69014b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to place orders on chain with order() before moving their accounts to real code.
evidence_level: source
checks:
- id: sigtrade
  source: '0x82c294782dc106e763a7489755c18b71ab69014b'
  file: o2protcolDEX.sol
  line: 260
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an on-chain order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x82c294782dc106e763a7489755c18b71ab69014b'
  file: o2protcolDEX.sol
  line: 252
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker place the order on chain by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcancel
  source: '0x82c294782dc106e763a7489755c18b71ab69014b'
  file: o2protcolDEX.sol
  line: 312
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the on-chain order or an ECDSA signature by the caller
  for:
  - what
- id: sel-order
  selector: '0x82c294782dc106e763a7489755c18b71ab69014b'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() is in the runtime code
  for:
  - notes
- id: gas
  bytecode: '0x82c294782dc106e763a7489755c18b71ab69014b'
  has: 8186865af1
  says: calls take their gas from the GAS opcode, not a constant
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-82c29478, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: o2protcolDEX (EtherDelta copy): trade and cancelOrder accept an on-chain order or the maker''s
    ECDSA signature (no ERC-1271); order() stays a direct path, withdrawals need no signature. LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections. Not settled here: anything outside the signed path.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "34d7e144989b44301eb0b8a6400fafbb5d791fffce7bcf4c8a24ed1f23a0181f"
related: []
---

## What happens

This exchange fills a maker's order when the maker placed it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders and cancels; orders placed on chain still trade and cancel, and an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0x82c294782dc106e763a7489755c18b71ab69014b#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade (line 260) accepts an order when orders[user][hash] is set or when ecrecover of the signed hash equals user, and also requires block.number <= expires and that the fill stays within amountGet (lines 261-262). order (lines 250-254) sets orders[msg.sender][hash] by a direct call from the maker. cancelOrder (line 312) accepts the same two forms for msg.sender; availableVolume (line 296) is a view with the same test. Deposits and withdrawals (lines 218-244) are direct calls by the user; withdraw sends ETH with call.value and all gas (line 226). No pause flag, role check or other guard sits on the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: trade, availableVolume and cancelOrder compare ecrecover with the maker and ask no contract (lines 260, 296, 312).
- Ruled out: funds locked: withdraw and withdrawToken are direct calls by the depositor with no signature (lines 223-244).
- Ruled out: a fixed gas amount for the recovery: every CALL in the runtime code takes its gas from the GAS opcode (bytecode 8186865af1 before the precompile calls).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is fixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
