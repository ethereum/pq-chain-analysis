---
id: contract-0bdefc11-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; approve() by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bdefc116329946b19a49ec8f61d5c180bfd09ae#code
  copies: 8
  family: 7a55c7004b06233553c3c1792786a8ae
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Approve spenders with a direct approve() call instead of a signed permit once your account has real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  fn: approve(address,uint256)
  says: the code has approve()
  for:
  - action
  - what
- id: permit-typehash
  bytecode: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the standard EIP-2612 Permit type
  for:
  - what
- id: permit-check
  bytecode: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  has: 038116158015906119025750886001600160a01b0316816001600160a01b0316145b61195357
  says: after the recovery the permit continues only if the recovered address is non-zero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  bytecode: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  has: 42726574743a20494e56414c49445f5349474e4154555245
  says: 'otherwise it reverts with ''Brett: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  has: 5b61195e898989611eeb56
  says: a valid permit jumps to the internal approve at 0x1eeb
  for:
  - evidence-2
- id: approve-direct
  bytecode: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  has: 5b6000610b7a338484611eeb56
  says: approve() calls the same internal approve at 0x1eeb with the caller as the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: one side of the pool is WETH
  for:
  - what
- id: pair-token1
  call: '0x0bdefc116329946b19a49ec8f61d5c180bfd09ae'
  fn: token1()(address)
  is: '0xc944E90C64B2c07662A292be6244BDf05Cda44a7'
  says: the pool's other token is 0xc944…44a7
  for:
  - what
- id: token1
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: symbol()(string)
  is: GRT
  says: the pool's token1 is the Graph Token, GRT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bdefc11, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair (WETH/GRT, BRETT LPs): permit by ECDSA only; approve works directly.
    INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered nonzero and == owner else 'Brett: INVALID_SIGNATURE'; approve and permit both reach internal approve 0x1eeb, approve with CALLER; WETH/GRT read on the node"
  claims: "b951b8233f6a58d5e33ba4ece057933b0401e8b2a326e4ae3eb64590f43c7c3d"
related: []
---

## What happens

This WETH/GRT pool's LP token can be approved by a signed permit or by a direct approve() call. The permit accepts only an ECDSA signature that recovers the holder named in the call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x0bdefc116329946b19a49ec8f61d5c180bfd09ae#code) reverts a permit unless the recovered address is non-zero and equals the named owner.
- In the same [bytecode](https://etherscan.io/address/0x0bdefc116329946b19a49ec8f61d5c180bfd09ae#code), approve() sets the caller's allowance through the same internal step as permit.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (selectors of swap, mint, burn, skim, sync, permit; revert strings prefixed 'Brett:'); name() returns 'BRETT LPs', token0 is WETH and token1 is GRT. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the standard permit typehash 0x6e71edae... and the owner's nonce, calls the ecrecover precompile with all remaining gas (GAS; STATICCALL at 0x18ba), then requires recovered != 0 and recovered == owner (0x18e4-0x1906) or reverts 'Brett: INVALID_SIGNATURE', and jumps to the internal approve at 0x1eeb. approve (0x095ea7b3, body at 0xb6d) calls the same internal approve with CALLER as the owner. No ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; approve() from the account itself, transfer and burn stay open.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the permit compares the recovered address with the owner and has no other branch (0x18e4-0x1906).
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS, not a constant.
- Ruled out: an unused address: totalSupply and reserves are non-zero at the block and the dossier counts 4 calls in the last 90 days.
- Ruled out: a signature held by another party: a permit only sets an allowance, which the holder can also set or revoke by approve().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
