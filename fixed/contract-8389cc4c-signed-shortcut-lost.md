---
id: contract-8389cc4c-signed-shortcut-lost
format: 2
title: D4ASwap pool's LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder whose account takes real code can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  code: bytecode
  code_url: https://etherscan.io/address/0x8389cc4c0cacdda29b735147683255deec8a462e#code
  copies: 3
  family: 3948fb8856635b5deac3bf34eec0d0a4
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: approve(address,uint256)
  says: the pool has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool has no ERC-1271 function
  for:
  - evidence-1
- id: cmp
  bytecode: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  has: 811615801590611d5757508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611dc257
  says: after the recovery, permit requires the recovered address to be non-zero and equal to the owner argument,
    else it jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: name
  call: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: name()(string)
  is: D4ASwap LP Token
  says: the pool's LP token is named D4ASwap LP Token
  for:
  - what
- id: token0
  call: '0xb9d5c038cf8c55654a4d9ccef7a4781d1802b136'
  fn: symbol()(string)
  is: PDAO.T113
  says: token0's symbol is PDAO.T113
  for:
  - what
- id: token0-addr
  call: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: token0()(address)
  is: '0xb9d5c038cf8c55654a4d9ccef7a4781d1802b136'
  says: token0 of the pool
  for:
  - what
- id: token1
  call: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pool is WETH
  for:
  - what
- id: supply
  call: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: totalSupply()(uint256)
  is: '3162277660168379331'
  says: LP tokens are outstanding; they belong to the liquidity providers
  for:
  - whose
- id: reserves
  call: '0x8389cc4c0cacdda29b735147683255deec8a462e'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '9093389106119850868419'
  - '1100000000000000'
  - '1694678267'
  says: the reserves were last updated at timestamp 1694678267 (2023-09-14)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8389cc4c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A D4ASwap pool of PDAO.T113 and WETH (unverified code, a Uniswap V2 copy, read from the bytecode):
    permit needs the owner''s ECDSA signature and approve needs none. A holder whose account takes real code loses
    only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. Dormant: reserves last
    changed in September 2023, no call in 90 days. A candidate: unverified code. The refuter agreed and named the
    two other pools of the same factory that run this code; each gets a row added from this one. Read by the reader;
    no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode requires ecrecover==owner for permit (checks cmp, badsig) while approve(address,uint256) (0x095ea7b3) stays a direct path for the same act; no 1271"
  claims: "2c01ec2dda969fc1e9e6fa05827ee51c69b9a51e3a22c9a79b82e3c73f155aca"
related: []
---

## What happens

This D4ASwap pool (PDAO.T113 and WETH) lets an LP-token holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working. Its reserves last changed in September 2023.

## Evidence

- permit in the pool's [bytecode](https://etherscan.io/address/0x8389cc4c0cacdda29b735147683255deec8a462e#code) reverts with "UniswapV2: INVALID_SIGNATURE" unless the recovered address is non-zero and equals the owner.
- The same [bytecode](https://etherscan.io/address/0x8389cc4c0cacdda29b735147683255deec8a462e#code) has approve(address,uint256), which takes no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair copy (strings 'D4ASwap LP Token', 'D4A-LP', 'UniswapV2: ...'; selectors of UniswapV2Pair incl. permit 0xd505accf, nonces, DOMAIN_SEPARATOR, PERMIT_TYPEHASH). permit checks the deadline (UniswapV2: EXPIRED), builds the EIP-712 digest, calls ecrecover forwarding all gas (GAS STATICCALL at 0x1ccb), then at 0x1d09-0x1d5c requires recovered != 0 and recovered == the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE' (0x1d5d on); on success it approves the spender for the owner. approve(address,uint256) sets the caller's allowance without a signature. State at the block: token0 PDAO.T113 (Crypto Gallery), token1 WETH, totalSupply 3.16e18 LP, reserves 9,093.39 PDAO.T113 and 0.0011 WETH, blockTimestampLast 1694678267 (2023-09-14), no calls in the 90 days to the block (dossier).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the bytecode has no isValidSignature(bytes32,bytes) selector, and permit compares the recovered address only.
- Ruled out: a fixed gas amount for the recovery (breaks-by-itself): the ecrecover STATICCALL takes GAS, all remaining gas; the dossier lists no replays.
- Ruled out: path-closed: permit has no pause or owner gate; any LP holder can use it while LP tokens exist (totalSupply above MINIMUM_LIQUIDITY 1,000).
- Ruled out: unused-implementation: the pool is initialized (factory 0x40082eed..., token0 and token1 set) and holds liquidity; it is not a proxy.
- Ruled out: the two other addresses running this code were not read here; each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
