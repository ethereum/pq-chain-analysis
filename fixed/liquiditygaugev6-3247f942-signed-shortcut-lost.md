---
id: liquiditygaugev6-3247f942-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still works then.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x3247f94273aa3c83ac6b9f04d263e577e9109cf4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of permit once a holder's account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  has: 60015afa
  says: the call to precompile 1 forwards all remaining gas
  for:
  - notes
- id: supply
  call: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xb78af33f29cee29403657bdb56cbccbc1c67769b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - notes
- id: killed
  call: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - notes
- id: name
  call: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  fn: name()(string)
  is: Curve.fi BTC.b/WBTC Gauge Deposit
  says: the gauge's name names the BTC.b/WBTC pool
  for:
  - what
- id: author
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: controller
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 105
  has: 'GAUGE_CONTROLLER: constant(address) = 0x2F50D538606Fa9EDD2B11E2446BEb18C9D5846bB'
  says: the gauge reports to Curve's gauge controller
  for:
  - project
- id: deposit
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits the LP tokens to the depositing user's balance
  for:
  - whose
- id: withdraw
  source: '0x3247f94273aa3c83ac6b9f04d263e577e9109cf4'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the caller its own LP tokens
  for:
  - whose
- id: lasttx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  ok: true
  says: the last transaction calling the gauge in the 90 days to the block succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3247f942, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve BTC.b/WBTC gauge permit is ECDSA-only (ERC-1271 declared but
    never called), direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b69e5c0ad8050062c0e8a4b2a2270797ee0f6856e8cc34a44b3ef3c19db00b21"
related: []
---

## What happens

This Curve gauge for the BTC.b/WBTC pool lets a holder approve a spender directly or by an ECDSA-signed permit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit has no off switch, but no gauge tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3247f94273aa3c83ac6b9f04d263e577e9109cf4#code) requires the ECDSA signer to equal the owner and never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x3247f94273aa3c83ac6b9f04d263e577e9109cf4#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. The ERC1271 interface is declared (line 27) and a docstring claims support, but no code calls it: the selector 0x1626ba7e is absent from the runtime code. approve (line 527) sets allowance[msg.sender][spender] with no signature, so a holder whose account has real code still grants allowances by calling it, and transferFrom spends them. The gauge's ERC-20 balance is the user's LP deposit: deposit credits balanceOf[_addr] (line 425) and withdraw pays the caller its LP tokens (line 459). The recovery is a STATICCALL to precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL), so the higher EIP-8151 price fixes no gas amount here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but the isValidSignature selector 0x1626ba7e is absent from the runtime code, and permit has only the ecrecover comparison (line 573).
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 forwards all remaining gas.
- Ruled out: a signature checked later by another party: permit only sets an allowance the holder can also set by approve, so nothing a third party holds is voided.
- Ruled out: a closed path: permit has no pause or kill guard (set_killed only stops CRV emissions), is_killed is false, and the gauge is not a proxy; at the block totalSupply is 0 and it holds no LP tokens or ETH, so the path is open but unused.
- Ruled out: last use: the only call in the 90 days to the block was a set_gauge_manager by the manager's Safe (tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11), not a permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
