---
id: curvetwocryptooptimized-748b9786-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3#code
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
- id: recover
  source: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1410
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature recovering to the owner named in the call, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: author
  source: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: no-1271
  bytecode: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: gasfwd
  bytecode: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  has: 602061024060806101c060015afa
  says: 'the call to the signature precompile forwards all remaining gas: no constant below the new price'
  for:
  - justification
- id: supply
  call: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: coin0
  call: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's first coin
  for:
  - what
- id: coin1
  call: '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the pool's second coin
  for:
  - what
- id: bal0
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
  is: '0'
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3'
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
- who: r-748b9786, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve twocrypto-optimized pool LP token: permit accepts only the named owner''s ECDSA signature
    (no ERC-1271, all gas); approve stays open. Empty pool (no LP supply, no USDT or WBTC). LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "8985553cc2fbe0a853714e5fc4ec4ac03f1f2cf28f31c283deede758cbe3921c"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block the pool has no LP tokens and holds none of its two coins, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x748b9786d4e5e438652ace2eb1ae6cafae7a32c3#code) sets the caller's own allowance without a signature, so the act stays open after any migration.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) asserts that the owner named in the call is non-zero and that the deadline has not passed, hashes the EIP-2612 Permit struct with the pool's EIP-712 domain separator and the owner's nonce, and asserts that ecrecover(digest, v, r, s) equals _owner; only then does it bump the nonce and set allowance[_owner][_spender]. No pause flag, role or other guard sits on this path. In the deployed bytecode the only call to the signature precompile is a STATICCALL to address 1 with all remaining gas forwarded, so the recovery is not capped at the old price. Under EIP-8151 a recovery returns nothing when the recovered account holds real code, so such a holder can no longer satisfy the assert and permit reverts; an EIP-7702 delegation still recovers. approve (line 1361) sets the caller's own allowance; transfer, transferFrom, remove_liquidity and remove_liquidity_one_coin act on the caller's own balance or an existing allowance; none recovers a signature. At the block the pool (coins USDT and WBTC by its coins() reads) has totalSupply 0, both stored balances 0, and holds 0 of each coin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount that fails every recovery on activation day: the bytecode's only call to the signature precompile forwards all remaining gas (bytes 0x602061024060806101c060015afa).
- Ruled out: An ERC-1271 path for holders with code: the final and legacy isValidSignature selectors are absent from the runtime code, and permit compares the recovered address with _owner directly.
- Ruled out: A second signed path: permit is the only function that recovers a signature (one ecrecover in the source, line 1406).
- Ruled out: Held funds this change could lock: totalSupply 0, balances(0) and balances(1) 0, and the pool's balanceOf in both coins is 0 at the block; LP holders exit through remove_liquidity without a signature.
- Ruled out: An unused implementation: the address is a factory-deployed pool with its own state (coins, factory and price_scale set), not a proxy; the dossier records no transaction calling it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
