---
id: contract-cb5a53f7-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes the logic as real code; its holder can keep the delegation first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb5a53f71b78b3f1e8019d9fdfac95ecca03c420'
  code: decompiled
  code_url: code/0x8defab6f6f57759b6e21f859e9a33f3aa0e6ea4dac075f68a3d81964f7412d72.sol
  copies: 2
  family: '0x1301f5796f20ac4d1d58598c7de852a520f3f2180a0f441f86dd72f48b0ed230'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xcb5a53f71b78b3f1e8019d9fdfac95ecca03c420'
  is: delegation
  target: '0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab'
  says: the account's code is an EIP-7702 delegation to the logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab'
  has: 60015afa
  says: the logic calls the ecrecover precompile (address 1) with a STATICCALL
  for:
  - evidence-2
  - what
- id: selfcmp
  bytecode: '0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab'
  has: 73ffffffffffffffffffffffffffffffffffffffff30911603
  says: the logic compares a recovered address with ADDRESS (the account itself)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revert
  bytecode: '0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab'
  has: 5b7f5cd5d233
  says: when the comparison differs the logic jumps to a revert with a custom error
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb5a53f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account''s signed calls stop if it takes its delegate logic as real code. PQ-20 INFORMATIONAL
    (a migration notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, recover, selfcmp and revert checks pass: account delegates to 0xef40ac.. whose ecrecover result is compared with ADDRESS and reverts otherwise; fits PQ-20, delegation keeps working."
  claims: "04bf7f3da8c71b1e860fd6aa5e8b85fdff03472ef107a87c413019a1294d2678"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the logic staticcalls precompile 1 and compares recovery with ADDRESS, reverting on mismatch; its isValidSignature is the same own-key check; no other finding filed."
  claims: "c08dea64d6b7b19af70568c2c4e5743828aabc21733209e60673ba474ad7083b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "d7a79ab670a00d238dedfe3d36ba00ff59a717b73641568f05f6025ca17d09aa"
related: []
---

## What happens

This account is an EIP-7702 delegation to unverified logic that runs a signed call only when the signature recovers to the account's own address. If the account takes real code, the recovery returns nothing and its signed calls stop; an EIP-7702 delegation keeps working.

## Evidence

- The account's [code page](https://etherscan.io/address/0xcb5a53f71b78b3f1e8019d9fdfac95ecca03c420#code) shows a delegation to the logic at 0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab.
- The logic's [bytecode](https://etherscan.io/address/0xef40acdb728e0feabafb07ab89bd0cdc9d3d7fab#code) calls ecrecover and reverts unless the result is its own address.

## Reviewer notes

### Mechanism

The account's code is a delegation to 0xef40ac..7fab. In that logic the signed-call function (selector 0x143ca9b0) recovers the signature with ecrecover (STATICCALL to address 1), compares the result with ADDRESS and jumps to a revert when they differ (decoded from bytecode at offsets 0x0de3-0x0df0 and 0x07d1). Read from the bytecode and a decompiler, the logic has one STATICCALL and no ERC-1271 call to the signer, and no stored key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: A stored key or an ERC-1271 call for a signer with code: the logic has one STATICCALL (to address 1) and no storage compare of the signer, read from the bytecode.
- Ruled out: Holdings: not claimed; the card says nothing about what the account holds.
- Ruled out: The latest traced call of the signed-call function reverted; not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
