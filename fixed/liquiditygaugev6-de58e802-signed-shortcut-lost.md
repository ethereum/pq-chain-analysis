---
id: liquiditygaugev6-de58e802-signed-shortcut-lost
format: 2
title: Curve frxmuBOND gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xde58e8020c0c6009721f52cf2c874cbf5fe0391c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from their own account once that account takes real code; permit stops then.
evidence_level: source
checks:
- id: permit
  source: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  file: LiquidityGaugeV6.vy
  lines:
  - 559
  - 579
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: 'the permit body, deadline to allowance write: the ECDSA recovery against the owner is its only signature
    check'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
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
  source: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: name
  call: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: name()(string)
  is: Curve.fi frxmuBOND Gauge Deposit
  says: 'the gauge''s name is set at the block: the constructor ran'
  for:
  - notes
- id: lptoken
  call: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: lp_token()(address)
  is: '0x3cc1ca18fe784d30fe5b476002f93dc823e59e23'
  says: the gauge's LP token is set at the block
  for:
  - notes
- id: supply
  call: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x3cc1ca18fe784d30fe5b476002f93dc823e59e23'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: sig-valid
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf6f44eb887f8e3c424eb389ed37fa5baa9a0f00e936757dc1f35f457a8ee1048000000000000000000000000000000000000000000000000000000000000001c5ea3a44f33cd481fdb0f9ad5f12581102d367c01c7b284b4149b1b142f85b7ef31dacf6cabe92e084ac762fd885335ba8041dc93bb24499799831c14e2dcfd89'
  is: '0x0000000000000000000000007664f9814635fe8fbc8097649909589ed057f4b3'
  says: 'the signature used in the permit attempt is valid: the precompile recovers an address from it'
  for:
  - notes
- id: owner-contract
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  says: the owner named in the permit attempt is a contract at the block
  for:
  - notes
- id: permit-attempt
  call: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 9999999999
  - 28
  - '0x5ea3a44f33cd481fdb0f9ad5f12581102d367c01c7b284b4149b1b142f85b7ef'
  - '0x31dacf6cabe92e084ac762fd885335ba8041dc93bb24499799831c14e2dcfd89'
  reverts: true
  says: a permit naming a contract owner, with a valid signature over the exact message, reverts with no reason
  for:
  - notes
- id: approve-call
  call: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  is: true
  says: 'approve answers true in the same read-only call: the direct path needs no signature'
  for:
  - action
  - what
- id: erc1271
  bytecode: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: erc1271-legacy
  selector: '0xde58e8020c0c6009721f52cf2c874cbf5fe0391c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de58e802, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 frxmuBOND gauge: EIP-2612 permit asserts
    ecrecover(digest, _v, _r, _s) == _owner (LiquidityGaugeV6.vy:573), so a holder whose account takes real code
    loses permit while direct approve (line 527) keeps working; the docstring claims ERC-1271 support but no selector
    is in the runtime code; the refuter ran a fresh live permit (true) at block 26438999, so the notice is not vacuous;
    migration notice, INFORMATIONAL PQ-19, nothing locked, gauge empty at the block. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit (source lines 559-579) asserts ecrecover(digest, _v, _r, _s) == _owner (line 573) as its only signature check, and approve (line 527) sets the caller's allowance with no signature; a permit naming a contract owner with a signature the precompile recovers reverts with no reason while approve answers true; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes, so the docstring's ERC-1271 claim is a stale comment; the gauge is empty and live at block 26,438,999 (totalSupply 0, LP balance 0, name Curve.fi frxmuBOND Gauge Deposit, lp_token 0x3cc1ca18); Curve.Fi is named in the verified source and gauge tokens credit depositing users (line 425). PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "5b1a60c03ddcbdddc3142bf6767ea2c17a268c2cbc24d7ee9be7a79b37b6c2af"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by permit signature or a direct approve call. A holder whose account takes real code loses permit; approve still works; an EIP-7702 delegation keeps working. At this block nobody holds its tokens: supply is 0 and the gauge holds none of its LP token.

## Evidence

- [permit](https://etherscan.io/address/0xde58e8020c0c6009721f52cf2c874cbf5fe0391c#code) recovers only by ECDSA against the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest from the gauge's domain separator and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and advances the owner's nonce. Its only guards are a non-zero owner, the deadline, and this recovery; no pause, flag or role stands on the path. Under EIP-8151 ecrecover returns nothing when the recovered account holds real code (an EIP-7702 delegation still recovers), so the assert fails and permit stops for a holder whose account takes real code. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. Read-only calls at block 26,438,999: a permit naming the Multicall3 contract as owner, carrying a signature the precompile recovers, reverts with no reason - the code asks nothing but the ECDSA recovery; approve answers true. At the block totalSupply is 0, the gauge holds 0 of its LP token (frxmuBOND at 0x3cc1ca18fe784d30fe5b476002f93dc823e59e23) and reward_count is 0. The docstring (line 547) claims ERC-1271 support; the ERC1271 interface is declared and never called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the docstring (line 547) claims it, but the code compares only the recovery with _owner (line 573) and never calls the owner's contract; a permit naming a contract owner, with a signature the precompile recovers, reverts with no reason (permit-attempt, sig-valid, owner-contract).
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin at line 573, which takes no gas argument, so no constant below 6,100 is given; the dossier lists no replay of this gauge, so nothing executed is cited.
- Ruled out: an unused implementation: the constructor ran, leaving the gauge's name and LP token set at the block (name, lptoken).
- Ruled out: a gated path: the permit body (lines 559-579) holds no pause, flag or role between the deadline check and the allowance write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
