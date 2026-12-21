---
id: liquiditygaugev6-2605d72e-signed-shortcut-lost
format: 2
title: Curve cvtBTC gauge holders with real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x2605d72e460feff15bf4fd728a5ea31928895c2a#code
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
  source: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the signature are a non-zero owner and the deadline
  for:
  - what
- id: approve
  source: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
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
  selector: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw
  source: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the LP tokens back to the depositor that calls it
  for:
  - whose
- id: supply
  call: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - what
- id: lp-held
  call: '0x99cff9dc26a44dc2496b4448ebe415b5e894bd30'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: name
  call: '0x2605d72e460feff15bf4fd728a5ea31928895c2a'
  fn: name()(string)
  is: Curve.fi cvtBTC Gauge Deposit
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
- who: r-2605d72e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve cvtBTC gauge permit is ECDSA-only (ERC-1271 declared but never
    called), direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ed474556d53ebeb65e18ad6e11a254121c746cb6a4e1bc05cf89ab9c456c0533"
related: []
---

## What happens

This Curve gauge lets a holder of its deposit token set an allowance by an ECDSA-signed permit or by calling approve. Permit is live, with no guard but a deadline; nobody holds a deposit at the block. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2605d72e460feff15bf4fd728a5ea31928895c2a#code) requires ecrecover to return the owner and asks no contract through ERC-1271.
- [approve](https://etherscan.io/address/0x2605d72e460feff15bf4fd728a5ea31928895c2a#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 533-579) checks the owner is not zero and the deadline (lines 558-559), builds the EIP-2612 digest with the owner's nonce and requires ecrecover(digest) == _owner (line 573), then writes allowance[_owner][_spender]. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts. approve (line 527) writes allowance[msg.sender][_spender] from a direct call, so the same allowance stays available. deposit credits the depositor's gauge balance and pulls its LP tokens (lines 425, 430); withdraw pays the caller its LP tokens (line 459): what the gauge holds is its depositors'. At block 26,438,999 totalSupply is 0 and the gauge holds no cvtBTC LP tokens; reward_count is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source declares an ERC1271 interface and its NatSpec mentions ERC-1271, but permit never calls it, and the runtime code has no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is Vyper's built-in ecrecover, which forwards enough gas; no replay is listed for this code.
- Ruled out: a proxy or unused implementation: the tool reads no proxy, the code hash matches the dossier's, and the address is initialized with its own name, LP token and manager (a transaction at block 26,305,267 logged the manager's address).
- Ruled out: a rechecked signature: a permit is used at once to write an allowance; nothing checks it again later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
