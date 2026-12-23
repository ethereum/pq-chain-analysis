---
id: curvetwocryptooptimized-60c11cb9-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its own account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their account takes real code.
evidence_level: source
checks:
- id: lp-token
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: 'the pool contract implements ERC-20 itself: it is its own LP token'
  for:
  - what
- id: coins
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 129
  has: 'coins: public(immutable(address[N_COINS]))'
  says: the pool holds a fixed pair of N_COINS (2) coins
  for:
  - what
- id: permit-ecdsa
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-twin
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit's only checks before the digest are a non-zero owner and an unexpired deadline, both arguments
  for:
  - notes
- id: lp-exit-burn
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity burns the caller's own LP tokens
  for:
  - notes
- id: lp-exit-pay
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 632
  has: self._transfer_out(i, withdraw_amounts[i], receiver)
  says: 'remove_liquidity pays out the caller''s share of each coin: the pool''s coins belong to its LPs'
  for:
  - notes
- id: no-1271
  bytecode: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  has: 0b135d3f
  absent: true
  says: nor the selector in its shifted form
  for:
  - evidence-1
  - what
- id: permit-selector
  selector: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: no-supply
  call: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: 'no LP tokens exist at the block: the pool answers as a running pool, and it is empty'
  for:
  - what
- id: pool-code
  code: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  is: contract
  bytes: 18355
  says: the address holds 18,355 bytes of runtime code
  for:
  - what
- id: add-open
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is an external function with no caller check
  for:
  - what
- id: add-mint
  source: '0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d'
  file: CurveTwocryptoOptimized.vy
  line: 556
  has: self.mint(receiver, d_token)
  says: the first deposit mints LP tokens to the receiver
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
- who: r-60c11cb9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP permit
    accepts only an ECDSA signature from the holder; approve sets the same allowance directly. Reader correction
    before the checks: the draft called the path dormant because no LP tokens exist; it now says live with no LP
    tokens yet, as for the other pools. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (CurveTwocryptoOptimized.vy:1406), no ERC-1271 in code, approve (line 1361) sets the same allowance; totalSupply 0, path live"
  claims: "251c3af422af2315f9fbcb5e4e338335ebb774ef739a01b0e78902c2166bac40"
related: []
---

## What happens

This two-coin pool is its own LP token; none exist at the block, and add_liquidity mints them for any caller. Its permit needs ECDSA to recover the holder. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x60c11cb90f3c2c6b68852a0216e08f5461a48d3d#code) needs ecrecover to return the owner and asks no ERC-1271; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) checks that the owner is not zero and the deadline has not passed, builds the EIP-2612 digest with the owner's nonce, and requires ecrecover(digest, v, r, s) == owner (line 1406); it then bumps the nonce and calls _approve(owner, spender, value). approve (line 1361) calls the same _approve for msg.sender. The only state on the path is the per-owner nonce, which only grows; no pause, phase or admin setting touches permit. At the block totalSupply is 0, so no holder has LP tokens yet; the path is live, and add_liquidity (line 457, no caller check) mints LP tokens to whoever deposits (line 556).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature and the runtime code has neither 1626ba7e nor 0b135d3f.
- Ruled out: PQ-17 or PQ-16: the recovered address is compared with the owner named in the call, and approve does the same act by a direct call.
- Ruled out: a blueprint copy that runs nothing: the code is 18,355 bytes of runtime code and totalSupply answers (0), so the pool runs here, empty.
- Ruled out: another recovery: ecrecover appears once in the source (line 1406).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
