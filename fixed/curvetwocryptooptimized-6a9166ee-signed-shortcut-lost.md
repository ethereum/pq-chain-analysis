---
id: curvetwocryptooptimized-6a9166ee-signed-shortcut-lost
format: 2
title: stTESTUSD pool share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x6a9166ee5626bf232a942f7ab4e6023d47e69e03#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: author
  source: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 5
  - 9
  has: '@notice A Curve AMM pool for 2 unpegged assets'
  says: the verified source describes the contract as a Curve AMM pool
  for:
  - what
- id: permit-body
  source: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1363
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool shares exist at the block
  for:
  - what
- id: symbol
  call: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  fn: symbol()(string)
  is: stTESTUSD
  says: the share token's symbol is stTESTUSD
  for:
  - what
- id: coin0
  call: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xBAe9f1221FcBE8AdCC70885F8f4E2c2EFc384435'
  says: the pool's first coin
  for:
  - what
- id: coin1
  call: '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0xf939E0A03FB07F59A73314E73794Be0E57ac1b4E'
  says: the pool's second coin
  for:
  - what
- id: bal0
  call: '0xbae9f1221fcbe8adcc70885f8f4e2c2efc384435'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  is: 0
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a9166ee5626bf232a942f7ab4e6023d47e69e03'
  is: 0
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
- who: r-6a9166ee, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Curve stTESTUSD pool share permit requires ecrecover == holder (line 1406), approve
    open (1352-1363); empty pool anyone can join. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: curvetwocryptooptimized-6a9166ee-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "26cba8651ae602cb3309f6e83c614fc540c2711bea7d01e3f79ec4346a5e45f9"
related: []
---

## What happens

This Curve pool's stTESTUSD share token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares exist at this block and the pool holds none of its two coins.

## Evidence

- [permit](https://etherscan.io/address/0x6a9166ee5626bf232a942f7ab4e6023d47e69e03#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6a9166ee5626bf232a942f7ab4e6023d47e69e03#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) asserts the owner is not zero (line 1391) and the deadline has not passed (line 1392), builds the EIP-712 digest with the owner's nonce, and asserts that ecrecover equals the owner (line 1406) before raising the nonce and setting the allowance. There is no pause flag, role or other guard on this path. approve (line 1352) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's permit signatures are refused; a delegated account still recovers. The address is a deployed pool, not a blueprint: factory(), admin() and coins() return set values. totalSupply() is 0 at the block, so nobody holds shares now; add_liquidity (line 457) has no caller check, so shares can be minted again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 1391-1406).
- Ruled out: another signed function: ecrecover appears only on line 1406 of the source.
- Ruled out: an unused implementation or blueprint: the address answers factory(), admin() and coins(0)/coins(1) with set values, so it is a pool with its own state; its share supply is 0 at the block, which the card states.
- Ruled out: a path closed for good: permit has no pause or role guard, and add_liquidity has no caller check, so shares can exist again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
