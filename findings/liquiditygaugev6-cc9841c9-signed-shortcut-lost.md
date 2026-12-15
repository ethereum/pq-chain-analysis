---
id: liquiditygaugev6-cc9841c9-signed-shortcut-lost
format: 2
title: Curve gauge users lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves the account to real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly once the account takes real code; sign permit only before that, or keep an EIP-7702
  delegation.
evidence_level: source
checks:
- id: team
  source: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source credits the contract to Curve.Fi
  for:
  - project
- id: permit-ecrecover
  source: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with ECDSA and requires the recovered address to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-direct
  source: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve grants the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: approve(address,uint256)
  says: the deployed code has the approve function
  for:
  - what
- id: no-erc1271-final
  bytecode: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: no-erc1271-legacy
  bytecode: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  has: 60015afa
  says: the recovery precompile call site pushes the precompile address then the remaining gas, not a fixed amount
  for:
  - notes
- id: not-killed
  call: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: no-shares
  call: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: no-lp
  call: '0x0f5c2743ba071df77c2fcd1f96d7e44c3572efed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  is: 0
  says: the gauge holds none of the pool token at the block
  for:
  - evidence-3
  - what
- id: no-rewards
  call: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token is configured on the gauge at the block
  for:
  - notes
- id: lp-token
  call: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: lp_token()(address)
  is: '0x0f5c2743ba071df77c2fcd1f96d7e44c3572efed'
  says: the gauge's pool token is the ezETH-ETH pair token
  for:
  - notes
- id: gauge-name
  call: '0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c'
  fn: name()(string)
  is: Curve.fi ezETH-ETH Gauge Deposit
  says: the address is a gauge for the ezETH-ETH pool
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc9841c9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — ezETH-ETH gauge empty and not killed, permit''s ECDSA-equals-owner
    check has no ERC-1271 fallback, approve direct, all-gas recovery.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-ran clean at the block: the source-level permit check with no ERC-1271 fallback, the gas-forwarded recovery that rules out fixed gas, approve direct, the empty-not-killed state, and the project claim carrying its team check."
  claims: "909bab43fd9952142939a5d495303f67df673b14401a70b34b524bcf9a9159ab"
related: []
---

## What happens

The gauge lets an account approve a spender with an EIP-2612 permit signature or by calling approve directly. A user whose account takes real code loses permit; an EIP-7702 delegation keeps working and approve still works. At the block the gauge is not killed and holds no shares or LP token.

## Evidence

- [permit](https://etherscan.io/address/0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c#code) recovers the signature with ECDSA and requires the recovered address to equal the named owner (line 573).
- [approve](https://etherscan.io/address/0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c#code) grants the same allowance from the caller's account, with no signature (lines 514-527).
- [The gauge](https://etherscan.io/address/0xcc9841c942ec72e6ac74da8fb2fb45cf3b1a099c) held no shares and no LP token at the block (supply 0).

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest from the cached domain separator and the owner's nonce, requires block.timestamp to be within the deadline, then asserts that ecrecover(digest, _v, _r, _s) equals _owner (line 573), the account named in the call. On success it grants allowance[_owner][_spender] (line 575) and bumps the owner's nonce (line 576). approve (lines 514-530) writes allowance[msg.sender][_spender] (line 527) from the caller's account, with no signature. Under EIP-8151 the recovery returns nothing when the recovered account holds real code, so the assert reverts and the signed approval is gone for that user; a 7702 delegation still recovers. The runtime code calls the recovery precompile with all remaining gas, so no fixed gas amount fails for everyone. The comment above permit claims ERC-1271 support, but the code never asks the owner's account: the interface is declared at line 28 and never called. This address is a deployed gauge instance (name Curve.fi ezETH-ETH Gauge Deposit on chain) for the ezETH-ETH pool. At the block it is not killed, holds no LP token, has no reward token configured and no shares outstanding, so no holder has a signed path to lose today; users who deposit later keep the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only signature check in the verified source is permit's ECDSA recovery (one ecrecover in the file), the ERC-1271 interface at line 28 is declared and never called, and the final and legacy ERC-1271 selectors are absent from the runtime code.
- Ruled out: the address being unused implementation code: it is a deployed gauge whose name and pool token on chain name a live ezETH-ETH gauge, and it was called once in the 90 days to the block.
- Ruled out: the signed path being closed: the gauge is not killed at the block and nothing in the code can switch permit off; its emptiness is a state, not a closure.
- Ruled out: a fixed gas amount on the recovery: the runtime code calls the recovery precompile with all remaining gas and the study's scan of this code recorded no gas constant, so nothing fails on activation day.
- Ruled out: a later re-check of a signature others relied on: permit is checked in the call that uses it, so this stays a notice, not a rated finding.
- Ruled out: a replay to cite: the study's two-week trace window holds no call to this address and the family has no replay, so the card rests on the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
