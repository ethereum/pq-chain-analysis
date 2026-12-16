---
id: curvetwocryptooptimized-740cf434-signed-shortcut-lost
format: 2
title: LP holders of this Curve pool whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b#code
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
- id: team
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: lp-token
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20  # <--------------------- AMM contract is also the LP token.'
  says: the pool contract is its own LP token
  for:
  - what
- id: permit-fn
  selector: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: version
  call: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  fn: version()(string)
  is: v2.1.0
  says: the deployed code answers the version constant of the verified source
  for:
  - what
- id: supply
  call: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool has no LP tokens at the block
  for:
  - what
- id: deposit
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is an external function with no caller restriction
  for:
  - what
- id: first-mint
  source: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: a deposit into an empty pool re-instantiates it and mints LP tokens to the receiver
  for:
  - what
- id: code-here-notes
  code: '0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b'
  is: contract
  says: the address holds the code the notes describe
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
- who: r-740cf434, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. Curve twocrypto pool (its own LP token): dormant, no LP supply but anyone can add liquidity. Refuter
    agreed after a live redo. Reader added a code check so the reviewer notes are backed; Card check ran on the
    final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (CurveTwocryptoOptimized.vy:1406), no 1271 path; approve (:1361) remains; supply 0 with open add_liquidity (:457, :549) stated dormant"
  claims: "9aabec51eaa218571e99dcd32b502c4f5aec21d716d72fe559ef5313831e6aef"
related: []
---

## What happens

This Curve pool is its own LP token and lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. The pool is empty today, with no LP tokens, and anyone can deposit to reopen it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x740cf434c1db5d26a878cfc5e36a0116a6db0b8b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) asserts the owner is not the zero address (line 1391) and the deadline has not passed (line 1392), builds the EIP-2612 digest over the stored nonce, and on line 1406 asserts that ecrecover of the signature equals the owner. It then bumps the nonce (line 1408) and sets the allowance (line 1409). approve (line 1352) sets the caller's own allowance on line 1361 with no signature. The source has no other ecrecover, no isValidSignature call and no code test, so under EIP-8151 an owner whose account has real code recovers to no address and its permit reverts; a delegated account still recovers. The pool's LP token is the pool contract itself (line 13), so permit gates LP-token allowances only; the pool's swap and liquidity functions take no signature. At the block totalSupply is 0: the pool is empty and dormant. add_liquidity (line 457) has no owner gate, and on an empty pool it re-instantiates the pool and mints the first LP tokens (lines 549-556), so any depositor reopens it and the permit path with it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the source has no isValidSignature, no 1271 selector and no code-length test; the bytecode checks no-1271 and no-1271-legacy re-test this on the deployed code.
- Ruled out: another signed function: line 1406 is the only ecrecover in the source.
- Ruled out: a pause or kill switch on permit: the source has none (no kill or pause identifiers); permit's guards are the non-zero owner, the deadline and the per-owner nonce, none of which a setting changes.
- Ruled out: a fixed gas amount for the recovery: Vyper's ecrecover builtin is used, not a raw call with a gas constant; the compiler pragma is 0.3.10 (line 1).
- Ruled out: a proxy: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; the source uses immutables and has no raw_call; version() answers the verified source's v2.1.0.
- Ruled out: a path closed for good: the pool holds no LP supply, but add_liquidity is open to anyone and mints on an empty pool, so the permit path reopens with the first deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
