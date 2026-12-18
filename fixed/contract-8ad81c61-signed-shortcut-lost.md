---
id: contract-8ad81c61-signed-shortcut-lost
format: 2
title: LP holders of this V2-style pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  code: bytecode
  code_url: https://etherscan.io/address/0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1037
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the pair's name is Uniswap V2
  for:
  - what
- id: t0
  call: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: token1()(address)
  args: []
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: token1 is WBTC
  for:
  - what
- id: supply
  call: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens exist at the block
  for:
  - evidence-2
  - what
- id: supply-old
  call: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  at: 12000000
  says: no LP tokens existed at block 12,000,000 either
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - justification
  - what
- id: sig-err
  bytecode: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE of permit''s recovered-owner check'
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42'
  has: 5afa158015611375573d6000803e3d6000fd5b
  says: the code makes a staticcall that forwards all gas (GAS, STATICCALL) just before that check
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ad81c61, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LP holders of this V2-style pair whose accounts take real code lose permit. This unverified Uniswap
    V2-style WETH/WBTC pair lets an LP holder approve by signed permit. A holder whose account takes real code loses
    that path; approve still works. No LP tokens exist: supply is zero. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no ERC-1271 branch while approve is direct; selectors and revert text confirmed by checks, no other card."
  claims: "a91ce924f1739362c797c1f58bee2abc82acd585647d7d25a1ca9316f2124480"
related: []
---

## What happens

This unverified Uniswap V2-style WETH/WBTC pair lets an LP holder approve by signed permit. A holder whose account takes real code loses that path; approve still works. No LP tokens exist: supply is zero.

## Evidence

- [Bytecode](https://etherscan.io/address/0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42#code) has permit and the INVALID_SIGNATURE check on the recovered signer.
- [The pair](https://etherscan.io/address/0x8ad81c612fc2af4bf42d7794d87dd9bc4b4cce42) has zero LP supply.

## Reviewer notes

### Mechanism

The code is the Uniswap V2 pair (name Uniswap V2, UNI-V2). permit (d505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS, STATICCALL, no fixed amount), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with UniswapV2: INVALID_SIGNATURE. Nothing asks the owner's code (no ERC-1271 selector). approve (095ea7b3) sets the allowance directly. Under EIP-8151 an owner whose account takes real code recovers nothing, so permit fails for it and approve remains. Total supply is zero at the block, so no holder is affected today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: the call forwards GAS, no constant.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a replay or recoveries: none in the dossier; no calls in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
