---
id: curvetwocryptooptimized-60df5dcb-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code, and approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts take real code to use approve; permit stops accepting their signatures.
evidence_level: source
checks:
- id: lp-token
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: 'the pool contract implements ERC-20 itself: it is its own LP token'
  for:
  - what
- id: permit-recover
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1394
  has: assert block.timestamp <= _deadline
  says: permit's guards are a non-zero owner, the signed deadline and the owner's nonce; no pause or phase
  for:
  - what
- id: approve
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: 'remove_liquidity burns the caller''s LP tokens and pays out its share of the pool''s coins: the coins belong
    to LP holders'
  for:
  - notes
- id: factory-src
  source: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  file: CurveTwocryptoOptimized.vy
  line: 227
  has: factory = Factory(msg.sender)
  says: the pool stores its deployer as its factory
  for:
  - notes
- id: code
  code: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  is: contract
  bytes: 18355
  says: the address holds 18,355 bytes of runtime code of its own
  for:
  - notes
- id: no-1271
  bytecode: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector, so it never asks an owner with code
  for:
  - action
  - evidence-1
  - what
- id: allgas
  bytecode: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  has: 60015afa
  says: the precompile is called with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: supply
  call: '0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens exist at the block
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
- who: r-60df5dcb, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (CurveTwocryptoOptimized.vy:1406) and approve (1361) sets the same allowance directly; no 1626ba7e in code, no pause guard; supply 0 stated"
  claims: "923682a5109af6a3af8f4b4dd91f957f6a5e85e4bc438d2589b7aa15381457b4"
related: []
---

## What happens

This pool is also its own LP token. Its permit sets an allowance when ecrecover returns the owner, and asks no ERC-1271. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit is live, but no LP tokens exist yet at the block.

## Evidence

- [permit](https://etherscan.io/address/0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a#code) sets the allowance only if `ecrecover(digest, _v, _r, _s) == _owner`; the code asks no ERC-1271.
- [approve](https://etherscan.io/address/0x60df5dcbf10e9885dfc8bc91e3d1cf4439ae986a#code) sets the same allowance for the caller, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks that the owner is not zero (1391) and that the deadline has not passed (1392), reads the owner's nonce (1394), builds the EIP-712 digest and requires ecrecover to return the owner (1406). It then bumps the nonce (1408) and calls _approve (1409). approve (line 1361) calls the same _approve for msg.sender. The precompile call forwards all remaining gas. The permit path reads no pause, kill flag, phase or owner: its only state is the owner's nonce, which only goes up, so the path is live at the block; totalSupply is 0, so no holder has LP tokens yet. The pool was created by its factory (the constructor stores msg.sender as factory, line 227) and runs its own code at its own address, not behind a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code, and the source has no isValidSignature.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile with all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a guard that closes permit: lines 1391-1410 read only the arguments and the owner's nonce; no pause or kill flag exists in the source.
- Ruled out: an implementation used only by proxies: the address holds its own 18,355-byte pool code (not a blueprint), and the constructor stores its deployer as factory with the pool's own immutables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
