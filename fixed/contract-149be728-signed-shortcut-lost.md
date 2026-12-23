---
id: contract-149be728-signed-shortcut-lost
format: 2
title: Pool share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a share holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  code: bytecode
  code_url: https://etherscan.io/address/0x149be7281c86daffde038b0ca9ba94db66d71205#code
  copies: 19
  family: da07c2a759ba3a9090daacd72ef5d0d0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account holds real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  has: 855afa158015611678573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116ae5750886001600160a01b0316816001600160a01b0316145b6116ff
  says: permit calls the ecrecover precompile with all remaining gas and requires a non-zero result equal to the
    owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revertmsg
  bytecode: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  has: 546974616e537761702056313a20494e56414c49445f5349474e4154555245
  says: 'the failing branch reverts with ''TitanSwap V1: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: approve
  selector: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: approve(address,uint256)
  says: the pool shares have a direct approve function
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - justification
  - what
- id: name
  call: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: name()(string)
  is: TitanSwap V1
  says: the share token is named TitanSwap V1
  for:
  - what
- id: t0
  call: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: token1()(address)
  is: '0xD46bA6D942050d489DBd938a2C909A5d5039A161'
  says: token1 is AMPL
  for:
  - what
- id: supply
  call: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: totalSupply()(uint256)
  is: '1000'
  says: only the 1,000 minimum-liquidity shares exist
  for:
  - evidence-2
  - what
  - whose
- id: locked
  call: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 shares sit at the zero address, so no holder can sign a permit today
  for:
  - evidence-2
  - what
  - whose
- id: mint-sel
  selector: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  fn: mint(address)
  says: the pool has mint
  for:
  - what
- id: mint-lock-only
  bytecode: '0x149be7281c86daffde038b0ca9ba94db66d71205'
  has: 5b6000600c54600114610cf957
  says: mint's body opens with the reentrancy lock check only (no caller check follows before the balance reads)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-149be728, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the path is not merely dormant with no reopener: mint() is permissionless, so anyone
    adding WETH/AMPL liquidity creates share holders who can use permit; the card should say anyone can reopen it
    by adding liquidity (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TitanSwap V1 WETH/AMPL pool share token (unverified, bytecode): permit accepts only the owner''s
    ECDSA signature, no ERC-1271; approve works directly. Only the 1,000 shares locked at creation exist. Refuter
    objected that ''dormant'' did not say who can reopen: corrected by the reader to say anyone who adds liquidity
    reopens it (mint checks only the reentrancy lock), with checks added. Candidate. PQ-19, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TitanSwap V1 WETH/AMPL pool share token (unverified, bytecode): permit accepts only the owner's ECDSA signature, no ERC-1271; approve works directly. Only the 1,000 shares locked at creation exist...."
  claims: "838091c0aa46c52f081534ab17438d082c10a8ab4213beeefa3d6a4a663cd754"
related: []
---

## What happens

This WETH/AMPL pool share token takes approvals by ECDSA permit or by direct approve. Permit needs the signer to be the owner, so holders whose accounts take real code lose it; EIP-7702 delegation works. Only the 1,000 shares locked at creation exist: dormant until anyone adds liquidity.

## Evidence

- The [contract code](https://etherscan.io/address/0x149be7281c86daffde038b0ca9ba94db66d71205#code) recovers the permit signer and reverts with INVALID_SIGNATURE unless it is the owner.
- The [pool](https://etherscan.io/address/0x149be7281c86daffde038b0ca9ba94db66d71205#readContract) has a total supply of 1,000 shares, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (selectors permit, approve, mint, burn, swap, sync, skim, getReserves). permit checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and the stored DOMAIN_SEPARATOR, increments nonces[owner], calls the ecrecover precompile forwarding all remaining gas (GAS then STATICCALL), and requires the result to be non-zero and equal to owner, else reverts 'TitanSwap V1: INVALID_SIGNATURE'; then sets the allowance. approve(address,uint256) sets the allowance of msg.sender directly. The factory 0xdd8320eae12c5a2fd94986e54fd1020c0e238f41 returns this address for the WETH/AMPL pair. At the block totalSupply is 1000 (MINIMUM_LIQUIDITY), all at address zero, so no holder exists; mint has no caller check in the code (an eth_call of mint from an arbitrary address reaches the reserve arithmetic and reverts on SafeMath subtraction because the AMPL balance is below the stored reserve), so anyone who sends both tokens after a sync can mint shares and reopen the permit path. The one recorded permit recovery was at block 12,597,910 (June 2021).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the supply is only the locked 1,000 shares, but mint has no caller check and anyone adding liquidity reopens permit.
- Ruled out: copies: the factory lists 19 pairs; this card is this pair only. The richest copy in the study's data, 0x7860a968bd1c640c9d954332b1b4082927e86306, also points to this factory and has live share supply; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
