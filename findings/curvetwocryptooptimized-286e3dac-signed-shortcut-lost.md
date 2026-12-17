---
id: curvetwocryptooptimized-286e3dac-signed-shortcut-lost
format: 2
title: MEEBS/PROS pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  fn: symbol()(string)
  is: MEEBS/PROS
  says: the pool token's symbol is MEEBS/PROS
  for:
  - what
- id: supply
  call: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool tokens are in supply at the block
  for:
  - what
- id: bal0
  call: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: '0'
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: '0'
  says: the pool holds none of its second coin
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-286e3dac1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve TwoCrypto-optimized pool MEEBS/PROS: LP permit is ecrecover only with no ERC-1271, approve
    stays open: PQ-19 INFORMATIONAL notice. Pool empty at the block (no LP supply, no coins). Refuter agreed. No
    correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (CurveTwocryptoOptimized.vy:1406), approve sets the caller's allowance (1361); permit has only a deadline guard; LP supply 0 is stated"
  claims: "2883a33ea4fd5f238f4a3d889635429ee75b44b634114db06a84194e577d3a34"
related: []
---

## What happens

This Curve pool's MEEBS/PROS token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool has no liquidity and no tokens in supply.

## Evidence

- [permit](https://etherscan.io/address/0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x286e3dacab57dd03d5b03dce4f7dfae39e500bb7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) builds the EIP-2612 digest and on line 1406 requires the ECDSA-recovered address to equal the holder before it sets the allowance. approve (line 1352) sets the caller's own allowance through _approve on line 1361. Nothing in the code calls the holder's account: neither isValidSignature selector is in the bytecode. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. At the block the pool holds none of its two coins and the LP supply is 0, so no holder exists yet; anyone who adds liquidity later becomes one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the bytecode and permit (lines 1366-1410) has no such branch.
- Ruled out: another signed function: ecrecover appears once in the source, in permit (line 1406).
- Ruled out: a proxy or copy running this code: the dossier lists no copies or dependents, and the reader's proxy search found none; the address is a deployed pool with its own state (symbol, coins), not an implementation.
- Ruled out: a rated issue: permit forwards all gas to the precompile (Vyper ecrecover), so no fixed gas amount; nothing else here recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
