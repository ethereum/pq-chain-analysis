---
id: liquiditygaugev6-39941308-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA-recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  fn: name()(string)
  is: Curve.fi sVUSD_USD Gauge Deposit
  says: the contract names itself a Curve gauge for the sVUSD_USD pool
  for:
  - what
- id: killed
  call: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: supply
  call: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge's token supply is 0
  for:
  - what
- id: lp-held
  call: '0xcaef0a4bf28b8533649bc67a0731249433abfc23'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  is: 0
  says: the gauge holds 0 ETH
  for:
  - notes
- id: kill-scope
  source: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: 'if gauge_is_killed:'
  says: the kill flag only sets the CRV rate to zero in the checkpoint
  for:
  - notes
- id: deposit-credit
  source: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit is credited to the depositor's own balance
  for:
  - whose
- id: deposit-pull
  source: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the user's LP tokens into the gauge
  for:
  - whose
- id: last-tx
  logs: '0x39941308cbb3e258b2d4ff24dca6e70c566c7180'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301214
  to: 26303213
  count: 1
  says: one SetGaugeManager log in blocks 26,301,214 to 26,303,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39941308, the row's refuter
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
  claims: "eeb4fa9df1f659371cab1a86d01840ab8557270a586f07e0e882932c16cbf753"
related: []
---

## What happens

This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: the gauge is not killed, but its supply is 0, so no holder has tokens yet.

## Evidence

- [permit](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) requires the ECDSA-recovered address to equal the owner and never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then writes allowance[_owner][_spender]. Vyper 0.3.10 forwards all gas to the precompile, so no fixed gas amount is involved. The ERC1271 interface is declared and the NatSpec says smart wallets are supported, but permit never calls it and the runtime code holds no isValidSignature selector. approve (line 527) writes the same allowance for msg.sender with no signature, so a holder whose account takes real code keeps the act by a direct call. is_killed is false at the block; it only zeroes the CRV rate in _checkpoint (lines 237-243) and gates neither permit nor deposit. totalSupply is 0 and the gauge holds none of its LP token and no ETH, so no allowance can move anything today. The one log in the 2,000 blocks around its transaction of 2026-10-30 is SetGaugeManager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (line 573) and the runtime code lacks selector 0x1626ba7e.
- Ruled out: a fixed gas amount: Vyper ecrecover forwards all remaining gas; the scan records no constant gas for the recovery.
- Ruled out: the kill switch closing the path: set_killed only zeroes the CRV inflation rate (lines 237-243); permit and deposit stay open.
- Ruled out: a proxy or unused implementation: the address runs its own code (hash 0x4739af99...) with its own state, is not upgradeable, and has no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
