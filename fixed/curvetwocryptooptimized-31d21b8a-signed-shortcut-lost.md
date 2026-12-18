---
id: curvetwocryptooptimized-31d21b8a-signed-shortcut-lost
format: 2
title: Curve ALPH/USDT LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x31d21b8ae1436d862ae1318484a040b23e71e628#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  fn: name()(string)
  is: ALPH/USDT
  says: the LP token's name is ALPH/USDT
  for:
  - what
- id: permit-fn
  selector: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit reverts unless the ECDSA-recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint
  source: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  file: CurveTwocryptoOptimized.vy
  line: 542
  has: self.mint(receiver, d_token)
  says: add_liquidity mints LP tokens to the depositor's receiver
  for:
  - whose
- id: burn
  source: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity burns the caller's own LP tokens to pay out its share
  for:
  - whose
- id: refill
  source: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 549
  - 556
  has: (re)instatiating an empty pool
  says: add_liquidity has a branch that refills an empty pool
  for:
  - what
- id: supply
  call: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP token supply is 0
  for:
  - evidence-3
  - what
- id: bal-alph
  call: '0x590f820444fa3638e022776752c5eef34e2f89a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  is: '0'
  says: the pool holds 0 of its first coin
  for:
  - what
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  is: '0'
  says: the pool holds 0 USDT
  for:
  - what
- id: last-exit
  logs: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  topic: '0xdd3c0336a16f1b64f172b7bb0dad5b2b3c7c76f91e8c4aafd6aae60dce800153'
  from: 25830000
  to: 25831999
  count: 1
  says: one RemoveLiquidity event in blocks 25,830,000 to 25,831,999
  for:
  - evidence-3
  - what
- id: last-exit-tx
  tx: '0xb56a91a63162294fc3d39f5c03cc636efef0029951a2abfc632bb5260a73ab6c'
  to: '0x31d21b8ae1436d862ae1318484a040b23e71e628'
  ok: true
  says: the withdrawal transaction called the pool and succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31d21b8a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve ALPH/USDT LP permit is ECDSA-only, direct approve open; dormant
    (supply 0) but refillable. The refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c70dee1e6c546f438e084d3a86249faf2559de72caf95f761bc3839d0038a5b5"
related: []
---

## What happens

This Curve ALPH/USDT pool's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no LP tokens exist and the pool holds neither coin, but anyone can deposit again.

## Evidence

- [permit](https://etherscan.io/address/0x31d21b8ae1436d862ae1318484a040b23e71e628#code) requires the ECDSA-recovered address to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x31d21b8ae1436d862ae1318484a040b23e71e628#code) sets the caller's own allowance without a signature.
- The [last withdrawal](https://etherscan.io/tx/0xb56a91a63162294fc3d39f5c03cc636efef0029951a2abfc632bb5260a73ab6c) burned the remaining LP tokens; the supply is zero at the block.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) builds the EIP-2612 digest and asserts on line 1406 that ecrecover equals _owner, then bumps the nonce and sets the allowance. approve (line 1361) sets the caller's allowance directly. Neither ERC-1271 selector is in the runtime code, so a holder with real code is never asked. Under EIP-8151 ecrecover returns nothing for such a holder, so permit reverts for it; approve still works. LP tokens are minted to the depositor's receiver in add_liquidity (line 542, and line 556 for an empty pool) and burned from the caller in remove_liquidity (line 595), so the pool's coins belong to its liquidity providers. At block 26,438,999 totalSupply is 0 and the pool holds 0 ALPH and 0 USDT and no ETH; the only transaction in the 90 days before is 0xb56a91a63162294fc3d39f5c03cc636efef0029951a2abfc632bb5260a73ab6c (2026-08-25), a remove_liquidity whose RemoveLiquidity event reports a token supply of 0. add_liquidity has a branch that re-instantiates an empty pool, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, whose hash matches the dossier's code hash 0x01747375d5212111e89900012eff20e8a641bb5bd3bceb65a30f5adda71e9e9a.
- Ruled out: a closed path: add_liquidity re-instantiates an empty pool (line 549-556), so permit can serve new holders.
- Ruled out: a rated issue: permit forwards all gas to the recovery (no fixed gas in Vyper's ecrecover) and no replay of this address is in the dossier; nothing here breaks with nobody migrating.
- Ruled out: other signed functions: permit is the only ecrecover in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
