---
id: curvetwocryptooptimized-f92a583a-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xf92a583ae0241c1924cf5a039555d18ec9082d5c#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: lp-token
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: the pool contract itself implements the ERC-20 LP token
  for:
  - what
- id: permit-guards
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit's guards before the recovery are a nonzero owner and a deadline the signer chose
  for:
  - evidence-1
  - what
- id: permit-nonce
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  line: 1394
  has: 'nonce: uint256 = self.nonces[_owner]'
  says: the signed message carries the owner's own nonce
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the named owner
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: permit-approve
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1408
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: after the recovery permit bumps the nonce and sets the owner's allowance
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pool-code
  code: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  is: contract
  bytes: 18355
  says: the address holds the pool's runtime code
  for:
  - what
- id: supply
  call: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the pool answers totalSupply at the block, so it runs as a pool, and no LP tokens are outstanding
  for:
  - what
- id: no-1271
  bytecode: '0xf92a583ae0241c1924cf5a039555d18ec9082d5c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f92a583a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): LP holders whose accounts take real code
    lose this pool''s permit. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (CurveTwocryptoOptimized.vy:1391-1409) sets allowance only on ecrecover == _owner with no stored guard; approve (1361) does the same act directly; no 1271 selector; supply 0 read"
  claims: "2c10de649dfe4bdea22993643d7f91d62ffb582e1134f899a03d723b4f42474b"
related: []
---

## What happens

This two-coin pool is its own LP token; none exist at the block. Its permit sets an allowance when an ECDSA signature recovers the holder; it checks a deadline and nonce, no pause: it is live. A holder whose account takes real code loses permit but can still approve; EIP-7702 delegations work.

## Evidence

- [permit](https://etherscan.io/address/0xf92a583ae0241c1924cf5a039555d18ec9082d5c#code) sets the allowance only when ecrecover returns the named owner, after checking the deadline and nonce.
- [approve](https://etherscan.io/address/0xf92a583ae0241c1924cf5a039555d18ec9082d5c#code) sets the same allowance for the caller with no signature.
- The pool's [runtime code](https://etherscan.io/address/0xf92a583ae0241c1924cf5a039555d18ec9082d5c#code) has no ERC-1271 selector, so an owner with real code is never asked.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) requires a nonzero owner (1391) and an unexpired deadline (1392), reads the owner's nonce (1394), builds the EIP-712 digest and requires ecrecover(digest, v, r, s) == _owner (1406). It then bumps the nonce (1408) and sets the allowance through _approve (1409). approve (1352-1362) sets the same allowance for msg.sender with no signature. No stored flag, window or cap is read on the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit calls only ecrecover (line 1406) and the runtime code lacks the isValidSignature selector 0x1626ba7e.
- Ruled out: a closed or dormant path: permit reads no stored switch (lines 1391-1409), and the address answers totalSupply() (0) at the block, so it runs as a pool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
