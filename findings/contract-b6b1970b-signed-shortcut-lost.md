---
id: contract-b6b1970b-signed-shortcut-lost
format: 2
title: WETH/USDT pool share holders lose permit when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6b1970b936bf8f99a3117c2cc45c2913963da2c#code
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
  selector: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - action
  - what
- id: approve
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can set an allowance by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  has: 838052039060015afa15610aa9
  says: the runtime code has a staticcall to the ecrecover precompile (address 1) that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: badsig
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover the owner reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no1271
  bytecode: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - what
- id: noowner
  selector: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: owner()
  absent: true
  says: the runtime code has no owner() selector
  for:
  - notes
- id: token0
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: totalSupply()(uint256)
  is: 1000
  says: the total supply of pool shares is 1,000
  for:
  - evidence-2
  - what
- id: zero
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 pool shares
  for:
  - evidence-2
  - what
- id: mintopen
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x6b73fd8921d454bccdee8b6b971d874f7b77720277dec400ccde36cc71409dde': '0x0000000000000000000000000000000000000000000000000de0b6b3a87cffea'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x80dcd950f692e1cef5c892cf4442a0d08b7ac39ef8cb32b248e4cd76ea6a6486': '0x00000000000000000000000000000000000000000000000000000000000f4241'
  is: 1000000000
  says: with 1 WETH and 1 USDT more in the pair's balances, mint called from an arbitrary account returns 1,000,000,000
    new shares
  for:
  - what
- id: reserves
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 18415594
  - 1
  - 1765883375
  says: the reserves are 18,415,594 and 1 in base units, last synced at timestamp 1765883375 (2025-12-16)
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  is: 18415594
  says: the pair holds 18,415,594 wei of WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  is: 1
  says: the pair holds 1 base unit of USDT
  for:
  - notes
- id: factory
  call: '0xb6b1970b936bf8f99a3117c2cc45c2913963da2c'
  fn: factory()(address)
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: factory() returns Uniswap's V2 factory
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: Uniswap's V2 factory names another address as its WETH/USDT pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6b1970b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover with no 1271 (ecdsa, no1271, badsig) beside a direct approve (approve call); dormant state read: zero address holds all 1,000 shares, mint open (mintopen)"
  claims: "f3d02a310192702f33163e20f6979be4c1f55f021b7c0f688bd2d996c7cff03c"
related: []
---

## What happens

This WETH/USDT pool share lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. It is dormant: the zero address holds all 1,000 shares, but anyone who deposits both tokens can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xb6b1970b936bf8f99a3117c2cc45c2913963da2c#code) recovers the signer with ecrecover, requires it to be the owner, and makes no ERC-1271 call.
- [Pool state](https://etherscan.io/address/0xb6b1970b936bf8f99a3117c2cc45c2913963da2c#readContract): 1,000 shares in all, held by the zero address.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair: token0 WETH, token1 USDT. permit (0xd505accf) calls the ecrecover precompile with all gas, requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE'; a call with a made-up signature reverts so. approve (0x095ea7b3) sets the same allowance for the caller directly. Its factory() returns Uniswap's V2 factory, but that factory's getPair for WETH and USDT is another address, so this pair was not made by it. Reserves are 18,415,594 and 1 in base units, last synced 2025-12-16; the pair's WETH and USDT balances equal them. Judged from the disassembly; no source is verified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS (all gas).
- Ruled out: a closed path: mint from an arbitrary account (0x1111111111111111111111111111111111111111) with WETH and USDT added to the pair's balances returns 1,000,000,000 new shares, so no caller gate stops new holders.
- Ruled out: an owner or admin: the code has no owner() selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
