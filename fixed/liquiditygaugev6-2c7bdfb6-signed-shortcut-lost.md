---
id: liquiditygaugev6-2c7bdfb6-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; approve() still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with approve() instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if the ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits gauge tokens to the depositor
  for:
  - whose
- id: pull
  source: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: the LP tokens the gauge holds are pulled from depositors
  for:
  - whose
- id: withdraw
  source: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the caller with no signature
  for:
  - justification
- id: symbol
  call: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  fn: symbol()(string)
  is: frxafETH-gauge
  says: the gauge's symbol is frxafETH-gauge
  for:
  - what
- id: supply
  call: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - what
- id: killed
  call: '0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c7bdfb6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve frxafETH gauge permit is ECDSA-only (ERC-1271 declared but
    never called), direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b0f6966f6a6db737ba4894dd8f27c40722e34de89fb93c2e270144e475d6ba41"
related: []
---

## What happens

This frxafETH gauge lets holders approve spenders by an ECDSA permit signature or by calling approve() directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is open but dormant: the gauge is not killed and no gauge tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df#code) requires the ECDSA-recovered address to equal the owner and never asks the owner's code.
- [approve](https://etherscan.io/address/0x2c7bdfb68fc4a36661e4e7a5f5f7aa636f7b99df#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the assert fails and that owner's permit is refused. approve (line 527) sets allowance[msg.sender][spender] directly, so the same act stays open to the holder's own account. deposit credits gauge tokens to the depositor (line 425) and pulls the LP token into the gauge (line 430); withdraw returns LP tokens to the caller with no signature (line 459). At block 26,438,999 totalSupply is 0, is_killed is false, the gauge holds 0 of its LP token and 0 ETH, and the runtime code hash matches the dossier's (0x8a17b926...).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the docstring says permit supports ERC-1271 wallets, but the code calls only ecrecover (line 573) and the runtime code does not contain the isValidSignature selector 0x1626ba7e; the interface is declared and unused.
- Ruled out: unused implementation: the address answers lp_token() with 0x656dc5d968b899476bee3445584cde5dd123305f and symbol() with frxafETH-gauge, so it is a deployed gauge with its own state, not a blueprint.
- Ruled out: breaks by itself: permit forwards all gas to the recovery (no fixed gas amount) and the dossier lists no replays.
- Ruled out: an upgrade path: the scaffold reads the address as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
