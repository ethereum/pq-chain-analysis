---
id: contract-7cbe20e2-signed-shortcut-lost
format: 2
title: Pool token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  code: bytecode
  code_url: https://etherscan.io/address/0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26#code
  copies: 3
  family: 00c1e9f597f728f95f7cd184af177f43
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit-cmp
  bytecode: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  has: 6001600160a01b038116158015906116f95750886001600160a01b0316816001600160a01b0316145b
  says: permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-gas
  bytecode: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  has: 855afa1580156116c357
  says: the ecrecover staticcall forwards all remaining gas (GAS STATICCALL)
  for:
  - notes
- id: permit-bad-sig
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5b50fb8281cb679a3102d3de22dd05a1ad895e8f'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BoxswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5b50fb8281cb679a3102d3de22dd05a1ad895e8f'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '1'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BoxswapV2: EXPIRED'
  says: permit's only guard before the signature is the caller's deadline
  for:
  - what
- id: permit-deadline
  bytecode: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  has: 428410156115a857
  says: permit compares the deadline argument with the block time and then goes on to the signature
  for:
  - what
- id: approve-direct
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x5b50fb8281cb679a3102d3de22dd05a1ad895e8f'
  is: true
  says: a holder can set an allowance by calling approve itself
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: no-upgrade
  selector: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: supply
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 base units
  for:
  - evidence-2
- id: zero-bal
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply
  for:
  - evidence-2
- id: sand-bal
  call: '0x3845badade8e6dff049820680d1f14bd3903a5d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  is: 47141
  says: the pool holds 47,141 base units of SAND
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  is: 22
  says: the pool holds 22 wei of WETH
  for:
  - notes
- id: reserves
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 47141
  - 22
  - 1617099839
  says: the pool's reserves equal its SAND and WETH balances
  for:
  - notes
- id: tokens
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: token0()(address)
  is: '0x3845badade8e6dff049820680d1f14bd3903a5d0'
  says: token0 is SAND's contract
  for:
  - notes
- id: token1
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH's contract
  for:
  - notes
- id: sand-sym
  call: '0x3845badade8e6dff049820680d1f14bd3903a5d0'
  fn: symbol()(string)
  is: SAND
  says: token0's symbol is SAND
  for:
  - notes
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token1's symbol is WETH
  for:
  - notes
- id: pool-name
  call: '0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26'
  fn: name()(string)
  is: Boxswap
  says: the pool token's name is Boxswap
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7cbe20e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Boxswap SAND/WETH pair: permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (only the caller''s deadline
    guards it). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp and permit-bad-sig show permit needs ecrecover == owner with no 1271; approve-direct keeps the act; permit-expired/deadline show only a caller deadline: live"
  claims: "b026ee6e2c2bfeca071e70fa7def80b4ea7d011223e3181548326bbef3c5dd36"
related: []
---

## What happens

This pool's token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: it checks only a deadline the caller sets, and the code cannot be changed.

## Evidence

- [permit](https://etherscan.io/address/0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26#code) recovers the signer with ecrecover and requires a nonzero address equal to the owner; it has no ERC-1271 call.
- Of the [pool's](https://etherscan.io/address/0x7cbe20e28c77f7b1aeaaddace9b950dbe71e7c26) 1,000 pool tokens, all are held by the zero address.

## Reviewer notes

### Mechanism

Unverified code of a liquidity pool with the token name Boxswap. permit (selector 0xd505accf) reverts with BoxswapV2: EXPIRED when the deadline is past, builds the EIP-712 digest with PERMIT_TYPEHASH and the owner's nonce, calls the ecrecover precompile with all remaining gas, and requires the recovered address to be nonzero and equal to owner, else BoxswapV2: INVALID_SIGNATURE; it then sets the allowance. approve (0x095ea7b3) sets the same allowance for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector is absent and permit compares the recovered address with the owner only.
- Ruled out: a break with nobody migrating: the call to the ecrecover precompile forwards all remaining gas.
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: holders today: the supply is 1,000 pool tokens and the zero address holds all of them; the pool holds 47,141 base units of SAND and 22 of WETH, equal to its reserves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
