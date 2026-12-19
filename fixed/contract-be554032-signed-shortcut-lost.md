---
id: contract-be554032-signed-shortcut-lost
format: 2
title: BitIn pool's LP holder loses permit signatures once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe55403292a05716f2079d75201e035ea50e0232'
  project: bitin
  code: bytecode
  code_url: https://etherscan.io/address/0xbe55403292a05716f2079d75201e035ea50e0232#code
  copies: 17
  family: 97ca742ea1ba2285d0b88c6595f04f8f
  upgradeable: 'no'
value:
  usd: 4413
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell the LP holder to call approve directly instead of signing a permit if its account takes real code.
evidence_level: bytecode
checks:
- id: lp-name
  call: '0xbe55403292a05716f2079d75201e035ea50e0232'
  fn: name()(string)
  is: BitIn LP Token
  says: the pool token names itself BitIn LP Token
  for:
  - project
  - what
- id: pair-token0
  call: '0xbe55403292a05716f2079d75201e035ea50e0232'
  fn: token0()(address)
  is: '0x77de781e4ae0e5594e78321b9d42596f7a5aa6c4'
  says: token0 of the pool is the SPT token
  for:
  - what
- id: pair-token1
  call: '0xbe55403292a05716f2079d75201e035ea50e0232'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pool is WETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe55403292a05716f2079d75201e035ea50e0232'
  is: '2445725293653616689'
  says: the pool holds about 2.45 WETH of its liquidity providers' reserves
  for:
  - notes
- id: lp-burn
  bytecode: '0xbe55403292a05716f2079d75201e035ea50e0232'
  has: 556e697377617056323a20494e53554646494349454e545f4c49515549444954595f4255524e4544
  says: the code has the Uniswap V2 burn path that pays reserves out to LP token holders
  for:
  - notes
- id: permit-ecrecover
  bytecode: '0xbe55403292a05716f2079d75201e035ea50e0232'
  has: 600060018286868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: permit staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  bytecode: '0xbe55403292a05716f2079d75201e035ea50e0232'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561286557508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6128d757
  says: permit requires the recovered address to be non-zero and equal to the owner, else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xbe55403292a05716f2079d75201e035ea50e0232'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the revert reason of a failed permit signature
  for:
  - notes
- id: no-1271
  selector: '0xbe55403292a05716f2079d75201e035ea50e0232'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0xbe55403292a05716f2079d75201e035ea50e0232'
  has: 5b600061120633848461321356
  says: approve calls the same internal approval as permit with the caller as owner
  for:
  - action
  - justification
  - what
- id: tx-permit
  tx: '0x7d683900ddece1440e33e63e4b80885c83b7004ca9bbb1720cfd2ac5a1e68bb8'
  to: '0x788deb2415835ad86de7796b5f2af4d1de397ec5'
  ok: true
  says: a removeLiquidityETHWithPermitSupportingFeeOnTransferTokens call for SPT through the router succeeded
  for:
  - evidence-2
- id: router-factory
  call: '0x788deb2415835ad86de7796b5f2af4d1de397ec5'
  fn: factory()(address)
  is: '0x928aa8d032281fcbbb742392f8f307f564715474'
  says: the router uses the factory that created this pool
  for:
  - evidence-2
- id: factory-pair
  call: '0x928aa8d032281fcbbb742392f8f307f564715474'
  fn: getPair(address,address)(address)
  args:
  - '0x77de781e4ae0e5594e78321b9d42596f7a5aa6c4'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xbe55403292a05716f2079d75201e035ea50e0232'
  says: the factory maps the SPT/WETH pair to this address
  for:
  - evidence-2
- id: lp-holder
  call: '0xbe55403292a05716f2079d75201e035ea50e0232'
  fn: balanceOf(address)(uint256)
  args:
  - '0x511f904eccb8e4f288ad2f2af79a06f671f4d0a1'
  is: '735732795283805048944'
  says: one account holds every LP token but the 1,000 burned at creation
  for:
  - what
- id: lp-holder-code
  code: '0x511f904eccb8e4f288ad2f2af79a06f671f4d0a1'
  is: empty
  says: that holder is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BitIn''s SPT/WETH Uniswap V2 pair (unverified; read from bytecode): permit accepts only an ECDSA
    signature recovering to the owner, with no ERC-1271 path, beside a direct approve; a holder that takes real
    code loses permit only. PQ-19, INFORMATIONAL, candidate on bytecode evidence. Correction from the refuter''s
    objection: one account without code (0x511f904e) holds every LP token but the 1,000 burned, so ''whose'' is
    left empty with a question (user or team not established), and the title and action now speak of that holder.
    Added checks lp-holder and lp-holder-code.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecovers and requires owner with no ERC-1271 (bytecode checks), approve uses the same _approve with CALLER; totalSupply minus holder balance is 1,000"
  claims: "a23914254c5bf46462dc91aeb58e5a2c5d148d3f1cf7e1b7d2535fafeb612004"
related: []
---

## What happens

This BitIn SPT/WETH pool token lets a holder approve a spender with an ECDSA signature (permit) or a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working.

## Evidence

- In the [bytecode](https://etherscan.io/address/0xbe55403292a05716f2079d75201e035ea50e0232#code), permit recovers the signer with ecrecover, requires it to equal the owner, and has no ERC-1271 path.
- [A liquidity removal with permit](https://etherscan.io/tx/0x7d683900ddece1440e33e63e4b80885c83b7004ca9bbb1720cfd2ac5a1e68bb8) went through BitIn's router for this pool.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (strings 'UniswapV2: ...', LP name 'BitIn LP Token'). permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71...26c9 and the stored DOMAIN_SEPARATOR, increments nonces[owner], staticcalls precompile 0x01 with all gas (GAS STATICCALL at 0x27df), and reverts 'UniswapV2: INVALID_SIGNATURE' unless the recovered address is non-zero and equals owner (0x27fe-0x2865); it then jumps to the shared _approve at 0x3213. approve (0x11f9) calls the same _approve with CALLER, so a holder can set the same allowance by a direct call. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; a 7702 delegation still recovers. Router 0x788d...7ec5 (factory 0x928a...5474) calls permit in its removeLiquidity...WithPermit functions; the cited transaction is one such call for the SPT/WETH pair that the factory maps to this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the scaffold reads the code as not upgradeable.
- Ruled out: a re-checked signature: a permit is consumed at once (nonce incremented), so no other party relies on it later.
- Ruled out: other addresses running the same code (16 more in the family) are not described here; each in use is its own row.

### Questions

- Whose money is the pool's reserve: its only LP holder, 0x511f904e, is an account without code, and nothing read shows whether it is a user or the BitIn team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
