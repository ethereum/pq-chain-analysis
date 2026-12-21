---
id: contract-c6b2e248-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6b2e2483948b698c72b217e35641f9dfe5d4889#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 244
  basis: held
activity:
  txs_90d: 216
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the standard EIP-2612 Permit struct
  for:
  - what
- id: recover
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit staticcalls address 1, the ecrecover precompile, with all remaining gas (GAS, STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 6001600160a01b038116158015906121125750886001600160a01b0316816001600160a01b0316145b61215e57
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert on a mismatch carries the text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 5b6121698989896127e556
  says: after the match, permit calls the allowance routine at 0x27e5 with owner, spender and value
  for:
  - evidence-2
  - what
- id: approve-body
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 5b6000610edf3384846127e5
  says: approve calls the same allowance routine with CALLER as the owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the pool's first token is USDC
  for:
  - what
- id: token1
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: supply
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: totalSupply()(uint256)
  is: 3872983346207
  says: the pool has liquidity shares outstanding
  for:
  - what
- id: burnt
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds only the minimum liquidity
  for:
  - notes
- id: factory
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: factory()(address)
  is: '0x68b35bAEc7db54028bacE32aE0eD927149E6C1fE'
  says: the pair's factory is 0x68b3...c1fe
  for:
  - notes
- id: uni-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0xB4e16d0168e52d35CaCD2c6185b44281Ec28C9Dc'
  says: Uniswap's own factory has another USDC/WETH pair
  for:
  - notes
- id: nonce-used
  call: '0xc6b2e2483948b698c72b217e35641f9dfe5d4889'
  fn: nonces(address)(uint256)
  args:
  - '0x6a4b25c58173976c4a2bd2151028c3759a1eadd3'
  is: 1
  says: one holder has used permit here once
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6b2e248, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2-style USDC/WETH pair (factory 0x68b3…c1fe): permit recovers by ECDSA
    and requires the owner, no ERC-1271 path; approve sets the same allowance directly. Re-rated from LOW to INFORMATIONAL
    PQ-19 on the same root issue: a holder whose account takes real code loses only permit. The refuter agreed;
    the pool''s ~$244 (168.25 USDC, 0.0422 WETH) is not at stake.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks re-run at the block show permit requires ecrecover == owner with no ERC-1271 selector, and approve calls the same allowance routine (0x27e5) with CALLER as owner"
  claims: "cfee3288a6a3c64a882635317fa77c862a5c495c28dbc9c6e4859fcab99e0f53"
related: []
---

## What happens

This USDC/WETH pool lets a holder of its liquidity shares approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc6b2e2483948b698c72b217e35641f9dfe5d4889#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc6b2e2483948b698c72b217e35641f9dfe5d4889#code) sets the caller's own allowance without a signature, through the same routine permit uses.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The address is a pair of the Uniswap V2 design (token name Uniswap V2, revert text UniswapV2: INVALID_SIGNATURE) for USDC and WETH, made by factory 0x68b3...c1fe, not by Uniswap's own factory, whose USDC/WETH pair is another address. permit (selector 0xd505accf) checks the deadline, hashes the EIP-2612 permit struct with the holder's nonce (slot 4 mapping, incremented) and the stored domain separator (slot 3), and staticcalls address 1 with all remaining gas. It requires the recovered address to be non-zero and equal to the owner argument, else it reverts with UniswapV2: INVALID_SIGNATURE, and then calls the allowance routine at 0x27e5 with (owner, spender, value). approve (0x095ea7b3) calls the same routine with CALLER as the owner. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; an account with an EIP-7702 delegation still recovers. The holder keeps approve, and transfer, as direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a gas amount fixed in the code: the precompile call is GAS then STATICCALL, so all remaining gas is forwarded; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: another signed function: the scan counts one call to the precompile in this code, and the bytecode holds one sequence of that shape, the one inside permit.
- Ruled out: an unused copy: totalSupply() is 3,872,983,346,207 base units of shares, of which the zero address holds only the 1,000 minimum liquidity; the dossier counts 216 transactions calling it in the 90 days to the block.
- Ruled out: Uniswap as the team to contact: Uniswap's factory returns 0xb4e1...c9dc for USDC/WETH, and this pair's factory() is 0x68b3...c1fe, so the Uniswap V2 name is the copied token name, not the operator.
- Ruled out: permit in use: nonces(0x6a4b25c58173976c4a2bd2151028c3759a1eadd3) is 1, so at least one holder has used permit here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
