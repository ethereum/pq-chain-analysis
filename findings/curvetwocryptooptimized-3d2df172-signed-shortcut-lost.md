---
id: curvetwocryptooptimized-3d2df172-signed-shortcut-lost
format: 2
title: crvUSD/UNIT0 LP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x3d2df172cb529fafa2753c5945c4a2432b735439#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: team
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: lp-token
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20  # <--------------------- AMM contract is also the LP token.'
  says: the pool contract is its own LP token
  for:
  - what
- id: permit-fn
  selector: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve from a fresh account returns true without a signature
  for:
  - action
  - evidence-2
  - justification
- id: permit-bad
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a permit whose signature does not recover the owner reverts
  for:
  - what
- id: version
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: version()(string)
  is: v2.1.0
  says: the deployed code answers the version constant of the verified source
  for:
  - notes
- id: name
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: name()(string)
  is: crvUSD / UNIT0
  says: the pool's token name is crvUSD / UNIT0
  for:
  - what
- id: supply
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool has no LP tokens at the block
  for:
  - evidence-2
  - what
- id: balances0
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: '0'
  says: the pool's tracked balance of coin 0 is zero
  for:
  - what
- id: balances1
  call: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: '0'
  says: the pool's tracked balance of coin 1 is zero
  for:
  - what
- id: coin0
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  is: '0'
  says: the pool holds no crvUSD at the block
  for:
  - notes
- id: coin1
  call: '0x48b847cf774a5710f36f594b11fc10e2e59bba72'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  is: '0'
  says: the pool holds no UNIT0 at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  is: '0'
  says: the pool holds no ETH at the block
  for:
  - notes
- id: deposit
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is an external function with no caller restriction
  for:
  - what
- id: first-mint
  source: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: a deposit into an empty pool re-instantiates it and mints LP tokens to the receiver
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: code-here
  code: '0x3d2df172cb529fafa2753c5945c4a2432b735439'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3d2df1721, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve TwoCrypto-optimized crvUSD/UNIT0 pool, its own LP token: permit is ecrecover only, approve
    stays open: PQ-19 INFORMATIONAL notice. Empty at the block; add_liquidity reopens it. Refuter agreed. No correction
    by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (CurveTwocryptoOptimized.vy:1406), approve (1361) stays direct; empty pool (totalSupply 0) is stated as dormant, reopened by add_liquidity"
  claims: "7c4d7c3c80653936dfd3fdc59422cf931fb7eface65a5fa6932e87dc29637d9b"
related: []
---

## What happens

This Curve pool is its own LP token; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is empty at the block, with no LP tokens; anyone can deposit to reopen it.

## Evidence

- [permit](https://etherscan.io/address/0x3d2df172cb529fafa2753c5945c4a2432b735439#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3d2df172cb529fafa2753c5945c4a2432b735439#code) sets the caller's own allowance without a signature; the pool has no LP tokens at the block.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) asserts the owner is not the zero address (line 1391), builds the EIP-2612 digest over the stored nonce, and on line 1406 asserts that ecrecover(digest, v, r, s) equals the owner, then bumps the nonce and sets the allowance. approve (line 1352) sets the caller's own allowance on line 1361 with no signature. The source has no other ecrecover, no isValidSignature call and no code test, so under EIP-8151 an owner whose account has real code recovers to no address and its permit reverts; a delegated account still recovers. The pool is its own LP token (line 13), so permit gates LP-token allowances only; swaps and liquidity take no signature. At the block totalSupply is 0 and both tracked balances are 0: the pool is empty, and it holds no crvUSD, no UNIT0 and no ETH. add_liquidity (line 457) has no caller restriction, and on an empty pool it re-instantiates the pool and mints the first LP tokens (lines 549-556), so any depositor reopens the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the source has none; checks no-1271 and no-1271-legacy re-test the deployed bytecode.
- Ruled out: another signed function: line 1406 is the only ecrecover in the verified source.
- Ruled out: a pause on permit: the source has none; its guards are the non-zero owner, the deadline and the per-owner nonce.
- Ruled out: a fixed gas amount for the recovery: the Vyper ecrecover builtin is used (pragma 0.3.10), not a raw call with a gas constant.
- Ruled out: a rated issue: the dossier lists no replay and no transaction for this address; nothing breaks with nobody migrating.
- Ruled out: a proxy or an implementation: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; the study's copies and runs tables list no other runner of this code; version() answers v2.1.0 of the verified source.
- Ruled out: a path closed for good: the pool has no LP supply, but add_liquidity is open to anyone and mints on an empty pool.
- Ruled out: whose: the pool holds nothing at the block (value 0), so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
