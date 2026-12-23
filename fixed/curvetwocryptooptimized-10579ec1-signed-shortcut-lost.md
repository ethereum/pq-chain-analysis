---
id: curvetwocryptooptimized-10579ec1-signed-shortcut-lost
format: 2
title: LP token permits stop working for holders who move to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x10579ec16ff6852481ef9072bc0c657056dfd45b#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1408
  has: assert block.timestamp <= _deadline
  says: permit's guards are the owner, the caller's deadline and the owner's nonce; no flag or pause
  for:
  - what
- id: approve
  source: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no1271
  bytecode: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x10579ec16ff6852481ef9072bc0c657056dfd45b'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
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
- who: r-10579ec1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized LP token: permit ECDSA-only, approve the direct twin, no pause. PQ-19
    migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to return the owner, no 1271 selector in code; approve direct; no pause or guard beyond deadline and nonce in source"
  claims: "e2d6bcae53e525f4b11da713a8b017d319a664233822a9c584ad3991ce2ca1ba"
related: []
---

## What happens

This pool's LP token takes permit: an allowance its holder signs with ECDSA, accepted only when the recovered address is the holder. A holder whose account takes real code can no longer sign one. Approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x10579ec16ff6852481ef9072bc0c657056dfd45b#code) requires ecrecover to return the owner and asks no ERC-1271 check.
- [approve](https://etherscan.io/address/0x10579ec16ff6852481ef9072bc0c657056dfd45b#code) sets the same allowance for the caller by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) checks that the owner is not zero (1391) and the deadline argument (1392), builds the EIP-712 digest with the owner's nonce (1394), requires ecrecover to equal the owner (1406), increments the nonce (1408) and sets the allowance through _approve. No flag, pause or phase sits on this path; the deadline is the caller's argument and the nonce only orders an owner's permits, so the path is live while the code is there. approve (1361) sets the same allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: a pause or kill that closes permit: the function body (lines 1391-1408) checks only the owner, the deadline and the nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
