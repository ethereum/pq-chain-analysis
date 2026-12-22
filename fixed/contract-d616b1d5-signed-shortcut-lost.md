---
id: contract-d616b1d5-signed-shortcut-lost
format: 2
title: 123swap LP token holders with real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  code: bytecode
  code_url: https://etherscan.io/address/0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d#code
  copies: 2
  family: 8f592d0aa0f0e4fba6feec65b816834f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell LP holders to approve directly, not by signed permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  bytecode: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with UniswapV2: INVALID_SIGNATURE when the recovered signer is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: name()(string)
  is: 123swap LP Token
  says: the token is named 123swap LP Token
  for:
  - what
- id: t0
  call: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: t1
  call: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d'
  fn: totalSupply()(uint256)
  is: '873922193'
  says: LP tokens are outstanding, held by liquidity providers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d616b1d5-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bytecode of a UniswapV2-style pair (decompiled): permit (0xd505accf) recovers the
    signer of an EIP-712 Permit message and reverts with ''UniswapV2: INVALID_SIGNATURE'' unless it equals the owner
    named in the call; then it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly.
    No ERC-1271 fallback. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and
    the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UniswapV2-style LP token: permit recovers ECDSA signer and must equal owner, no ERC-1271 selector, direct approve exists; all checks pass and PQ-19 INFORMATIONAL fits the rules."
  claims: "d8c21bce3e048c7914023188c45e44c3448b3287fae46399bbd4ebda232d0fcf"
related: []
---

## What happens

This 123swap USDC/WETH pool's LP token lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- The [code](https://etherscan.io/address/0xd616b1d5fd22c73bf0a7513f2e27c0e36fee9b5d#code) has permit, approve and the signature check's revert text.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair (decompiled): permit (0xd505accf) recovers the signer of an EIP-712 Permit message and reverts with 'UniswapV2: INVALID_SIGNATURE' unless it equals the owner named in the call; then it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly. No ERC-1271 fallback.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas for the recovery: the scanner found no constant gas for it.
- Ruled out: an ERC-1271 path: the code has only the ECDSA comparison in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
