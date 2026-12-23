---
id: curvetwocryptooptimized-8a9c98b6-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca#code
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
- id: author
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: lp-token
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20  # <--------------------- AMM contract is also the LP token.'
  says: the pool contract is its own LP token
  for:
  - what
- id: permit-fn
  selector: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: nonzero-owner
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: 'assert _owner != empty(address)  # dev: invalid owner'
  says: permit refuses the zero owner, so an empty recovery cannot match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve from any address returns true without a signature
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens are in circulation at the block
  for:
  - evidence-3
  - what
- id: balances0
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the first coin balance recorded by the pool is zero
  for:
  - evidence-3
  - what
- id: balances1
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the second coin balance recorded by the pool is zero
  for:
  - evidence-3
  - what
- id: coins0
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  says: the pool's first coin is the crvUSD token
  for:
  - what
- id: coins1
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0x01791f726b4103694969820be083196cc7c045ff'
  says: the pool's second coin is the YB token
  for:
  - what
- id: crvusd-symbol
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: symbol()(string)
  is: crvUSD
  says: the first coin's symbol is crvUSD
  for:
  - what
- id: yb-symbol
  call: '0x01791f726b4103694969820be083196cc7c045ff'
  fn: symbol()(string)
  is: YB
  says: the second coin's symbol is YB
  for:
  - what
- id: crvusd-bal
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  is: 0
  says: the pool holds no crvUSD at the block
  for:
  - evidence-3
  - what
- id: yb-bal
  call: '0x01791f726b4103694969820be083196cc7c045ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  is: 0
  says: the pool holds no YB at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: name()(string)
  is: test
  says: the LP token's name at the block is test
  for:
  - notes
- id: symbol
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: symbol()(string)
  is: test
  says: the LP token's symbol at the block is test
  for:
  - notes
- id: last-timestamp
  call: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  fn: last_timestamp()(uint256)
  is: 1760521907
  says: the pool's last price update is 1760521907, the timestamp of its deployment block 23582314
  for:
  - notes
- id: ecdsa-gas
  bytecode: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  has: 60015afa
  says: the ecrecover call pushes 0x01 and GAS before STATICCALL, not a fixed gas amount
  for:
  - notes
- id: add-liq
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 455
  - 477
  has: def add_liquidity(
  says: add_liquidity is external; its opening has no caller or pause check
  for:
  - notes
- id: add-liq-empty
  source: '0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: add_liquidity has a branch that re-instantiates an empty pool
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-8a9c98b6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized LP token: permit asserts ecrecover(digest, v, r, s) == _owner (CurveTwocryptoOptimized.vy
    1406) and refuses a zero owner (1391), while approve sets the caller''s allowance directly (1361). No ERC-1271
    selector; supply and both coin balances are 0 at the block, while add_liquidity is permissionless. Re-rated
    LOW to INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code; direct approve remains.
    Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: The Curve pool's LP token permit recovers with ecrecover and requires the signer to equal the non-zero owner; approve sets the caller's allowance directly; no ERC-1271 selector is present and the pool is empty at the block while add_liquidity is permissionless."
  claims: "4c8493fafe3d41b58adcfa3b0a94d95dbf2d840cd1cdc0ab464ef0c7864cbffb"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The pool has no LP tokens and holds no crvUSD or YB. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca#code) sets the caller's own allowance without a signature.
- [The pool](https://etherscan.io/address/0x8a9c98b6188a84d3f3a32e7aca4e4bbc4fd8feca#readContract) has no LP tokens in circulation and holds no crvUSD or YB.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1365-1410) builds the EIP-712 digest from _owner, _spender, _value, the owner's nonce and _deadline; line 1391 rejects a zero owner, and line 1406 asserts ecrecover(digest, _v, _r, _s) == _owner. It then increments nonces[_owner] (line 1408) and sets allowance[_owner][_spender] through _approve (line 1409; write at line 1290). Neither isValidSignature selector is in the deployed code, so the holder's account is never asked; EIP-8151's empty recovery (address zero) can never equal the non-zero owner. approve (lines 1351-1362) sets allowance[msg.sender][_spender] directly through the same _approve (line 1361), so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0, balances(0) and balances(1) are 0, and the pool holds no crvUSD or YB: it is empty. add_liquidity (lines 455-570, empty-pool branch at line 549) has no access check, so anyone can add liquidity and mint LP tokens, and the permit path stays open for future holders. Under EIP-8151 a holder whose account takes real code loses permit; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 1391-1409).
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: signature-rechecked (PQ-15): permit checks its signature in the same call that sets the allowance (lines 1406-1409); no signature is stored or re-checked later.
- Ruled out: a fixed gas amount: the compiled ecrecover call pushes 0x01 and GAS before STATICCALL (bytes 60015afa), not a constant; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: closed for good: the pool is empty at the block (totalSupply 0, balances 0), but add_liquidity has no access check or pause (lines 455-477) and has a branch to re-instantiate an empty pool (line 549), so the signed path can reopen for a future holder.
- Ruled out: an unused implementation or copy: the address has its own 18,355 bytes of code, is not a proxy (proxy_of empty), has its own name and coins, its code family has one member (copies 1), and the study's scan table shows no proxy, clone, delegate or 7702 account running its code. It was deployed in block 23,582,314 (2025-10-15), and totalSupply() was already 0 at block 23,600,000.
- Ruled out: a sender-gas-limits replay: none is listed in the dossier, and no transaction of this address is cited.
- Ruled out: a rated issue under this study: ecrecover is called with all gas (bytes 60015afa) and the signature is checked in the same call that uses it (lines 1406-1409); no later re-check or replay is on record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
