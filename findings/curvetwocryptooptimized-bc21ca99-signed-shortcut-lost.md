---
id: curvetwocryptooptimized-bc21ca99-signed-shortcut-lost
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
  address: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbc21ca999f743bc35bd8d6094eb78eac43738fe8#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly once the account takes real code; sign permit only before that, or keep an EIP-7702
  delegation.
evidence_level: source
checks:
- id: pool-notice
  source: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  file: CurveTwocryptoOptimized.vy
  line: 8
  has: '@notice A Curve AMM pool for 2 unpegged assets'
  says: the verified source calls the contract a Curve AMM pool for two assets
  for:
  - what
- id: permit-ecrecover
  source: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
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
  source: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid signature grants the spender an allowance from the owner's balance
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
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
- id: no-erc1271
  selector: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the token has no ERC-1271 hook; the signed path is ECDSA only
  for:
  - notes
- id: supply
  call: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool has issued no LP tokens at the block
  for:
  - evidence-3
  - what
- id: no-eip1967
  storage: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: team
  source: '0xbc21ca999f743bc35bd8d6094eb78eac43738fe8'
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
reviews:
- who: r-bc21ca99, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CurveTwocryptoOptimized pool that is its own xUSD/yUSD LP token: permit recovers with a bare ecrecover
    that must equal the owner named in the call (line 1406), approve stands beside it with no signature, and no
    ERC-1271 path exists in source or bytecode; at block 26438999 totalSupply is 0, so no holder relies on either
    path today. INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s account takes real code,
    and approve keeps working (fix: use approve directly or keep an EIP-7702 delegation). No corrections: author
    and refuter agree on every part, and the refuter re-probed ERC-1271 with the standard selector 0x1626ba7e, confirming
    it absent.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers with ecrecover == the named owner (line 1406), approve stands beside it with no signature, no ERC-1271 selector in source or deployed code, and totalSupply is 0 at block 26438999; the refuter independently probed the standard 0x1626ba7e selector and confirmed it absent, and agreed on every part. INFORMATIONAL is the category rule's rating for a notice that breaks only when a holder moves its own account to code."
  claims: "d471445106e27da5a5334c1a86a09905f29f4687f35602486a26b15af6f8fdfa"
related: []
---

## What happens

The pool's LP token lets a holder approve a spender with an ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code loses permit; approve still works, nothing is locked. At the block the pool has issued no LP tokens; no holder relies on either path today.

## Evidence

- [permit](https://etherscan.io/address/0xbc21ca999f743bc35bd8d6094eb78eac43738fe8#code) recovers the signature and requires the recovered address to equal the named owner (line 1406).
- [approve](https://etherscan.io/address/0xbc21ca999f743bc35bd8d6094eb78eac43738fe8#code) grants the same allowance from the caller's account, with no signature (lines 1352-1361).
- The [pool](https://etherscan.io/address/0xbc21ca999f743bc35bd8d6094eb78eac43738fe8) had issued no LP tokens at the block (total supply 0).

## Reviewer notes

### Mechanism

permit (lines 1366-1411) builds the EIP-712 digest from the cached domain separator and the owner's nonce, requires block.timestamp to be within the deadline, then asserts that ecrecover(digest, v, r, s) equals _owner (line 1406) - the account named in the call. On success it bumps the owner's nonce and grants the allowance through _approve (line 1409), the same internal function approve (lines 1352-1362) calls for msg.sender (line 1361); _approve writes allowance[owner][spender] (lines 1289-1292). Under EIP-8151 ecrecover returns nothing when the recovered account holds real code, so the assert reverts and the signed approval is gone for that holder; a 7702 delegation still recovers. approve is a direct call from the holder's account and is unchanged. This is the pool's own LP token: the pool implements the token (name xUSD/yUSD, symbol XY on chain). The pool had issued no LP tokens at the block, so no holder has a path to lose today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only signature check in the verified source is permit's ECDSA recovery (one ecrecover in the file), and the final and legacy ERC-1271 selectors are absent from the runtime code.
- Ruled out: the address being unused implementation code: the EIP-1967 implementation slot is empty, so it is not a proxy; it is the pool itself and was called once in the 90 days to the block.
- Ruled out: the signed path being closed: permit is live and unguarded; only the empty LP supply (checked) keeps anyone from using it, and nothing in the code closes it.
- Ruled out: a fixed gas amount on the recovery: the source gives the ecrecover call no gas constant and the study's scan of this code recorded none, so nothing fails on activation day.
- Ruled out: a later re-check of a signature others relied on: permit is checked in the call that uses it, so this stays a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
