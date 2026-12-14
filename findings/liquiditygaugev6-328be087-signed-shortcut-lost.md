---
id: liquiditygaugev6-328be087-signed-shortcut-lost
format: 2
title: Gauge token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x328be0876ec3218795e53f022cc0af2c7a5c6d58#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - what
- id: approve
  source: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  file: LiquidityGaugeV6.vy
  lines:
  - 425
  - 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the LP token from the depositor and credits it to the depositor's balance
  for:
  - whose
- id: withdraw
  source: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP token to the depositor
  for:
  - whose
- id: supply
  call: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token supply is 0
  for:
  - what
- id: not-killed
  call: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: lp-held
  call: '0x6319711c03c916ea336956416643742aea90e6bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  is: '0'
  says: the gauge holds 0 ETH
  for:
  - notes
- id: killed-gate
  source: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: 'if gauge_is_killed:'
  says: is_killed only zeroes the CRV emission rate in the checkpoint
  for:
  - notes
- id: last-call
  logs: '0x328be0876ec3218795e53f022cc0af2c7a5c6d58'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: one SetGaugeManager event in block 26,302,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-328be087, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2d4bda7d2d9e71b7f5fde6f064a4e22fd827db89d41f9f686bcb4b96dc2d5f5f"
related: []
---

## What happens

This gauge's permit approves a spender only when an ECDSA signature recovers the holder; it never asks a holder with real code. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit is open, but no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0x328be0876ec3218795e53f022cc0af2c7a5c6d58#code) requires ecrecover to return the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails. approve (line 527) sets allowance[msg.sender][_spender] for the caller directly, so the owner keeps the same act by a direct call. deposit credits balanceOf[_addr] (line 425) and pulls the LP token from the caller (line 430); withdraw returns it (line 459). is_killed only zeroes the CRV emission rate in _checkpoint (lines 237-247); it does not gate permit or deposits, and it is false at the block. totalSupply is 0 at the block and the gauge holds none of its LP token. The last call to the address in the 90 days before the block (block 26,302,213) set the gauge manager through a Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring says ERC-1271 is supported and an ERC1271 interface is declared (line 28), but permit never calls it and the isValidSignature selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a rated issue: no fixed gas amount (the scanner records no gas constant), no replays listed, and a permit signature is not acted on by another party before the check.
- Ruled out: a proxy or upgrade: the tool reads upgradeable no and no proxy; the code hash at the block matches the dossier's.
- Ruled out: funds at stake today: totalSupply is 0, and the gauge's LP token balance and ETH balance are 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
