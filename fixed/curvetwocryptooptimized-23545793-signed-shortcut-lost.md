---
id: curvetwocryptooptimized-23545793-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit needs an ecrecover match with the owner; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x2354579380cad0518c6518e5ee2a66d30d0149be#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 5
  has: '@title CurveTwocryptoOptimized'
  says: the contract is titled CurveTwocryptoOptimized
  for:
  - name
- id: permitfn
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is declared as an external function
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1366
  - 1410
  has: ecrecover(
  says: the whole permit function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitact
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit approves the spender for the owner
  for:
  - what
- id: approvefn
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: 'def approve(_spender: address, _value: uint256) -> bool:'
  says: approve is a direct function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveact
  source: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve approves for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no isValidSignature selector
  for:
  - what
- id: supply
  call: '0x2354579380cad0518c6518e5ee2a66d30d0149be'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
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
- who: r-0x23545793, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit needs an ecrecover match with the owner; the holder''s own approve
    call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (CurveTwocryptoOptimized.vy:1366-1410) asserts ecrecover(...) == _owner (1406), then _approve; approve (1361) uses msg.sender; no isValidSignature in source or runtime."
  claims: "4477c48b04bc91261cff74c0841a1be591a0610651c4bc59bb6fca5a74c0507b"
related: []
---

## What happens

The contract's permit function recovers the signer with ecrecover and requires it to equal the owner. It then approves the spender. An owner whose account takes real code is refused, while the holder's own approve call still works. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x2354579380cad0518c6518e5ee2a66d30d0149be#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x2354579380cad0518c6518e5ee2a66d30d0149be#code) approves for the caller with no signature.

## Reviewer notes

### Mechanism

permit (header permitfn; whole body permit) recovers the signer with ecrecover and compares it with the owner (cmp), then approves (permitact). The runtime has no isValidSignature selector (no1271). approve (approvefn, approveact) approves for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permitfn, permit) has none and the selector is absent from the runtime (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
