---
id: curvetwocryptooptimized-54556355-signed-shortcut-lost
format: 2
title: HHH pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x54556355c9f0449494e8d1700d9b4c8b101c6a90#code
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
  bytecode: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool token exists at the block
  for:
  - what
- id: symbol
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: symbol()(string)
  is: HHH
  says: the pool token's symbol is HHH
  for:
  - what
- id: coin0
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's first coin
  for:
  - what
- id: coin1
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  says: the pool's second coin
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the first coin is USDT
  for:
  - what
- id: pepe-sym
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: symbol()(string)
  is: PEPE
  says: the second coin is PEPE
  for:
  - what
- id: bal0
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: '0'
  says: the pool records no USDT
  for:
  - what
- id: bal1
  call: '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: '0'
  says: the pool records no PEPE
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  is: '0'
  says: the pool holds no USDT
  for:
  - what
- id: pepe-bal
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54556355c9f0449494e8d1700d9b4c8b101c6a90'
  is: '0'
  says: the pool holds no PEPE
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
- who: r-54556355, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Curve HHH pool LP token permit ECDSA-only (line 1406), approve open; empty pool
    anyone can join. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: curvetwocryptooptimized-54556355-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "c836aa1225ce4527d8007d96b1ba886434adedb49ddbec5f9a901e480e79b16f"
related: []
---

## What happens

This USDT and PEPE pool's HHH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is empty: no HHH token exists and it holds no USDT or PEPE.

## Evidence

- [permit](https://etherscan.io/address/0x54556355c9f0449494e8d1700d9b4c8b101c6a90#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x54556355c9f0449494e8d1700d9b4c8b101c6a90#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1408) asserts the owner is not zero (line 1391) and the deadline has not passed (line 1392), builds the EIP-712 digest with the owner's nonce, and asserts that ecrecover returns the owner (line 1406) before raising the nonce and setting the allowance. There is no pause flag or role check on the path. approve (lines 1352-1363) sets the caller's own allowance with no signature. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. At the block the pool is empty: totalSupply is 0 and both coin balances are 0, so no holder exists yet; anyone can add liquidity and become one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 1391-1406).
- Ruled out: another signed function: line 1406 is the only ecrecover in the source.
- Ruled out: an implementation or retired copy: this is a pool with its own coins, factory and admin, with no copies on record; it is empty (no supply) but open to add_liquidity, so it is filed as in use.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, not a call with a constant gas stipend in the source; nothing here breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
