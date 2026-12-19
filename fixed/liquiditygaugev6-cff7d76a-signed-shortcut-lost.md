---
id: liquiditygaugev6-cff7d76a-signed-shortcut-lost
format: 2
title: 'Curve LiftTether gauge: permit stops for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a depositor moves to real code; that depositor still approves by a direct call;
  nothing locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcff7d76a1ab1489fb21f116ad65d48d92108fae2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge depositors to use approve instead of permit once their account takes real code; a 7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the token holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - whose
- id: approve
  source: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-pull
  source: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: author
  source: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
- id: gauge-name
  call: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  fn: name()(string)
  is: Curve.fi LiftTether Gauge Deposit
  says: the gauge is the LiftTether pool's gauge
  for:
  - notes
- id: not-killed
  call: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - evidence-3
  - what
- id: rewards
  call: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token is configured on the gauge
  for:
  - notes
- id: lp-token
  call: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  fn: lp_token()(address)
  is: '0xe7c2ab3f0e43f843612d570004984c60ce969a49'
  says: the gauge's LP token is the LiftTether pool
  for:
  - notes
- id: lp-held
  call: '0xe7c2ab3f0e43f843612d570004984c60ce969a49'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  is: 0
  says: the gauge holds no LP tokens
  for:
  - evidence-3
  - what
- id: full-gas
  bytecode: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - notes
- id: no-1271
  bytecode: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  has: 1626ba7e
  absent: true
  says: the code never calls isValidSignature
  for:
  - evidence-1
- id: manager-set
  logs: '0xcff7d76a1ab1489fb21f116ad65d48d92108fae2'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302230
  to: 26302230
  count: 1
  has: '0x00000000000000000000000040907540d8a6c65c637785e8f8b742ae6b0b9968'
  says: the gauge's one call in the 90-day window set its gauge manager
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cff7d76a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — gauge live but empty, its only 90-day call set the gauge manager;
    old LOW re-rated to INFORMATIONAL under the migration-notice rules; no ERC-1271 in the code.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-run green at block 26438999 and every claim maps to them: permit's only recovery is the raw ecrecover-equals-owner assert (line 573), no ERC-1271 selector in the code, approve and increase/decreaseAllowance set the allowance without a signature, the recovery staticcall forwards all remaining gas so no fixed-gas break applies, and the gauge is live but empty (is_killed false, supply 0, 0 LP, 0 rewards). The one 90-day call (SetGaugeManager at 26,302,230) is cited accurately. PQ-19 INFORMATIONAL migration notice holds."
  claims: "a86473a34ad7fe7d358fa7b2f1ad61b0233942704fce8a4013fbe9904398c227"
related: []
---

## What happens

A depositor approves a spender of its gauge tokens by signing a permit that anyone submits, or by calling approve directly. A depositor whose account takes real code loses permit and keeps approve. The gauge is live but empty: no gauge tokens exist and it holds no LP tokens.

## Evidence

- [permit](https://etherscan.io/address/0xcff7d76a1ab1489fb21f116ad65d48d92108fae2#code) requires that the ECDSA signature recovers to the token holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xcff7d76a1ab1489fb21f116ad65d48d92108fae2#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xcff7d76a1ab1489fb21f116ad65d48d92108fae2#code) is not killed and is empty: no gauge tokens exist and it holds no LP tokens.

## Reviewer notes

### Mechanism

permit (lines 534-581) builds the EIP-2612 digest with the holder's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails and that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance and decreaseAllowance set the same allowance for msg.sender with no signature, so a holder whose account has real code calls them from that code. transferFrom (line 492) spends that allowance against the holder's balance. The precompile call in the runtime code forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so the higher recovery price does not break permit for anyone else. State at block 26,438,999: is_killed false, totalSupply 0 (no gauge tokens exist), the gauge holds no LP tokens, reward_count 0; the 90-day read counts one call, and its SetGaugeManager log at block 26,302,230 shows it set the gauge's manager; lp_token is the LiftTether pool 0xe7C2AB3f0e43f843612D570004984c60CE969a49; version v6.1.0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: the source declares an ERC1271 interface (lines 27-28) and the permit docstring claims support (line 547), but permit never calls isValidSignature; the only signature check is line 573.
- Ruled out: A fixed gas budget for the precompile: the runtime code passes GAS (PUSH1 0x01, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A signature relied on by others and checked again later: permit is checked once and consumed by the nonce; nothing re-verifies it.
- Ruled out: An unused implementation: the scan found no proxy pointing here and no delegatecall, and the address is live though empty (not killed; its manager was set in the last 90 days), so the row's own address is the one in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
