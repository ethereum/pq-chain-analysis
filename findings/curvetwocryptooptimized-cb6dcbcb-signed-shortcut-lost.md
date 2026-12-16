---
id: curvetwocryptooptimized-cb6dcbcb-signed-shortcut-lost
format: 2
title: Curve pool token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves the account to real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly once the account takes real code; sign permit only before that, or keep an EIP-7702
  delegation.
evidence_level: source
checks:
- id: pool-notice
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  line: 8
  has: '@notice A Curve AMM pool for 2 unpegged assets'
  says: the verified source calls the contract a Curve AMM pool for two assets
  for:
  - notes
- id: permit-ecrecover
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with ECDSA and requires the recovered address to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-grants
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid signature grants the spender an allowance from the owner's balance
  for:
  - evidence-2
- id: approve-direct
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve grants the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lp-token
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 12
  - 13
  has: 'implements: ERC20'
  says: the pool implements the ERC20 interface, so its LP token is the pool itself
  for:
  - notes
- id: no-erc1271
  selector: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no final ERC-1271 hook; the signed path is ECDSA only
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy signature hook is absent too
  for:
  - notes
- id: supply
  call: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool has issued no LP tokens at the block
  for:
  - evidence-3
  - what
- id: no-eip1967
  storage: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: team
  source: '0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source credits the contract to Curve.Fi
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cb6dcbcb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CurveTwocryptoOptimized: the pool''s LP permit requires bare ecrecover to equal the call-named owner
    (source line 1406) with no ERC-1271 path in source or bytecode, beside a direct approve (lines 1352-1361); the
    pool is empty at the block (totalSupply 0), so the notice speaks of what a future holder would lose. PQ-19 migration
    notice, INFORMATIONAL, confirmed, no open questions. Refuter agreed (15 checks: no 1626ba7e/20c13b0b selector,
    EIP-1967 slot empty, code hash matches, ETH and both coins zero).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "5db14a2fd013ac7db3dc6a807ff0be258c96915c2a7c8e0bf16f32293aa40986"
related: []
---

## What happens

The pool's token lets a holder approve a spender with an ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code loses permit; approve still works, nothing is locked. At the block the pool has issued no LP tokens; no holder relies on either path today.

## Evidence

- [permit](https://etherscan.io/address/0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba#code) recovers the signature and requires the recovered address to equal the named owner (line 1406).
- [approve](https://etherscan.io/address/0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba#code) grants the same allowance from the caller's account, with no signature (lines 1352-1361).
- The [pool](https://etherscan.io/address/0xcb6dcbcb1da63acc01e6cc9804d0aee5a0dbb3ba) had issued no LP tokens at the block (total supply 0).

## Reviewer notes

### Mechanism

permit (lines 1366-1412) builds the EIP-712 digest from the cached domain separator and the owner's nonce, requires block.timestamp to be within the deadline, then asserts that ecrecover(digest, v, r, s) equals _owner (line 1406), the account named in the call. On success it bumps the owner's nonce and grants the allowance through _approve (line 1409), the same internal function approve (lines 1352-1362) calls for msg.sender (line 1361); _approve writes allowance[owner][spender] (lines 1289-1290). Under EIP-8151 ecrecover returns nothing when the recovered account holds real code, so the assert reverts and the signed approval is gone for that holder; a 7702 delegation still recovers. approve is a direct call from the holder's account and is unchanged. The pool implements the token itself (lines 12-13), and had issued no LP tokens at the block (total supply 0), so no holder has a path to lose today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only signature check in the verified source is permit's ECDSA recovery (one ecrecover in the file), and the final and legacy ERC-1271 selectors are absent from the runtime code.
- Ruled out: the address being unused implementation code: the EIP-1967 implementation slot is empty, so it is not a proxy; it is the pool itself.
- Ruled out: the signed path being closed: permit is live and unguarded; only the empty LP supply (checked) keeps anyone from using it, and nothing in the code pauses or closes it.
- Ruled out: a fixed gas amount on the recovery: the ecrecover call takes no gas argument in the source (line 1406), so nothing here fails on activation day.
- Ruled out: a later re-check of a signature others relied on: permit is checked in the call that uses it, so this stays a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
