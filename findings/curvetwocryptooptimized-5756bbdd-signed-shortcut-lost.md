---
id: curvetwocryptooptimized-5756bbdd-signed-shortcut-lost
format: 2
title: LP token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x5756bbddc03dab01a3900f01fb15641c3bfcc457#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts take real code to grant allowances with approve, not permit.
evidence_level: source
checks:
- id: recover
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts only a signature whose ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lptoken
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: the pool contract is itself the ERC-20 LP token
  for:
  - what
- id: remove
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 575
  - 595
  has: self.burnFrom(msg.sender, _amount)
  says: LP holders burn their own LP tokens to take back the pool's coins
  for:
  - notes
- id: no1271
  bytecode: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permitsel
  selector: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - notes
- id: supply
  call: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: code
  code: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  is: contract
  says: the address holds the pool's runtime code
  for:
  - notes
- id: seed
  source: '0x5756bbddc03dab01a3900f01fb15641c3bfcc457'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 548
  - 556
  has: self.mint(receiver, d_token)
  says: add_liquidity into an empty pool mints LP tokens to the depositor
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
- who: r-5756bbdd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP token
    permit recovers the holder with ECDSA only; approve sets the same allowance. Live, though no LP tokens exist
    at the block until a deposit mints them. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (vy:1406) then _approve (1409), approve gives the same allowance by direct call (1360); no 1271 selector, totalSupply 0, empty pool re-seeds (548-556)"
  claims: "de1dd9cfd4b2d4fc7b00da0f97c3bc5e33ec59d7eee17949cba84f8974815068"
related: []
---

## What happens

This pool's LP token grants allowances by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live, but no LP tokens exist at the block; a deposit into the empty pool mints them.

## Evidence

- [permit](https://etherscan.io/address/0x5756bbddc03dab01a3900f01fb15641c3bfcc457#code) requires the ECDSA-recovered address to equal the owner, then sets the allowance; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x5756bbddc03dab01a3900f01fb15641c3bfcc457#code) sets the same allowance for the caller by a direct call.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) requires a nonzero owner (1391) and a deadline not passed (1392), builds the EIP-712 digest with the owner's nonce, requires ecrecover(digest, v, r, s) == owner (1406), bumps the nonce (1408) and calls _approve(owner, spender, value) (1409). approve (1352-1362) calls the same _approve with msg.sender. The pool is the LP token (line 13). No flag, pause or phase guards permit; its code has no setter and no upgrade path for it. At the block totalSupply is 0: no LP holder exists, and add_liquidity re-seeds an empty pool (lines 548-556), so the path is live with nobody using it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and the runtime code has neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: another recovery: ecrecover appears once in the source, in permit (line 1406).
- Ruled out: a closed path: permit has no flag, pause or window beyond the caller's own deadline and the owner's nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
