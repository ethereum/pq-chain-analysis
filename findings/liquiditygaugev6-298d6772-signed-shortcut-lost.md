---
id: liquiditygaugev6-298d6772-signed-shortcut-lost
format: 2
title: 'Curve swBTCwBTC gauge: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x298d677240ca29183051516bbd45730b9cc4b1f7#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge holders to call approve instead of permit once their account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the token holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: author
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
  - what
- id: deposit-credit
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  lines:
  - 425
  - 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls LP tokens from the caller and credits them to the depositor's balance
  for:
  - whose
- id: withdraw-pay
  source: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the depositor's LP tokens back to the depositor
  for:
  - whose
- id: gauge-name
  call: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  fn: name()(string)
  is: Curve.fi swBTCwBTC Gauge Deposit
  says: the gauge is the swBTCwBTC pool's gauge
  for:
  - what
- id: supply
  call: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - evidence-3
  - what
- id: lp-token
  call: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  fn: lp_token()(address)
  is: '0x73e4BeC1A111869F395cBB24F6676826BF86d905'
  says: the gauge's LP token is the swBTCwBTC pool token
  for:
  - evidence-3
- id: lp-held
  call: '0x73e4bec1a111869f395cbb24f6676826bf86d905'
  fn: balanceOf(address)(uint256)
  args:
  - '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  is: '0'
  says: the gauge holds none of its LP token
  for:
  - evidence-3
- id: full-gas
  bytecode: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x298d677240ca29183051516bbd45730b9cc4b1f7'
  has: 1626ba7e
  absent: true
  says: the code never calls isValidSignature
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-298d6772, the row's refuter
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
  claims: "2812ceea862ed6393e9f344b0d336df9b9f9abc11ade63ba8066dc64d32a4bbc"
related: []
---

## What happens

This Curve gauge for the swBTCwBTC pool lets a holder approve a spender of its gauge tokens by signed permit; the signature must recover to the holder. A holder whose account takes real code loses permit and keeps approve. The path is dormant: no gauge tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x298d677240ca29183051516bbd45730b9cc4b1f7#code) requires that the ECDSA signature recovers to the token holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0x298d677240ca29183051516bbd45730b9cc4b1f7#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0x298d677240ca29183051516bbd45730b9cc4b1f7#readContract) has a total supply of zero and holds none of its pool's LP token.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-2612 digest with the holder's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. Under EIP-8151 ecrecover returns nothing for an owner with real code, so that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance and decreaseAllowance set the same allowance for msg.sender with no signature. The precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL). deposit credits balanceOf[_addr] (line 425) and pulls the LP token from the caller (line 430); withdraw pays the LP token back to the caller (line 459), so what the gauge holds is its depositors'. State at block 26,438,999: totalSupply 0, lp_token 0x73e4BeC1A111869F395cBB24F6676826BF86d905, of which the gauge holds 0; reward_count 0; ETH 0; is_killed false (it gates neither permit nor approve); version v6.1.0; code hash matches the dossier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: the source declares an ERC1271 interface and the docstring claims support, but permit never calls isValidSignature; neither 1626ba7e nor 20c13b0b is in the bytecode.
- Ruled out: A fixed gas budget for the precompile: the call passes GAS, so nothing breaks with nobody migrating.
- Ruled out: A signature relied on later: permit is checked once and consumed by the nonce; nothing re-verifies it.
- Ruled out: Proxy or unused implementation: the address has its own state (name, lp_token, manager set) and the dossier lists no copies or proxies of this code.
- Ruled out: Other tokens held: reward_count is 0 and the LP balance is 0; tokens sent to it without a reward slot were not enumerated, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
