---
id: liquiditygaugev6-2fc58342-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2fc58342618ffc07de7a020b70eb35a597f6cdf1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; this gauge cannot be upgraded
  to ask ERC-1271.
evidence_level: source
checks:
- id: permit
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the gauge has a permit function
  for:
  - what
- id: ecdsa
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: after the signature check, permit sets the owner's allowance
  for:
  - evidence-1
- id: approve
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - action
  - what
- id: noproxy
  storage: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: lp
  call: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  fn: lp_token()(address)
  is: '0x0733b457712bf0b7279bf5782303f65582140645'
  says: the gauge's LP token is the USD0/FXUSD pool token
  for:
  - what
- id: lpname
  call: '0x0733b457712bf0b7279bf5782303f65582140645'
  fn: name()(string)
  is: USD0/FXUSD
  says: the LP token is named USD0/FXUSD
  for:
  - what
- id: supply
  call: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total deposits are 0
  for:
  - what
- id: lpbal
  call: '0x0733b457712bf0b7279bf5782303f65582140645'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  is: '0'
  says: the gauge holds 0 LP tokens
  for:
  - what
- id: killed
  call: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: deposit
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls LP tokens from the depositor into the gauge
  for:
  - whose
- id: credit
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits the deposit to the user's balance
  for:
  - whose
- id: withdraw
  source: '0x2fc58342618ffc07de7a020b70eb35a597f6cdf1'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the holder
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fc58342, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7c7e0e298c6f38999b646160876e55921579d40ebc03b9e90e502f4d679bd0e7"
related: []
---

## What happens

This Curve gauge for USD0/FXUSD lets a holder approve a spender by an ECDSA permit signature or by calling approve. Permit never asks the holder's account, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. The path is open, but no deposits are held.

## Evidence

- [permit](https://etherscan.io/address/0x2fc58342618ffc07de7a020b70eb35a597f6cdf1#code) sets the allowance only if the ECDSA signer equals the owner; approve sets it on a direct call.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest, requires ecrecover(digest, v, r, s) == _owner (line 573), then writes the allowance and bumps the nonce. The ERC1271 interface is declared (line 28) but never called, despite the docstring, and the runtime code has no isValidSignature selector. approve (lines 514-527) sets the allowance for msg.sender with no signature. Deposits credit balanceOf[_addr] (line 425) and pull LP tokens from the caller (line 430); withdraw returns LP to the holder (line 459), so what the gauge holds is its depositors'. The code has no proxy slot or upgrade path; set_killed only affects reward accrual, not permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but no call exists in the source and selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a closed path: is_killed is false and permit has no pause guard; at the block totalSupply is 0 and the gauge holds no LP tokens, so the path is open but unused.
- Ruled out: unused implementation: the address is a factory-made gauge with its own state (lp_token set, a manager set by a Safe transaction at block 26302213).
- Ruled out: a break with nobody migrating: the recovery forwards all gas, no fixed gas amount; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
