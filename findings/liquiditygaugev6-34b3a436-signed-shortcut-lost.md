---
id: liquiditygaugev6-34b3a436-signed-shortcut-lost
format: 2
title: Curve cvcrvUSD gauge holders with real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge token holders to call approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the signature are a non-zero owner and the deadline
  for:
  - what
- id: approve
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance from a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: killed
  call: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  fn: is_killed()(bool)
  is: 'true'
  says: the gauge is marked killed
  for:
  - what
- id: killed-gates
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: when killed, the checkpoint sets the CRV emission rate to 0
  for:
  - what
- id: deposit
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw
  source: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the LP tokens back to the depositor that calls it
  for:
  - whose
- id: supply
  call: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - what
- id: lp-held
  call: '0x7f6f1e23f6479477d045e2e61f0169f6eb561003'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: name
  call: '0x34b3a436eefab94cf95dfe20700c43330a5208e7'
  fn: name()(string)
  is: Curve.fi cvcrvUSD Gauge Deposit
  says: the contract names itself a Curve.fi gauge
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34b3a436, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a13be4745ea8ba5467c95941199f5a38f483446ca10d1c61f374a6bf98b4497a"
related: []
---

## What happens

This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Permit is live: the gauge is killed, which only stops CRV emission; nobody holds a deposit at this date. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) requires ecrecover to return the owner and asks no contract through ERC-1271.
- [approve](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 533-579) checks the owner is not zero and the deadline (lines 558-559), builds the EIP-2612 digest with the owner's nonce and requires ecrecover(digest) == _owner (line 573), then writes allowance[_owner][_spender] (line 575). Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts. approve (line 527) writes allowance[msg.sender][_spender] from a direct call, so the same allowance stays available. deposit pulls the depositor's LP tokens (line 430); withdraw pays the caller its LP tokens (line 459): what the gauge holds is its depositors'. is_killed is true at the block; it is read only in _checkpoint, where it sets the CRV rate to 0 (lines 241-243), so it gates neither permit nor deposit nor withdraw. set_killed is callable by the factory admin (line 758). At block 26,438,999 totalSupply is 0 and the gauge holds none of its LP token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source declares an ERC1271 interface and its NatSpec mentions ERC-1271, but permit never calls it, and the runtime code has no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is Vyper's built-in ecrecover, which forwards enough gas; no replay is listed for this code.
- Ruled out: a closed path: the killed flag only zeroes CRV emission; permit's only guards are a non-zero owner and the deadline.
- Ruled out: a proxy or unused implementation: the tool reads no proxy, the code hash read at the block equals the dossier's, and the address is initialized with its own name, LP token and manager.
- Ruled out: a rechecked signature: a permit is used at once to write an allowance; nothing checks it again later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
