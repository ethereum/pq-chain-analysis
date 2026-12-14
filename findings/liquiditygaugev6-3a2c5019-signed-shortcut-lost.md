---
id: liquiditygaugev6-3a2c5019-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for an account with real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops for accounts that take real code; they can call approve directly instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA recovery equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit takes LP tokens from the depositor into the gauge
  for:
  - whose
- id: withdraw
  source: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the holder who calls it
  for:
  - whose
- id: killed
  call: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: supply
  call: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is 0
  for:
  - what
- id: lpheld
  call: '0xd3f423038c55333d99b5c053113d73adb694eb16'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  is: 0
  says: the gauge holds 0 of its yETH/stETH LP token
  for:
  - notes
- id: lastcall
  logs: '0x3a2c50192eea59ed5adcf2750b68af55531ee01a'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: the gauge emitted one SetGaugeManager event in block 26,302,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a2c5019, the row's refuter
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
  claims: "381abc321bebc2c277c05b03e795151048c1a83a16a1b16feba4426e11fdc44a"
related: []
---

## What happens

This Curve gauge token sets an allowance through permit only when ECDSA recovers the owner; it never asks an account with real code. Such holders lose permit and keep approve; an EIP-7702 delegation keeps working. Permit is live and not paused, but nobody holds the gauge token at this block.

## Evidence

- [permit](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) requires ecrecover(digest, v, r, s) == owner and has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) lets the holder set the same allowance with a direct call.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-2612 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. There is no code-size branch and no ERC-1271 call: the ERC1271 interface is declared and the docstring claims support, but isValidSignature's selector is absent from the runtime code. approve (line 527) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account takes real code can no longer permit; approve and transferFrom stay open. is_killed only zeroes CRV emissions in _checkpoint and does not gate permit, deposit or withdraw. The gauge holds LP deposited by users (deposit line 430, withdraw line 459).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code, so the declared interface is never called.
- Ruled out: a dormant path: is_killed is false, and it gates only CRV emissions, not permit; totalSupply is 0 and the gauge holds no yETH/stETH LP at the block.
- Ruled out: a rated issue: the recovery forwards all gas (Vyper ecrecover), and no signature is stored or rechecked later.
- Ruled out: recent use of permit: the only call in the last 90 days is a Safe transaction that set this and many other gauges' manager (SetGaugeManager in tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
