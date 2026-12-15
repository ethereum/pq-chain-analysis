---
id: curvetwocryptooptimized-5c57a107-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x5c57a1079eb7d570dbbaa482cd234510bd3d8534#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops for accounts with real code and that approve still sets the same allowance.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: guard-owner
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: permit refuses the zero owner
  for:
  - what
- id: guard-deadline
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit's only time check is the deadline the signer chose
  for:
  - what
- id: nonce
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 1408
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: the per-owner nonce is advanced by permit itself and caps nothing
  for:
  - what
- id: approve
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: factory-src
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 227
  has: factory = Factory(msg.sender)
  says: the pool stores its deployer as its factory
  for:
  - notes
- id: ncoins
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  line: 124
  has: 'N_COINS: constant(uint256) = 2'
  says: the pool holds two coins
  for:
  - what
- id: permit-body
  source: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1410
  has: assert block.timestamp <= _deadline
  says: permit asserts only a non-zero owner, the deadline and the signature, then advances the nonce and sets the
    allowance
  for:
  - what
- id: permit-sel
  selector: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no1271
  bytecode: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
  - what
- id: code
  code: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  is: contract
  bytes: 18355
  says: the address holds the pool's runtime code
  for:
  - notes
- id: supply
  call: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
- id: factory
  call: '0x5c57a1079eb7d570dbbaa482cd234510bd3d8534'
  fn: factory()(address)
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: the pool was deployed by this factory and is a pool in its own right, not an implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5c57a107, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP permit
    accepts only an ECDSA signature from the holder; approve sets the same allowance directly. Live, though no LP
    tokens exist at the block. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == _owner (CurveTwocryptoOptimized.vy:1406), no 1271 selector; approve (1352-1362) sets the same allowance directly; guards 1391-1392 only; totalSupply 0"
  claims: "cb4bb1953071224074c8378a9015a6bebdffd8da9821e3630db56a766e76e8a0"
related: []
---

## What happens

This two-coin pool is its own LP token; a holder approves a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit has no pause, and no LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x5c57a1079eb7d570dbbaa482cd234510bd3d8534#code) needs ecrecover to return the owner, with no ERC-1271 branch; approve sets the allowance directly.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks that the owner is not zero (1391) and that the deadline has not passed (1392), builds the EIP-712 digest with the owner's current nonce, requires ecrecover of it to equal the owner named in the call (1406), bumps the nonce (1408) and sets the allowance through _approve (1409). approve (1352-1362) sets the same allowance for the caller with no signature, and transferFrom (1323-1336) spends either. The pool is its own LP token. The pool was created by its factory (constructor line 227 stores msg.sender as factory), with its own name, coins and salt as immutables, so it is not an implementation used by others.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code has neither 0x1626ba7e nor its one-bit-shifted form 0x2c4d74fc, and permit has only the ecrecover comparison (line 1406).
- Ruled out: a stored or fixed signer (rotate-signer-before-migrating): the recovered address is compared with the owner named in the call, whose own allowance it sets.
- Ruled out: an act lost for good: approve (lines 1352-1362) is the direct twin, so the holder keeps the same act.
- Ruled out: a guard that closes the path: permit has no pause, kill flag, window or cap; its guards are a non-zero owner, a deadline the signer picks and a per-owner nonce that permit itself advances.
- Ruled out: not in use here: the address is a pool its factory (0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f) deployed with its own state, not an implementation that proxies run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
