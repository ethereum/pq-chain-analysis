---
id: curvetwocryptooptimized-03eed7f6-signed-shortcut-lost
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
  address: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819#code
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
  code: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  is: contract
  says: the address holds runtime code (not an EIP-5202 blueprint starting with 0xfe71), so permit can run here
  bytes: 18355
  for:
  - what
- id: permit-sel
  selector: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - what
- id: no-1271
  bytecode: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 wallet (isValidSignature selector absent)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector is absent in its shifted form too
  for:
  - evidence-1
  - what
- id: permit-ecrecover
  source: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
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
  source: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit's only conditions before the recovery are a non-zero owner and the caller's own deadline
  for:
  - what
- id: nonce
  source: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
  file: CurveTwocryptoOptimized.vy
  line: 1408
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: the per-owner nonce only advances on each permit and closes nothing
  for:
  - what
- id: approve
  source: '0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-03eed7f6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized pool (runtime pool code, not a blueprint): LP-token permit accepts only
    ecrecover == owner, approve the direct twin, no pause. PQ-19 migration notice, INFORMATIONAL (was LOW), impact
    liveness; no project, since the name appears only in comments. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (1406), approve direct (1352-1362); pool runtime code with no ERC-1271 selector in either form"
  claims: "4a58b092fa7848cb59e8a1923606c8b63413e422735a4e6c5e0590d8e3a276f3"
related: []
---

## What happens

This pool is also its LP token, and lets holders allow spending by an ECDSA-signed permit or by a plain approve call. The permit has no pause or switch, so it runs at the block. A holder whose account takes real code loses the permit; approve keeps working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819#code) accepts a signature only when ecrecover returns the owner; it asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0x03eed7f6e2e7f07eb42ed2d60e615d63f437b819#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks that the owner is not zero and the deadline has not passed, builds the EIP-712 digest with the owner's nonce, and requires ecrecover of (v, r, s) to equal the owner (line 1406). It then raises the nonce (line 1408) and sets the allowance through _approve. approve (lines 1352-1362) sets the same allowance for msg.sender without a signature. No ERC-1271 call exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit only compares ecrecover with the owner (line 1406), and the runtime code has neither 0x1626ba7e nor its shifted form.
- Ruled out: a pause, phase or cap on permit: its only conditions are a non-zero owner, the caller's deadline and the owner's nonce (lines 1391-1408); the admin functions (ramp_A_gamma, stop_ramp_A_gamma, apply_new_parameters) do not touch it.
- Ruled out: a blueprint: the code at the address is the pool's runtime code, not an EIP-5202 blueprint starting with 0xfe71.
- Ruled out: a team name: the source names Curve only in its docstring, which is a comment, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
