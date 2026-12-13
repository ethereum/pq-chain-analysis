---
id: contract-0ba13c9a-signed-shortcut-lost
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
  address: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ba13c9a91c7eec867736738e9fa265a02adaaa0#code
  copies: 24
  family: 85cadaf9248fc1e66810408eaf3f1f8f
  upgradeable: 'no'
value:
  usd: 12500
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  has: 855afa15801561180157
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  has: 6001600160a01b038116158015906118375750886001600160a01b0316816001600160a01b0316145b61188857
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - what
- id: approve
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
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
  bytecode: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  fn: name()(string)
  args: []
  is: Ichi LP Token
  says: the token's name is Ichi LP Token
  for:
  - what
- id: reserves
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  data: '0x0902f1ac'
  is: '0x000000000000000000000000000000000000000000000000000000000128abe700000000000000000000000000000000000000000000000000000b87283f80ee000000000000000000000000000000000000000000000000000000006afaf3db'
  says: 'getReserves: last updated at timestamp 1794831323, 16 November 2026'
  for:
  - what
- id: supply
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  fn: totalSupply()(uint256)
  args: []
  is: '15438452336'
  says: the LP token supply is 15,438,452,336 base units
  for:
  - whose
- id: zero-holds
  call: '0x0ba13c9a91c7eec867736738e9fa265a02adaaa0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 base units sit at the zero address; holders own the rest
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered==owner (cmp bytecode check), no ERC-1271 (no-1271 checks), and approve works by direct call (approve check); fits PQ-19."
  claims: "25aee127023d081722c7dd9386176ff3a619fa27f427cc58b5a4b3c670aee151"
related: []
---

## What happens

This Ichi LP Token pair accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code loses permit but can still call approve. The pair is in use: its reserves were last updated on 16 November 2026.

## Evidence

- [Runtime code](https://etherscan.io/address/0x0ba13c9a91c7eec867736738e9fa265a02adaaa0#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code, same code hash as the parent card's pair (read from the bytecode, the decompiler as a lead). permit (0xd505accf) builds the EIP-712 digest, recovers with the precompile given all remaining gas, and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: Unused address: its reserves were updated two days before the block and it holds WBTC (checks reserves, supply).
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: Different code: the code hash equals the parent's (check code-hash).
- Ruled out: No verified source on Etherscan or Sourcify, so the evidence is bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
