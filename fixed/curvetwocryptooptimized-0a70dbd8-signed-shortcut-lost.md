---
id: curvetwocryptooptimized-0a70dbd8-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still works, and the pool
  is empty.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0a70dbd806f71b515a2582f18349e7196a4e7979#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts take real code to approve spenders with approve instead of a signed permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no LP tokens exist at the block
  for:
  - justification
  - what
- id: bal0
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
  is: 0
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a70dbd806f71b515a2582f18349e7196a4e7979'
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
- who: r-0a70dbd8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve twocrypto pool LP token: permit accepts only ecrecover equal to the owner, beside a direct
    approve: PQ-19, INFORMATIONAL. The pool is empty at the block (no LP supply, none of either coin), but anyone
    can add liquidity. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (vy:1406) beside approve(msg.sender) (vy:1361); totalSupply 0 and coins(0)/coins(1) read as the two checked tokens, both balances 0"
  claims: "15a9ad60914e216bcac5a73d5b918ebdd3806cb34a2a8d8491c5a96361ef1e27"
related: []
---

## What happens

This Curve pool's LP token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit only; an EIP-7702 delegation keeps working. At the block no LP tokens exist and the pool holds neither coin.

## Evidence

- [permit](https://etherscan.io/address/0x0a70dbd806f71b515a2582f18349e7196a4e7979#code) sets the allowance only if the ECDSA signature recovers the owner.
- [approve](https://etherscan.io/address/0x0a70dbd806f71b515a2582f18349e7196a4e7979#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) requires a nonzero owner and an unexpired deadline, builds the EIP-712 digest with the owner's nonce, and asserts ecrecover(digest, v, r, s) == owner; it then bumps the nonce and calls _approve(owner, spender, value). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails for that owner. approve (lines 1351-1362) calls _approve(msg.sender, spender, value) and needs no signature, so the same allowance stays open by a direct call. At block 26,438,999 totalSupply is 0 and the pool holds 0 of both coins (crvUSD 0xf939...1b4e and 0xb45a...7305), so no holder can use either path today; anyone can add liquidity (add_liquidity, line 457, mints LP tokens at line 542) and make holders again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 1391-1409).
- Ruled out: a fixed gas amount for the recovery: the Vyper ecrecover builtin forwards the remaining gas, so nothing breaks with nobody migrating.
- Ruled out: not in use: the address is a deployed pool with its own state, not an implementation behind proxies; the dossier lists no copies.
- Ruled out: project: the source's author line names Curve.Fi as code author, but no check names the team that deployed this pool, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
