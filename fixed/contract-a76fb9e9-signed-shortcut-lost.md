---
id: contract-a76fb9e9-signed-shortcut-lost
format: 2
title: Delioswap USDC-WETH LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa76fb9e98039fd3289261bbdeabd5370f4179bf3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 251
  basis: held
activity:
  txs_90d: 212
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: name()(string)
  is: Delioswap
  says: the liquidity token's name is Delioswap
  for:
  - what
- id: symbol
  call: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: symbol()(string)
  is: DSP-Liquidity
  says: the token's symbol is DSP-Liquidity, a liquidity token
  for:
  - what
- id: token0
  call: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's first token is USDC
  for:
  - what
- id: token1
  call: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: supply
  call: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: totalSupply()(uint256)
  is: 2893746516196
  says: 'the liquidity token has a supply at this address: it is in use here'
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  is: 125749087
  says: the pool holds 125.749087 USDC
  for:
  - notes
- id: permit-fn
  selector: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 5afa158015611cdc57
  says: permit calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1cca) and reverts if the
    call fails
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590611d5757508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611dc257
  says: permit requires the recovered address to be non-zero and equal to the owner argument before it sets the
    allowance (0x1d08-0x1d5b)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 44656c696f7377617056323a20494e56414c49445f5349474e4154555245
  says: 'the failed comparison reverts with DelioswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-approve
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 5b611dcd89898961259c56
  says: after the comparison permit jumps to the internal approve at 0x259c with owner, spender and value
  for:
  - evidence-2
- id: approve-body
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 5b6000610df233848461259c56
  says: approve (0xde5) calls the same internal approve at 0x259c with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0xa76fb9e98039fd3289261bbdeabd5370f4179bf3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a76fb9e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Delioswap USDC-WETH pair (unverified Uniswap V2-style): permit accepts only an ECDSA signature
    recovering the holder, with no ERC-1271 path, and approve sets the same allowance by a direct call. Re-rated
    from LOW to INFORMATIONAL PQ-19 on the same root issue: a holder whose account takes real code loses only permit.
    The refuter agreed; the pool''s own reserves (~$251) are not at stake.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks re-run at the block show permit requires ecrecover == owner with no ERC-1271 selector, and approve reaches the same internal approve (0x259c) with CALLER as owner"
  claims: "aa66dfe9385b6ca409fcd3cf9c40ad7e86cfa47dae45dea584baa25d17348f10"
related: []
---

## What happens

This Delioswap USDC-WETH pool's liquidity token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xa76fb9e98039fd3289261bbdeabd5370f4179bf3#code) reverts with "DelioswapV2: INVALID_SIGNATURE" unless the recovered address equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa76fb9e98039fd3289261bbdeabd5370f4179bf3#code) sets the caller's own allowance, through the same step permit ends in, without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode at block 26,438,999; it is a Uniswap V2 pair under the Delioswap name. permit (selector 0xd505accf, body from offset 0x1b0c) reverts with "Delioswap: EXPIRED" when the deadline has passed, increments the holder's nonce (slot 4), builds the EIP-712 digest with PERMIT_TYPEHASH and the stored domain separator (slot 3), and calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1cca). It then requires the recovered address to be non-zero and equal to the owner argument (0x1d08-0x1d5b), else it reverts with "DelioswapV2: INVALID_SIGNATURE", and jumps to the internal approve at 0x259c, which writes the allowance (slot 2) and logs Approval. approve (selector 0x095ea7b3, body at 0xde5) calls the same internal approve with CALLER as the owner. permit takes no lock and no pause flag; only the deadline gates it. Under EIP-8151 the recovery returns nothing for an owner with real code, so its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the permit body from 0x1b0c to 0x1dcd makes no call but the precompile.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS then STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a closed or unused path: permit has no lock or pause; the pool holds 125.749087 USDC and 0.0696 WETH and its liquidity token has a supply of 2,893,746,516,196 base units at the block.
- Ruled out: a proxy or another implementation: the EIP-1967 implementation slot is empty, and the dossier lists no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
