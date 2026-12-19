---
id: curvetwocryptooptimized-1d4be492-signed-shortcut-lost
format: 2
title: rsERG/WETH Curve pool LP permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only after its account takes real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x1d4be492d20f126d11f21e839e7931072ae9cc86#code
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
- id: permit-def
  source: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is the signed path that grants an allowance
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit recovers the signer with ecrecover and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit sets the holder's allowance once the signature matches
  for:
  - evidence-1
  - what
- id: permit-revert
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a permit whose signature recovers anyone other than the holder is refused
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: an approve call from any address returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: pool-name
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  fn: name()(string)
  is: rsERG/WETH
  says: the pool's token name is rsERG/WETH
  for:
  - what
- id: n-coins
  source: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  file: CurveTwocryptoOptimized.vy
  line: 124
  has: 'N_COINS: constant(uint256) = 2'
  says: the pool has two coins
  for:
  - what
- id: coin0
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0x6c060ba738af39a09f3b45ac6487dfc9ebb885f6'
  says: coin 0 is rsERG
  for:
  - evidence-3
  - what
- id: coin1
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: coin 1 is WETH
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens are in circulation at this block
  for:
  - evidence-3
  - what
- id: bal0
  call: '0x6c060ba738af39a09f3b45ac6487dfc9ebb885f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  is: '0'
  says: the pool holds no rsERG
  for:
  - evidence-3
  - what
- id: bal1
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d4be492d20f126d11f21e839e7931072ae9cc86'
  is: '0'
  says: the pool holds no WETH
  for:
  - evidence-3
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
- who: r-1d4be492, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve rsERG/WETH pool 0x1d4be492d20f126d11f21e839e7931072ae9cc86: permit recovers the holder
    with ecrecover and requires equality (CurveTwocryptoOptimized.vy lines 1366-1410, assertion at 1406); approve
    (1352-1361) sets the caller''s own allowance. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes
    real code loses only permit; approve still works. At block 26,438,999 totalSupply is 0 and both coin balances
    are 0. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CurveTwocryptoOptimized permit recovers the holder and requires equality (line 1406) while approve sets the caller's own allowance (line 1361); the pool has no supply and holds nothing at the block; the PQ-19 migration notice holds."
  claims: "b81e2097c6b3af0f245412e93102680e67a58c9db86fecb712e729252f1dc232"
related: []
---

## What happens

The rsERG/WETH pool's permit recovers the holder with ECDSA and requires the result to equal the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. At this block the pool holds neither of its two coins and has no LP tokens.

## Evidence

- [permit](https://etherscan.io/address/0x1d4be492d20f126d11f21e839e7931072ae9cc86#code) recovers the holder with ecrecover and requires the recovered address to equal the holder.
- [approve](https://etherscan.io/address/0x1d4be492d20f126d11f21e839e7931072ae9cc86#code) sets the caller's own allowance without a signature; no ERC-1271 selector is in the runtime code.
- [The pool](https://etherscan.io/address/0x1d4be492d20f126d11f21e839e7931072ae9cc86#readContract) has no LP tokens in circulation and holds none of its two coins at this block.

## Reviewer notes

### Mechanism

CurveTwocryptoOptimized.vy is a Curve two-coin AMM whose LP token is the pool itself. permit (lines 1366-1410) rejects a zero owner and an expired deadline, builds the EIP-712 digest from the stored nonce, then requires ecrecover(digest, _v, _r, _s) == _owner (line 1406); on success it increments the nonce and calls _approve(_owner, _spender, _value) (line 1409). approve (lines 1352-1361) calls _approve(msg.sender, _spender, _value) directly. ecrecover appears once in the verified source, at line 1406; the code never calls the holder's account and holds neither ERC-1271 selector. Every staticcall in the runtime code forwards GAS, so no recovery has a fixed gas amount. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a holder whose account takes real code fails the equality and loses permit; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 0, both coin balances are 0 and the pool holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a holder with code: permit has no call to the holder, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: Another signed function: ecrecover appears once in the verified source, in permit at line 1406.
- Ruled out: A fixed gas amount below 6,100: every staticcall in the runtime code forwards GAS, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: An unused implementation or a retired copy: this is a factory-deployed pool (factory 0x98ee851a00abeE0d95D08cF4CA2BdCE32aeaAF7F) with its own immutable name rsERG/WETH and coin pair, verified, not a proxy.
- Ruled out: A signature another party holds and re-checks later: permit is checked in the same call that uses it, so this is a notice, not a re-checked signature.
- Ruled out: A missing direct path: approve sets the caller's own allowance, and an approve call from any address returns true.
- Ruled out: Funds at stake at this block: totalSupply is 0 and the pool holds none of rsERG or WETH (balanceOf reads are 0, internal balances are 0, ETH is 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
