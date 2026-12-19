---
id: pancakepair-4ab6702b-signed-shortcut-lost
format: 2
title: WBTC/WETH Cake-LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve and burn stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  name: PancakePair
  code: verified
  code_url: https://etherscan.io/address/0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 402703
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: name
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: name()(string)
  is: Pancake LPs
  says: the chain names the LP token Pancake LPs
  for:
  - what
- id: token0
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: token0()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the pair's token0 is 0x2260fac5…c599
  for:
  - what
- id: token1
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's token1 is 0xc02aaa39…6cc2
  for:
  - what
- id: wbtc-sym
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: token0 is WBTC
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token1 is WETH
  for:
  - what
- id: reserves
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '312975529'
  - '111653096468519736096'
  - '1794954971'
  says: reserves of 3.13 WBTC and 111.65 WETH, last updated about four hours before the block
  for:
  - what
  - whose
- id: wbtc-held
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  is: '312975529'
  says: the pair holds 3.13 WBTC
  for:
  - what
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  is: '111653096468519736096'
  says: the pair holds 111.65 WETH
  for:
  - what
- id: supply
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: totalSupply()(uint256)
  is: '180517407552724'
  says: 'LP tokens are outstanding: providers hold shares of the reserves'
  for:
  - what
  - whose
- id: feeto-lp
  call: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fF8A32eBB4aDf398B0e45C5baF8cCB06CEe196f'
  is: '53970436891'
  says: the factory's fee recipient holds about 0.03% of the LP supply; the rest is the providers'
  for:
  - whose
- id: permit-fn
  selector: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - notes
- id: approve-fn
  selector: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  file: contracts/PancakeFactory.sol
  line: 199
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  file: contracts/PancakeFactory.sol
  line: 208
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  file: contracts/PancakeFactory.sol
  line: 209
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Pancake: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  file: contracts/PancakeFactory.sol
  lines:
  - 181
  - 182
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn-body
  source: '0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8'
  file: contracts/PancakeFactory.sol
  lines:
  - 395
  - 401
  has: uint liquidity = balanceOf[address(this)];
  says: burn redeems the LP tokens sent to the pair for a share of the reserves, with no signature
  for:
  - evidence-2
  - justification
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ab6702b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: burn does not ''pay out LP tokens sent to the pair''; it burns the LP tokens sent
    to the pair and pays out the pair''s WBTC and WETH pro rata (PancakeFactory.sol lines 401-410). Say: ''approve
    sets the caller''s own allowance, and burn redeems LP tokens sent to the pair for their share of WBTC and WETH,
    both without a signature.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review to carry the 8,140-address Pancake pair family''s card (pairs get no per-copy
    rows; the unused copy 0xb57d...7f13 is removed). PancakePair WBTC/WETH from factory 0x1097...b362 (3.13 WBTC,
    111.65 WETH; reserves updated hours before the block). permit requires ecrecover == owner, no ERC-1271; approve
    sets the same allowance, and burn redeems LP sent to the pair, both without a signature. INFORMATIONAL PQ-19
    notice, impact liveness, consistent with the filed pair cards. LP holders: one EOA 88.94% (seeded the pool),
    a contract 11.01%, the fee recipient 0.03%; users'' funds. Refuter objected only to evidence-2''s description
    of burn (''pays out LP tokens''); the reader corrected it to ''redeems LP tokens sent to the pair for their
    WBTC and WETH'' and resubmitted ACCEPTED.'
related: []
---

## What happens

This Pancake LP pair holds 3.13 WBTC and 111.65 WETH for its liquidity providers, who approve a spender of their LP tokens by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4ab6702b3ed3877e9b1f203f90cbef13d663b0e8#code) sets the caller's own allowance, and burn redeems LP tokens sent to the pair for their WBTC and WETH, both without a signature.

## Reviewer notes

### Mechanism

permit (lines 199-211) builds the EIP-712 digest with the holder's nonce, recovers the signer with plain ecrecover on line 208 (no fixed gas amount) and requires it to be non-zero and equal to the holder on line 209 before setting the allowance. approve (lines 181-184) sets the caller's own allowance with no signature. A holder can also exit without any allowance: it transfers its LP tokens to the pair and calls burn (lines 395-418), which burns the pair's own LP balance and pays out the reserves pro rata. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. At the block the pair (factory 0x1097053Fd2ea711dad45caCcc45EfF7548fCB362) pairs WBTC and WETH, holds 312,975,529 WBTC base units and 111.65 WETH, matching its reserves last updated at 1794954971, about four hours before the block (timestamp 1794969479). Its LP supply is 180,517,407,552,724; address zero holds the 1,000 locked at the first mint and the factory's feeTo 0x7fF8A32eBB4aDf398B0e45C5baF8cCB06CEe196f holds 53,970,436,891 (about 0.03%); the rest belongs to the liquidity providers, whose share of the reserves this is. The pair has no owner and is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit (lines 199-211) has no such branch.
- Ruled out: a break with nobody migrating: permit calls ecrecover with all remaining gas (line 208), no fixed amount; no replay of this pair is in the dossier.
- Ruled out: another signed function: permit's ecrecover on line 208 is the only recovery in the source.
- Ruled out: an unused copy: the reserves changed about four hours before the block and the pair holds them; the family's unused copy 0xb57d2851e981ee95d0ee5bce9b80b938d7767f13 was removed for that reason, and this row carries the 8,140-address family's card (pairs get no per-copy rows).
- Ruled out: a conflict with filed pair cards (pancakepair-0275fd33, pancakepair-e819eba0, the UniswapV2Pair cards): they rate the same permit-beside-approve code an INFORMATIONAL notice; this card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
