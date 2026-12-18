---
id: curvetwocryptooptimized-dab2ee21-signed-shortcut-lost
format: 2
title: Curve WBTC/USDT pool permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, and only once a holder's account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdab2ee2189ea5d4d2e514abf1661143a98fef02e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell future holders to use approve from their own account instead of permit once that account takes real
  code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-not-zero
  source: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: the owner permit names cannot be the zero address the change recovers for an account with code
  for:
  - what
- id: approve
  source: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the pool's runtime code
  for:
  - evidence-1
- id: mint
  source: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 542
  - 556
  has: self.mint(receiver, d_token)
  says: adding liquidity mints the pool's own token to the depositor
  for:
  - what
- id: name
  call: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  fn: name()(string)
  is: WBTC/USDT
  says: the pool's own token is named WBTC/USDT
  for:
  - what
- id: coin0
  call: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's first coin is USDT
  for:
  - evidence-2
  - what
- id: coin1
  call: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the pool's second coin is WBTC
  for:
  - evidence-2
  - what
- id: usdtsym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the pool's first coin identifies itself as USDT
  for:
  - what
- id: wbtcsym
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: the pool's second coin identifies itself as WBTC
  for:
  - what
- id: supply
  call: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - evidence-2
  - what
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  is: 0
  says: the pool holds none of its first coin
  for:
  - evidence-2
  - what
- id: wbtcbal
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  is: 0
  says: the pool holds none of its second coin
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  is: 0
  says: the pool holds no ETH
  for:
  - evidence-2
  - what
- id: proxy
  storage: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the pool is not a proxy'
  for:
  - upgradeable
- id: team
  source: '0xdab2ee2189ea5d4d2e514abf1661143a98fef02e'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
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
- who: r-dab2ee21-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve''s TwocryptoOptimized pool for WBTC and USDT, whose LP token is the pool itself: permit asserts
    the ecrecover-recovered signer equals the named owner and has no ERC-1271 path in the 18,355-byte runtime code
    (both selectors checked), so a holder whose account takes real code loses permit while approve keeps working
    by direct call. PQ-19 INFORMATIONAL, impact liveness: at the block the pool has no LP supply, holds neither
    coin nor ETH, and is not a proxy, so nothing breaks until holders exist and one migrates unprepared. Action:
    future holders use approve from their own account once their account takes real code. Project curve, named by
    the source''s @author line. No corrections: author and both refuters agreed unchanged (the first refuter added
    the shifted-1271-selector check that closed that variant gap); verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit asserts the recovered signer equals the named owner (ecrecover, with the zero-owner guard at owner-not-zero), approve sets the caller's allowance by direct call (approve), and the ERC-1271 selector is absent from the 18,355-byte runtime code (erc1271; the first refuter additionally closed the shifted-variant gap). The pool's identity and dormant state hold: its own token is named WBTC/USDT with USDT and WBTC as coins (name, coin0, coin1, usdtsym, wbtcsym), adding liquidity mints the pool's own token (mint), and at the block there is no LP supply and it holds neither coin nor ETH (supply, usdtbal, wbtcbal, ethbal). Not a proxy, per the empty EIP-1967 slot (proxy); project curve is named by the source's @author line (team). INFORMATIONAL PQ-19, impact liveness, fits the migration-notice rubric."
  claims: "dfe64babfa5d0e644e1f435f4dc197603e316731efbf4535e829382d7cb8d9f8"
related: []
---

## What happens

This Curve pool for WBTC and USDT is its own LP token. A holder grants an allowance by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation still recovers. No LP tokens exist and it holds nothing.

## Evidence

- [permit](https://etherscan.io/address/0xdab2ee2189ea5d4d2e514abf1661143a98fef02e#code) requires the ECDSA signer to equal the named owner and has no ERC-1271 path; approve sets the allowance for the caller.
- At the block the [pool](https://etherscan.io/address/0xdab2ee2189ea5d4d2e514abf1661143a98fef02e#code) has no LP supply and holds none of its two coins.

## Reviewer notes

### Mechanism

permit (lines 1366-1411) asserts the named owner is not zero (line 1391), builds the EIP-2612 digest over the pool's domain (lines 1393-1404) and asserts ecrecover(digest, v, r, s) == _owner (line 1406), then bumps the owner's nonce and sets allowance[_owner][_spender] (lines 1409-1410). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 1352-1362) sets allowance[msg.sender][_spender] through _approve (lines 1361, 1289) with no signature, so the same act stays open by a direct call. add_liquidity mints the pool's own token to the depositor (lines 542, 556), so holders are the pool's LPs. At block 26,438,999 totalSupply is 0, the pool holds 0 of both coins and 0 ETH, and its priced-token read is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit's only check on the signature is the ecrecover comparison (line 1406), and the ERC-1271 selector is absent from the runtime code.
- Ruled out: another signed path: permit is the only function in the verified source that recovers a signature; the swap, liquidity and admin functions take none.
- Ruled out: a signature another party holds and the pool checks later (a rated issue beside this notice): permit checks the signature inside the call that sets the allowance; nobody holds it beforehand.
- Ruled out: a fixed gas amount on the recovery: the recovery is Vyper's ecrecover builtin, which forwards all but a 64th of the remaining gas, not a constant below the new price; the dossier lists no replay for this address.
- Ruled out: the pool being closed or paused: permit stays open to any holder; there simply are none (no supply, nothing held, no calls in the study's 90-day read).
- Ruled out: proxies or clones running this code with other state: the EIP-1967 slot is empty here and the dossier records no delegation; its row records one copy of the code.
- Ruled out: value at the address beyond what the checks cover: both coin balances and the ETH balance are 0 and the tool's priced-token read is 0; tokens outside the pair are not enumerated (no log scan), so the card claims no more than the supply, the two coins and ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
