---
id: taalpair-0eff6a9f-signed-shortcut-lost
format: 2
title: Taal pair share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; holders can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7'
  name: TaalPair
  code: verified
  code_url: https://etherscan.io/address/0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7#code
  copies: 14
  family: cb55ac2fd0987efa85d8ed1db2fda65e
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not permit, once your account moves to real code.
evidence_level: source
checks:
- id: permit
  source: '0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7'
  file: TaalPair.sol
  lines:
  - 138
  - 139
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Taal: INVALID_SIGNATURE'');'
  says: permit accepts only a signature that recovers to the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7'
  file: TaalPair.sol
  lines:
  - 111
  - 112
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7'
  fn: totalSupply()(uint256)
  is: 0
  says: no pair shares exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eff6a9f-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (lines 129-141) builds the EIP-712 digest, recovers it with ecrecover and requires the
    result to be nonzero and equal to owner, then calls _approve. approve (lines 111-114) calls _approve for msg.sender
    with no signature. totalSupply is 0 at the block, so no holder has a share today. INFORMATIONAL PQ-19 (was LOW),
    as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms permit requires ecrecover == owner (no ERC-1271, no fixed gas) beside a direct approve; PQ-19, INFORMATIONAL, liveness fit the rules; totalSupply 0 re-read at the block."
  claims: "0d2303b55ebd4c47aa6b2984dd8b0f89119797495ee33f28a991e9624664428d"
related: []
---

## What happens

This Taal liquidity pair lets a share holder approve a spender by signed permit, checked with ECDSA against the named owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No pair shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0eff6a9fbcebec4257e44115b3048bd4f8215eb7#code) requires the recovered address to equal the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (lines 129-141) builds the EIP-712 digest, recovers it with ecrecover and requires the result to be nonzero and equal to owner, then calls _approve. approve (lines 111-114) calls _approve for msg.sender with no signature. totalSupply is 0 at the block, so no holder has a share today.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 138-139).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas (line 138).
- Ruled out: other addresses run this code; their state is their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
