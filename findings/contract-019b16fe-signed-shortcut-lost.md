---
id: contract-019b16fe-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  code: bytecode
  code_url: https://etherscan.io/address/0x019b16fe5395965a3a17833b05000a9cd3c32e95#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  has: 60015afa15610aa9576102f4926118ee73ffffffffffffffffffffffffffffffffffffffff6000511680151590
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and tests the returned address
    for zero
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  has: 73ffffffffffffffffffffffffffffffffffffffff831614
  says: the code compares a masked address with another stack value for equality
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: approve
  bytecode: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  has: 6024359033612fb156
  says: the code passes the caller and the amount argument to the internal routine at 0x2fb1
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  selector: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: name()(string)
  is: Uniswap V2
  says: the token's name() returns Uniswap V2
  for:
  - what
- id: token0
  call: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0() returns the WETH address
  for:
  - what
- id: token1
  call: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1() returns the USDT address
  for:
  - what
- id: supply
  call: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: totalSupply()(uint256)
  is: '1000'
  says: totalSupply() returns 1,000
  for:
  - evidence-2
  - what
- id: zero
  call: '0x019b16fe5395965a3a17833b05000a9cd3c32e95'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: balanceOf the zero address returns 1,000
  for:
  - evidence-2
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: the Uniswap V2 factory's getPair for WETH and USDT returns 0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-019b16fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: unverified UniswapV2-style pool token permit is ECDSA-only, approve
    open; dormant (all shares at the zero address) but anyone can mint. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "305d77cf1bc42c51dd133ad8a75be58a4ff70396bd48ab7ef7a050c2e05cd02f"
related: []
---

## What happens

This Uniswap V2-style WETH/USDT pool token lets a holder approve a spender by ECDSA permit signature or by calling approve directly. A holder whose account takes real code loses only permit; an EIP-7702 delegation keeps it. Permit is dormant: all 1,000 pool tokens sit at the zero address.

## Evidence

- The [contract's code](https://etherscan.io/address/0x019b16fe5395965a3a17833b05000a9cd3c32e95#code) recovers the permit signer with ECDSA and requires it to equal the owner, with no ERC-1271 call.
- Its [token supply](https://etherscan.io/address/0x019b16fe5395965a3a17833b05000a9cd3c32e95#readContract) is 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code (hash 0x9edc99bb...ed30f, as in the dossier). permit (selector 0xd505accf, body at 0x16ec) checks the deadline, increments the owner's nonce, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and the stored domain separator, calls the ecrecover precompile with all remaining gas (PUSH1 1 GAS STATICCALL at 0x18b6), requires the recovered address to be nonzero and equal to the owner (0x18de-0x190d), else reverts 'UniswapV2: INVALID_SIGNATURE', then jumps to the internal approve at 0x2fb1. approve (0x095ea7b3, body at 0x566) calls the same internal approve with CALLER as owner, so a holder can set the same allowance directly. totalSupply is 1,000 and balanceOf(0x0000000000000000000000000000000000000000) is 1,000, so no account held pool tokens at the block. The pair reports factory 0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f, token0 WETH and token1 USDT, but that factory's getPair(WETH, USDT) is 0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852, not this address. It holds 636,537,232 wei of WETH and 2 base units of USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the new recovery price breaks nothing by itself.
- Ruled out: a signature another party holds and relies on later: permit checks the signature in the same call that uses it.
- Ruled out: a proxy: the tool read no proxy and no upgrade path; the code is not upgradeable.
- Ruled out: activity: the dossier counts no calls in the 90 days to the block; the reserves' last update timestamp is 1765882403 (2025-12-16).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
