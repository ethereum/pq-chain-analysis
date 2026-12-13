---
id: contract-3bab83c7-signed-shortcut-lost
format: 2
title: Ichi LP Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bab83c78c30ac4c082b06bd62587f1e31172f8f#code
  copies: 24
  family: 85cadaf9248fc1e66810408eaf3f1f8f
  upgradeable: 'no'
value:
  usd: 117117
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  has: 855afa15801561180157
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  has: 6001600160a01b038116158015906118375750886001600160a01b0316816001600160a01b0316145b61188857
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - what
- id: approve
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  fn: name()(string)
  args: []
  is: Ichi LP Token
  says: the token's name is Ichi LP Token
  for:
  - what
- id: reserves
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  data: '0x0902f1ac'
  is: '0x0000000000000000000000000000000000000000000000000000cd10edb5834b00000000000000000000000000000000000000000000000384ad0f860087736b000000000000000000000000000000000000000000000000000000006af6ca27'
  says: 'getReserves: the reserves were last updated at timestamp 1794558503, 13 November 2026'
  for:
  - what
- id: supply
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  fn: totalSupply()(uint256)
  args: []
  is: '119561365436874493'
  says: the LP token supply is 119,561,365,436,874,493 base units
  for:
  - whose
- id: zero-holds
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 of them sit at the zero address; holders own the rest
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered==owner (cmp, rec) and reverts otherwise; approve works by direct call, no ERC-1271 (no-1271 checks); pair in use per reserves; no other card"
  claims: "6e0a7552b985fa5fdc35151e414adb5886c94a5e66bce73ab993d53a5d038994"
related: []
---

## What happens

This Ichi LP Token pair accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code loses permit but can still call approve. The pair is in use: its reserves were last updated on 13 November 2026.

## Evidence

- [Runtime code](https://etherscan.io/address/0x3bab83c78c30ac4c082b06bd62587f1e31172f8f#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (name Ichi LP Token, symbol ichiLP; token1 WETH), same code hash as the filed Ichi LP Token card. permit (0xd505accf) recovers with the precompile given all gas and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key reading: the recovered address must equal the owner named in the call, and that owner can approve directly.
- Ruled out: Dormant like the filed copy: this address updated its reserves in November 2026 and holds 64.9 WETH.
- Ruled out: No verified source on Etherscan or Sourcify; judged from bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
