---
id: curvetwocryptooptimized-c8238c8e-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit on this pool token
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and the direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that move to real code to approve spenders with a direct approve call; permit stops accepting
  them.
evidence_level: source
checks:
- id: permit
  source: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA-recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: permit's checks are a non-zero owner, the deadline and the ECDSA match, then it sets the allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  fn: name()(string)
  is: CANA/USDT
  says: the pool token's name on chain is CANA/USDT
  for:
  - what
- id: supply
  call: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - evidence-3
  - what
- id: addliq
  source: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 455
  - 477
  has: assert amounts[0] + amounts[1] > 0
  says: add_liquidity is external and its first check is only that some coins are added
  for:
  - what
- id: reseed
  source: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 547
  - 557
  has: (re)instatiating an empty pool
  says: add_liquidity re-seeds an empty pool and mints LP tokens
  for:
  - what
- id: addtx
  tx: '0x5ea47d24a115e657b22ab91c927460a1377ca03e5b08ac5dfa95c712588db260'
  to: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  ok: true
  says: an add_liquidity call to the pool succeeded
  for:
  - what
- id: reopen-call
  call: '0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677'
  fn: add_liquidity(uint256[2],uint256)(uint256)
  args:
  - - 250000000000000000000
    - 7029311117
  - 0
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x01995a697752266d8e748738aaa3f06464b8350b':
      stateDiff:
        '0x8eec1c9afb183a84aac7003cf8e730bfb6385f6e43761d6425fba4265de3a9eb': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
        '0xe164fd461d73047bbebab87869f7cca877a25b2faaa604a950b67c04ab883f7b': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x06bb1b9bc4293ba066a12274418b7ea4df183c2e4e6b39591987369520ca3956': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
        '0xbe84f0cac79e68a16689cb6e7ded3ac50652a7588ed1fa16c6ce2c987b15de85': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  is: 1326213740504572753121
  says: add_liquidity from any address with funded balances mints LP tokens at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8238c8e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3 (holds; stronger backing): the addtx check shows only a successful call to the pool; check
    reopen-call (add_liquidity with only the depositor''s token balances and allowances overridden) mints 1326213740504572753121
    LP at the block and should back the reopen claim (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees; its add_liquidity call check now backs the reopen claim. ECDSA-only permit, dormant
    path anyone can reopen, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 (vy:1406), approve stays direct (vy:1361); totalSupply 0 and the reopen call show the path dormant"
  claims: "243a4f0eae430e9737e960f99045095970d5b46416471660c47cee75e413469d"
related: []
---

## What happens

This CANA/USDT pool's LP token takes approvals by a signed permit or by a direct approve call. Permit accepts only ECDSA, so holders whose accounts take real code lose it; an EIP-7702 delegation keeps working. The path is dormant: no LP tokens exist, and anyone can reopen it by adding liquidity.

## Evidence

- [permit](https://etherscan.io/address/0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677#code) requires the ECDSA-recovered address to equal the owner and asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677#code) sets the caller's allowance directly, with no signature.
- [totalSupply](https://etherscan.io/address/0xc8238c8ebb10f774bbd3cf53349bf2fa75a3a677#readContract) is 0, so nobody holds LP tokens to approve with.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks a non-zero owner and the deadline, builds the EIP-712 digest and asserts ecrecover(digest, v, r, s) == _owner, then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits fail. approve (lines 1352-1362) sets the caller's own allowance without a signature. totalSupply is 0 at the block, so no account has LP tokens for an allowance to spend: the path is dormant. add_liquidity (line 457) has no caller check and re-seeds an empty pool (line 549), so any depositor reopens it; the transaction cited is a successful add_liquidity call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit only compares ecrecover's result with _owner (lines 1366-1410).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
