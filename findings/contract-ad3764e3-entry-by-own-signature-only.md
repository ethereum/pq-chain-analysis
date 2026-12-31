---
id: contract-ad3764e3-entry-by-own-signature-only
format: 2
title: Signed orders stop settling when a trader's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A caller with the trade role sends both orders; a trader whose account takes real code cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  code: bytecode
  code_url: https://etherscan.io/address/0xad3764e3d26d426b4cf9a842b4628e6a0d2592db#code
  copies: 1
value:
  usd: 200
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell traders to finish settling orders before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel-trade
  selector: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  fn: trade(bytes,uint8,bytes32,bytes32,bytes,uint8,bytes32,bytes32)
  says: the runtime code exposes trade(bytes,uint8,bytes32,bytes32,bytes,uint8,bytes32,bytes32)
  for:
  - evidence-1
  - what
- id: role-gate
  bytecode: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  has: 610b913360408051908101604052600581527f747261646500000000000000000000000000000000000000000000000000000060208201526107df56
  says: 0x4683c559 requires the caller to hold the trade role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  has: 5160208103908084039060008661646e5a03f1151561
  says: the trade path calls ecrecover with all remaining gas and reverts when it fails
  for:
  - evidence-2
  - what
- id: compare
  bytecode: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  has: 8560200151600160a060020a0383811691161461280a57600080fd5b8460200151600160a060020a0382811691161461282657600080fd5b
  says: each recovered address is compared with the order user address and a mismatch reverts
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: tx
  tx: '0x2d0f6099edeae177f6565f48a82cdfd132dc445dbbe105ccc744dec2232f4cfa'
  to: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  ok: true
  says: a real trade transaction to the contract succeeded at block 6,475,670
  for:
  - whose
- id: no-1271
  bytecode: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xad3764e3d26d426b4cf9a842b4628e6a0d2592db'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad3764e3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. Unverified 0xad3764e3 (18,863
    bytes): selector 0x4683c559 is trade(bytes,uint8,bytes32,bytes32,bytes,uint8,bytes32,bytes32); its body requires
    the caller to hold the "trade" role (0xb55-0xb90), parses the two orders via delegatecall to the slice library
    0x1bfe712f, recovers each signer with ecrecover (CALLs at 0x272f/0x27d8) and compares the result with the order''s
    user address (0x27ef-0x2826). A real tx 0x2d0f6099... from 0x58f89f92 succeeded at block 6,475,670. No ERC-1271
    selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "675fdf226c81520f8125f12dcd153cdadb51f9db6cacb7832597e88cee33d78c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: each recovered address is compared with its order's user, and only a trade-role holder can send; no contract-signature path; a real trade succeeded."
  claims: "4727ba8cc2b8c64eaba817ee188b155566f200ca14108e31ab04cfe8e1846384"
related: []
---

## What happens

The trade function 0x4683c559 takes two orders with one signature each, recovers each signer with ecrecover and compares it with the order's user address. A caller holding the trade role sends the settlement, so the signer cannot vouch; a 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0xad3764e3d26d426b4cf9a842b4628e6a0d2592db#code) exposes trade(...) with two signatures and requires the caller to hold the trade role.
- The [trade path](https://etherscan.io/address/0xad3764e3d26d426b4cf9a842b4628e6a0d2592db#code) recovers each signer with ecrecover and compares it with the order's user address, reverting on a mismatch.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0xad3764e3 (18,863 bytes). The dispatcher exposes trade(bytes,uint8,bytes32,bytes32,bytes,uint8,bytes32,bytes32) (0x4683c559). Its body builds the role string "trade" with CALLER and calls a role check (0xb55-0xb90), reverting when the caller lacks the role. It parses the two serialized orders through a delegatecall to the slice library 0x1bfe712f14ecaf891e0919172192e56e621bce9a, then builds each order hash and calls ecrecover with all remaining gas (CALL at 0x272f and 0x27d8; the same helper at 0x14fa checks the s-value bound), reverting when the call fails. After each recovery it compares the recovered address with the order's user address (0x27ef-0x2826) and reverts on a mismatch. The settlement moves internal balances. The trade role holder sends the call, not the signer, so the signer's code does not run in the transaction. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the comparison fails. A real transaction from 0x58f89f92 called 0x4683c559 and succeeded at block 6,475,670.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: settling needs both signed orders; the role holder only submits them.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that settles the orders.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards gasleft() less a fixed amount; no replay is listed (ecrecover).
- Ruled out: An unused address: a real trade transaction succeeded (tx).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
