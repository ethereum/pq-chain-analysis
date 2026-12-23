---
id: curvetwocryptooptimized-39b2535b-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x39b2535b2d86c453e3dd8d81519458624bb38289#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: no-1271
  bytecode: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: all-gas
  bytecode: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  has: 6000610240526101a0516101c052
  says: the recovery's output word at 0x240 is zeroed before the call
  for:
  - notes
- id: all-gas-call
  bytecode: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  has: 6101c060015afa50610240511861
  says: the call to precompile 1 forwards all gas and its output is compared with the owner
  for:
  - notes
- id: name
  call: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  fn: name()(string)
  is: sSuperUSD/USDC
  says: the LP token's name at the block
  for:
  - what
- id: supply
  call: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
- id: add-liq
  source: '0x39b2535b2d86c453e3dd8d81519458624bb38289'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 547
  - 558
  has: '# (re)instatiating an empty pool:'
  says: add_liquidity with no supply re-instantiates the empty pool and mints to the receiver
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39b2535b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Curve-style two-coin pool (verified); totalSupply 0, so the card says the pool is empty and can be refilled;
    no team named. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks ecrecover == owner (line 1406), approve direct; totalSupply 0 and name read at the block"
  claims: "040cf7e0a2b785ee00e711973e1847b001e02b47a3d75312583a0bc6174cee65"
related: []
---

## What happens

The sSuperUSD/USDC LP token sets allowances by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. No LP tokens exist at the block; add_liquidity can refill the pool.

## Evidence

- [permit](https://etherscan.io/address/0x39b2535b2d86c453e3dd8d81519458624bb38289#code) sets the allowance only if ecrecover returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) asserts the owner is not zero and the deadline has not passed, builds the EIP-712 digest over the owner's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 1406), bumps the nonce and calls _approve(_owner, _spender, _value) (line 1409). In the runtime code the output word at memory 0x240 is zeroed before the call to precompile 1, and the call forwards all gas (PUSH1 0x01 GAS STATICCALL), so a recovery that returns nothing compares 0 with a non-zero owner and reverts. approve (lines 1352-1362) calls _approve(msg.sender, _spender, _value) with no signature, so the same allowance stays open to a holder by a direct call. transferFrom (lines 1323-1337) only spends an allowance. This is the only recovery in the source; no ERC-1271 selector (final or legacy) is in the runtime code. Under EIP-8151 a holder whose account takes real code gets nothing back from ecrecover, so its permit reverts; it can still call approve. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and the source has no isValidSignature call.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL, once in the runtime code), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a stale-memory pass on an empty recovery: the output word at 0x240 is set to 0 just before the call, and permit asserts the owner is not zero.
- Ruled out: a second signed path: line 1406 is the only ecrecover in the source; liquidity and swap functions act for msg.sender or a receiver it names, with no signature.
- Ruled out: a 1,000-unit minimum locked at the zero address: add_liquidity mints all LP tokens to the receiver and _transfer refuses the zero address, so the dormant-pair rule does not apply.
- Ruled out: a proxy: the tool read no proxy; the code is a full Vyper pool of 18,355 bytes with no upgrade selector (0x3659cfe6, 0x4f1ef286 absent from the runtime code).
- Ruled out: the Curve name: the source header says Curve.Fi and the name CurveTwocryptoOptimized, but no check here shows Curve's factory deployed it, so the card names no team and calls it this pool, not Curve's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
