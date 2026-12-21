---
id: contract-40b63883-signed-shortcut-lost
format: 2
title: CrowdDex LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops, for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  code: bytecode
  code_url: https://etherscan.io/address/0x40b63883989198db4ac8edfb19a43f4c5499cf56#code
  copies: 2
  family: 832cc3084e341b40917e6e84a20d39cc
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  fn: name()(string)
  is: CrowdDex LP Token
  says: the token names itself CrowdDex LP Token
  for:
  - what
- id: pair-tokens0
  call: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 of the pool is WETH
  for:
  - what
- id: pair-tokens1
  call: '0xedcc68cc8b6ec3ede0979f8a52835b238a272027'
  fn: symbol()(string)
  is: CROWD
  says: the pool's other token is CROWD
  for:
  - what
- id: pair-token1-addr
  call: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  fn: token1()(address)
  is: '0xeDCC68Cc8b6Ec3eDE0979f8A52835b238A272027'
  says: token1 of the pool is the CROWD token
  for:
  - what
- id: typehash
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the standard EIP-2612 permit digest
  for:
  - what
- id: permit-recover
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 6001600160a01b0381161580159061160d5750886001600160a01b0316816001600160a01b031614
  says: permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 7f556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'a failed comparison reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 5b6000610a4b338484611bd356
  says: approve passes the caller (CALLER) as owner to the internal approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: reserves
  call: '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '698222482374497'
  - '3110092842424101797083'
  - '1794522839'
  says: the pool's reserves back its LP tokens, which belong to the liquidity providers
  for:
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  is: '698222482374497'
  says: the pool holds WETH equal to its reserve
  for:
  - whose
- id: crowd-held
  call: '0xedcc68cc8b6ec3ede0979f8a52835b238a272027'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40b63883989198db4ac8edfb19a43f4c5499cf56'
  is: '3110092842424101797083'
  says: the pool holds CROWD equal to its reserve
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40b63883, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the CrowdDex WETH/CROWD pool
    token (a Uniswap V2 fork) accepts permit only when ecrecover returns the owner, with no ERC-1271 path; approve
    writes the same allowance by a direct call. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit requires ecrecover to return the owner with no ERC-1271 path, and approve gives the same allowance by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "ec2913309a87a4648e93a1e3dc90319561a8dabb4ce46faef083b1ec04a79f45"
related: []
---

## What happens

This CrowdDex WETH/CROWD pool token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x40b63883989198db4ac8edfb19a43f4c5499cf56#code), permit recovers the signer with ecrecover and reverts unless it equals the owner.
- In the same [bytecode](https://etherscan.io/address/0x40b63883989198db4ac8edfb19a43f4c5499cf56#code), approve sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair fork (name() 'CrowdDex LP Token', token0 WETH, token1 CROWD). permit (0xd505accf, body at 0x145b) checks the deadline, builds the EIP-712 digest with the standard permit typehash and nonces[owner]++, calls the ecrecover precompile (address 1) with all remaining gas (GAS STATICCALL at 0x15c5), then requires recovered != 0 and recovered == owner (0x15e5-0x160c), else reverts 'UniswapV2: INVALID_SIGNATURE'; on success it jumps to _approve (0x1bd3), which writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3, body 0xa3e) calls the same _approve with CALLER as owner and needs no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (bytes 0x15b0-0x15c6), so the higher recovery price breaks nothing by itself.
- Ruled out: an ERC-1271 path: the bytecode contains no isValidSignature selector (0x1626ba7e).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and no upgradeTo selector is present.
- Ruled out: a signature another party holds and relies on later: permit acts at once and the holder can revoke with approve, so this is a notice, not a rated finding.
- Ruled out: the factory-managed verified list ('UniswapV2: caller is not verified') gates swap, mint, burn and similar pool calls, not approve or permit.
- Ruled out: the dossier counts one more address with the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
