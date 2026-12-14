---
id: liquiditygaugev6-2d71cd21-signed-shortcut-lost
format: 2
title: Gauge token holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve by direct call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2d71cd21e9bfb682af3a15454a3b1dac3782877b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitset
  source: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: nocode
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  selector: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: approve
  source: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for a direct caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit takes LP tokens from the depositor into the gauge
  for:
  - whose
- id: withdraw
  source: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the depositor
  for:
  - whose
- id: supply
  call: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token supply is 0
  for:
  - evidence-2
  - what
- id: lpbal
  call: '0xc56434211fc6d9e1d760fa386098ac0041442507'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: lasttx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  to: '0x467947ee34af926cf1dcac093870f613c96b1e0c'
  ok: true
  says: a transaction to a Safe at block 26,302,213 succeeded
  for:
  - evidence-2
  - what
- id: managerlog
  logs: '0x2d71cd21e9bfb682af3a15454a3b1dac3782877b'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: the gauge logged one SetGaugeManager event in block 26,302,213
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d71cd21, the row's refuter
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
  claims: "8f3fd48b6dea86db4e07f678296c3cbee2227cb316d908a42f4c323693d735d3"
related: []
---

## What happens

This gauge's permit sets an allowance when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. The path is live but unused: there are no deposits, and the last transaction set the manager.

## Evidence

- [permit](https://etherscan.io/address/0x2d71cd21e9bfb682af3a15454a3b1dac3782877b#code) requires the recovered address to equal the owner; approve sets the same allowance for the caller.
- [Its last transaction](https://etherscan.io/tx/0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11) set the gauge manager; the gauge has no deposits.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest, asserts that ecrecover equals _owner (line 573) and sets allowance[_owner][_spender] (line 575). There is no ERC-1271 call although the docstring mentions it. approve (lines 514-530) sets allowance[msg.sender][_spender] for a direct caller. permit has no kill or pause guard. deposit credits LP tokens to the named depositor and withdraw returns them to the caller, so deposits are users' money. At the block totalSupply is 0 and the gauge holds no LP tokens; the last transaction (a Safe execTransaction) called set_gauge_manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the runtime code, and permit calls only ecrecover (line 573).
- Ruled out: a rated issue: no replay or fixed gas amount is listed for this code; ecrecover is a plain Vyper builtin call that forwards enough gas.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
