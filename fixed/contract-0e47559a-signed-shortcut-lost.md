---
id: contract-0e47559a-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e47559add4a837336fbf64f97cfab9ee6634e79#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for these pool shares before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve called directly from 0x1111111111111111111111111111111111111111 returns true
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  has: 5b838052039060015afa15610aa957
  says: the runtime code has a staticcall to address 1 that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature that does not recover to the owner reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: totalSupply()(uint256)
  is: 1000
  says: the total supply of pool shares is 1,000
  for:
  - evidence-2
  - what
- id: zero
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 pool shares
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 17980096
  - 1
  - 1765885139
  says: the reserves are 17,980,096 and 1, last updated at timestamp 1765885139 (2025-12-16)
  for:
  - evidence-2
- id: t0
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
  for:
  - what
- id: t1
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT 0xdac17f958d2ee523a2206206994597c13d831ec7
  for:
  - what
- id: mint
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: mint(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: 'mint called from 0x1111111111111111111111111111111111111111 reverts with ''UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'''
  for:
  - notes
- id: factory
  call: '0x0e47559add4a837336fbf64f97cfab9ee6634e79'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: the factory 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f lists 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852
    as its WETH/USDT pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e47559a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: lookalike UniswapV2-style pool token permit is ECDSA-only, approve
    open; dormant but anyone can mint. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f2c359864222f2969971d7aa3a2501dd97f23faee1191b3a709c1fcb3790f7a4"
related: []
---

## What happens

This WETH/USDT pool share token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. The path is dormant: the zero address holds all 1,000 shares.

## Evidence

- [permit](https://etherscan.io/address/0x0e47559add4a837336fbf64f97cfab9ee6634e79#code) recovers the signer with ecrecover and makes no ERC-1271 call.
- [Pool state](https://etherscan.io/address/0x0e47559add4a837336fbf64f97cfab9ee6634e79#readContract): 1,000 shares in all, held by the zero address; reserves last synced on 2025-12-16.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (token0 WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2, token1 USDT 0xdac17f958d2ee523a2206206994597c13d831ec7). factory() returns the Uniswap V2 factory 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f, but that factory's getPair for WETH/USDT is 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, not this address, and the runtime code has functions the canonical pair lacks. permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all gas (offset 0x18b9), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly. No ERC-1271 selector is in the code. Under EIP-8151 a holder whose account has real code gets no address back from ecrecover, so its permit reverts; approve still works for it. Judged from the disassembly; the source is not verified and no decompiled reading was used. The runtime code hash read is 0x3d47a8f11363b6df11d842c6710e615d0d5b36626620280f974407153dc2bd6a, the dossier's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS (all gas), so nothing breaks with nobody migrating.
- Ruled out: a signature checked later: permit uses the signature in the same call, so it is not a voucher another party holds.
- Ruled out: closed for good: not shown; mint called from an arbitrary account (0x1111111111111111111111111111111111111111) reaches 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED', so it is not gated on the caller and new shares can be minted by depositing tokens.
- Ruled out: no other address runs this code (the dossier lists no copies).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
