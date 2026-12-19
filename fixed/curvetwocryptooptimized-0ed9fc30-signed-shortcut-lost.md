---
id: curvetwocryptooptimized-0ed9fc30-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: author
  source: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: permit
  source: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token's total supply is zero, so no holder exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ed9fc30, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve twocrypto pool LP token: permit accepts only an ECDSA signature of the owner, beside approve
    for the caller; no LP supply at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover == owner (permit, recover); approve is direct (approve); no LP supply at the block (supply); team named (author)"
  claims: "72dc288e14d081c4867c092522a0007fae4eb118540940b7eb2cdce8fdfa8ac5"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The pool has no LP tokens, so no holder has a permit to lose today. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0ed9fc30de042b37f9f7efab6e1435bc0eb434da#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (line 1366) asserts a non-zero owner (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest with the owner's nonce, and on line 1406 requires ecrecover(digest, v, r, s) to equal the owner before it bumps the nonce and sets the allowance (line 1409). No pause flag or other guard sits on this path. approve (line 1352) sets the caller's own allowance on line 1361 without a signature, so the same act stays open by a direct call. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the verified source contains no isValidSignature and no other branch in permit.
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a rated issue: ecrecover is a Vyper builtin with no fixed gas amount in the source, and the dossier lists no replay for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
