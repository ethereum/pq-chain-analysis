---
id: curvetwocryptooptimized-539bd319-signed-shortcut-lost
format: 2
title: uDEAD/USDC pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x539bd3192f8006cdb9339591c30df1cdfe26a2eb#code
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
- id: permit-def
  source: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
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
  bytecode: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  fn: name()(string)
  is: uDEAD/USDC
  says: the LP token's name is uDEAD/USDC
  for:
  - what
- id: supply
  call: '0x539bd3192f8006cdb9339591c30df1cdfe26a2eb'
  fn: totalSupply()(uint256)
  is: 0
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
- who: r-539bd319, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Curve uDEAD/USDC LP token permit accepts only ecrecover == owner (line 1406), approve
    open (line 1361), all gas; supply 0 but pool in use. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: curvetwocryptooptimized-539bd319-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "4326d9eeaad9860b11b4f27f24a834ca1c161b91a188a49b7b42d0052e726150"
related: []
---

## What happens

This Curve pool's LP token, uDEAD/USDC, lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No LP tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x539bd3192f8006cdb9339591c30df1cdfe26a2eb#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x539bd3192f8006cdb9339591c30df1cdfe26a2eb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (line 1366) asserts the owner is not zero (line 1391) and the deadline has not passed (line 1392), builds the EIP-712 digest with the owner's nonce, and asserts ecrecover(digest) == _owner (line 1406) before setting the allowance. No pause, role or kill flag guards permit. approve (line 1352) sets msg.sender's allowance directly (line 1361). Neither isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the bytecode, and permit has no such branch (lines 1366-1410).
- Ruled out: another signed function: permit is the only ecrecover in the source.
- Ruled out: an unused implementation: the address is a pool with its own state (name uDEAD/USDC, coins set); totalSupply is 0 at the block, so no holder can use permit today, but anyone can add liquidity and mint LP tokens.
- Ruled out: a guard closing permit: only the zero-owner and deadline asserts sit before the recovery; no pause exists in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
