---
id: liquiditygaugev6-c55ed332-signed-shortcut-lost
format: 2
title: Curve CDCETH gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose signer equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: symbol
  call: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  fn: symbol()(string)
  is: CDCETH-gauge
  says: the gauge's token is the CDCETH gauge deposit
  for:
  - what
- id: supply
  call: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lptoken
  call: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  fn: lp_token()(address)
  is: '0xff193b129cdf13300b182c12229f4a7d2a2b1d1f'
  says: the gauge's LP token is 0xff193b129cdf13300b182c12229f4a7d2a2b1d1f
  for:
  - what
- id: lpheld
  call: '0xff193b129cdf13300b182c12229f4a7d2a2b1d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: reward
  call: '0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7'
  fn: reward_count()(uint256)
  is: 0
  says: no reward stream is configured at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c55ed332, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve CDCETH gauge (LiquidityGaugeV6): permit requires ecrecover(digest) to equal the owner named
    in the call (line 573) with no ERC-1271 path (docstring claims support the code never implements), approve stands
    beside it, and the refuter executed a real EIP-2612 permit at the block with a fresh key to prove the signed
    path live; the gauge is empty at block 26438999 (totalSupply 0, 0 LP, 0 ETH). INFORMATIONAL PQ-19 migration
    notice (fix: use approve directly or keep an EIP-7702 delegation); set_killed gates only CRV minting, so the
    path is not closed. No corrections: the refuter agreed with no objections.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit requires ecrecover to equal the owner named in the call (line 573) with no ERC-1271 path, approve stands beside it, and the refuter executed a real EIP-2612 permit at the block with a fresh key to prove the signed path live; the gauge is empty (totalSupply 0, 0 LP, 0 ETH) and set_killed gates only CRV minting, so the path is not closed."
  claims: "419897abf6055e1c48b93fbb44bae17b96b810726deb01fb16cf43b60b9d0372"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender with an ECDSA permit signature or by a direct call. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation. At this block no gauge tokens exist and the gauge holds none of its LP token.

## Evidence

- [permit](https://etherscan.io/address/0xc55ed3323dfff4b2e1d2c8607e015fa7a5a3c7e7#code) requires the ECDSA signer to equal the owner, with no ERC-1271 path; approve needs no signature.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token (CDCETH) and reward_count is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the docstring (line 547) says permit supports ERC-1271 wallets, but the interface declared at lines 27-28 is never called; the only signature check is the ecrecover on line 573.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards enough gas, and the scan records no constant; no replay is listed for this family in the dossier.
- Ruled out: an unused implementation: the gauge's own storage is initialized and answers at the block (symbol CDCETH-gauge, lp_token set, totalSupply 0).
- Ruled out: a rated finding: the signature is checked and the allowance granted in the same call, so no other party is left holding a signature the contract checks later; nothing fails under EIP-8151 until a holder's own account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
