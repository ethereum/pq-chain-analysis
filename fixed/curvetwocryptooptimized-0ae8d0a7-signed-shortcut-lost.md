---
id: curvetwocryptooptimized-0ae8d0a7-signed-shortcut-lost
format: 2
title: Curve LP token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when an LP holder moves its own account to real code, and that holder can still approve
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders with approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: the LP token has a permit function
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: name
  call: '0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d'
  fn: name()(string)
  args: []
  is: SMFC/AMC
  says: the pool was initialized with its own name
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
- who: r-0ae8d0a7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve twocrypto pool LP token (SMFC/AMC): permit accepts only an ECDSA signer equal to the owner,
    with no ERC-1271 path, beside a direct approve: PQ-19, INFORMATIONAL. No LP supply at the block. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 path (CurveTwocryptoOptimized.vy:1406) beside approve for msg.sender (:1361); totalSupply 0 read on the node; fits PQ-19"
  claims: "6ca4f585ab7f8105d2141e717a1a7437ec0cac14557d2c1ae117d729133821a8"
related: []
---

## What happens

This Curve pool's LP token lets a holder grant an allowance by a signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works. No LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d#code) requires the ECDSA-recovered signer to equal the owner and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x0ae8d0a7bfcdfe906ea34a87fe25244e2040af0d#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) requires a non-zero owner and an unexpired deadline, builds the EIP-712 digest with the owner's nonce, and asserts ecrecover(digest, v, r, s) == _owner (line 1406); on success it bumps the nonce and calls _approve(_owner, _spender, _value). approve (lines 1352-1362) calls _approve(msg.sender, _spender, _value) for the caller with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the assert fails for that owner; an EIP-7702 delegated account still recovers. The pool's totalSupply is 0 at the block, so no LP holder exists yet; anyone can add liquidity and receive LP tokens later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call and permit compares only the recovered address (line 1406).
- Ruled out: an unused implementation: the pool sets its own name in its constructor and name() returns SMFC/AMC at the block; it is a deployed pool, not code behind proxies.
- Ruled out: a sibling pool with the same code (0x0a70dbd8…) is its own card; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
