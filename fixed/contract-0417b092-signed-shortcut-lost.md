---
id: contract-0417b092-signed-shortcut-lost
format: 2
title: Ryoma LP holders lose signed approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder who moves to real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0417b092d6c48487554ebd9283ac73e381458949'
  code: bytecode
  code_url: https://etherscan.io/address/0x0417b092d6c48487554ebd9283ac73e381458949#code
  copies: 6
  family: 48bda34f25fe3f424090bbd30519542b
  upgradeable: 'no'
value:
  usd: 3430
  whose: users
  basis: held
activity:
  txs_90d: 191
impact: liveness
action: Tell LP holders to approve by a direct call instead of a signed permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0417b092d6c48487554ebd9283ac73e381458949'
  fn: name()(string)
  args: []
  is: Ryoma LP Token
  says: the token is named Ryoma LP Token
  for:
  - what
- id: permit
  selector: '0x0417b092d6c48487554ebd9283ac73e381458949'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x0417b092d6c48487554ebd9283ac73e381458949'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x0417b092d6c48487554ebd9283ac73e381458949'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the revert text ''UniswapV2: INVALID_SIGNATURE'' of permit''s signer check'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0417b092d6c48487554ebd9283ac73e381458949'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0417b092d6c48487554ebd9283ac73e381458949'
  is: '3433577482'
  says: the pair holds about 3,434 USDT of reserves
  for:
  - whose
- id: mint
  selector: '0x0417b092d6c48487554ebd9283ac73e381458949'
  fn: mint(address)
  says: liquidity providers deposit reserves and receive LP tokens
  for:
  - whose
- id: burn
  selector: '0x0417b092d6c48487554ebd9283ac73e381458949'
  fn: burn(address)
  says: LP token holders redeem their share of the reserves
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0417b092, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The Ryoma LP Token (RYMA/USDT,
    Uniswap V2 style) permit reverts unless the recovered signer is non-zero and equals the owner, with no ERC-1271
    path; a direct approve does the same. Its own reserves are about 3,430 USDT, held for liquidity providers. The
    refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result nonzero and equal to owner, else 'UniswapV2: INVALID_SIGNATURE' (bytecode at 0x1815-0x1855); approve 0x095ea7b3 present; no 1626ba7e"
  claims: "8bf4d5c85b3c8aa130420e4bf1edbc99589fb6f22abb68c16defb3a753329cba"
related: []
---

## What happens

This Ryoma LP token pair lets a holder grant an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [code](https://etherscan.io/address/0x0417b092d6c48487554ebd9283ac73e381458949#code) has permit, which reverts with "UniswapV2: INVALID_SIGNATURE" unless the recovered signer is the owner, and a plain approve.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (name Ryoma LP Token, token0 RYMA, token1 USDT). permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (STATICCALL preceded by GAS), and requires the recovered address to be non-zero and equal to owner, else reverts 'UniswapV2: INVALID_SIGNATURE'; on success it sets the allowance and emits Approval. approve(spender, value) sets the caller's allowance directly. Read from the bytecode and a decompilation; no ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS then STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: the five other addresses running this code are separate pairs with their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
