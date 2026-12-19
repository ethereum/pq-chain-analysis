---
id: curvetwocryptooptimized-a8b941f8-signed-shortcut-lost
format: 2
title: Pool LP token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xa8b941f8d16a6f85511c9230a7ddca1801d79548#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: code
  code: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  is: contract
  bytes: 18355
  says: the address holds runtime code (not an EIP-5202 blueprint starting with 0xfe71), so permit can run here
  for:
  - what
- id: permit-sel
  selector: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - what
- id: no-1271
  bytecode: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 wallet (isValidSignature selector absent)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector is absent in its shifted form too
  for:
  - evidence-1
  - what
- id: permit-ecrecover
  source: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA recovery equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit's only conditions before the recovery are a non-zero owner and the caller's own deadline
  for:
  - what
- id: nonce
  source: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  file: CurveTwocryptoOptimized.vy
  line: 1408
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: the per-owner nonce only advances on each permit and closes nothing
  for:
  - what
- id: approve
  source: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa8b941f8d16a6f85511c9230a7ddca1801d79548'
  fn: totalSupply()(uint256)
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
- who: r-a8b941f8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1addcd4de5c3d1b10f2ff4d1f0140cb38f92ec2461c47ff7b4163ff74c1208cd"
related: []
---

## What happens

This pool is also its LP token: holders allow spending by an ECDSA-signed permit or a plain approve call. Permit has no pause; no LP tokens exist yet. A holder whose account takes real code loses the permit; approve keeps working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xa8b941f8d16a6f85511c9230a7ddca1801d79548#code) accepts a signature only when ecrecover returns the owner; it asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0xa8b941f8d16a6f85511c9230a7ddca1801d79548#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks that the owner is not zero and the deadline has not passed (lines 1391-1392), builds the EIP-712 digest with the owner's nonce, and requires ecrecover of (v, r, s) to equal the owner (line 1406). It then raises the nonce (line 1408) and sets the allowance through _approve. approve (lines 1352-1362) sets the same allowance for msg.sender without a signature. No ERC-1271 call exists in the code. totalSupply is 0 at the block: the pool has no liquidity yet, so no holder exists today, but anyone who adds liquidity later gets LP tokens that permit covers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit only compares ecrecover with the owner (line 1406), and the runtime code has neither 0x1626ba7e nor its shifted form.
- Ruled out: a pause, phase or cap on permit: its only conditions are a non-zero owner, the caller's deadline and the owner's nonce (lines 1391-1408); the admin functions do not touch it.
- Ruled out: a blueprint: the code at the address is the pool's runtime code (18,355 bytes), not an EIP-5202 blueprint starting with 0xfe71.
- Ruled out: a team name: the source names Curve only in comments, so no project is set; the pool's LP name is not used as a team name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
