---
id: liquiditygaugev6-459525a4-signed-shortcut-lost
format: 2
title: Curve OUSD/USDC gauge permit stops working for holders that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x459525a49def2ca421ab83e4f283cc1cec09248c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge holders to call approve directly once their accounts take real code; permit signatures stop working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires that the ECDSA signer equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance from the holder's own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  fn: isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositing user
  for:
  - whose
- id: withdraw
  source: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the user who holds the deposit
  for:
  - whose
- id: name
  call: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  fn: name()(string)
  is: Curve.fi OUSD/USDC Gauge Deposit
  says: the gauge's token name
  for:
  - what
- id: lp
  call: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  fn: lp_token()(address)
  is: '0x5b05497fE6C1bD226845c89e42b2bd9f50510996'
  says: the LP token the gauge takes
  for:
  - what
- id: killed
  call: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: supply
  call: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total supply is 0
  for:
  - what
- id: mgrlog
  logs: '0x459525a49def2ca421ab83e4f283cc1cec09248c'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301214
  to: 26303213
  count: 1
  says: one SetGaugeManager event in that window
  for:
  - notes
- id: mgrtx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  ok: true
  says: the transaction that emitted it succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-459525a4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve OUSD/USDC LiquidityGaugeV6 permit is ECDSA-only (ERC-1271 declared,
    never called), direct approve open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9757455e7f59c827f9865f396df6ed247b377cb1a55d8bee0c412affca3d9f21"
related: []
---

## What happens

This Curve gauge takes OUSD/USDC LP deposits and lets holders approve spenders by a signed permit, checked with ECDSA only. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: it is not paused, but no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0x459525a49def2ca421ab83e4f283cc1cec09248c#code) requires that the ECDSA signer equals the owner and asks no contract wallet.
- [approve](https://etherscan.io/address/0x459525a49def2ca421ab83e4f283cc1cec09248c#code) sets the same allowance from the holder's own call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest with the owner's nonce and requires ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender]. approve (line 527) sets allowance[msg.sender][_spender] from a direct call. permit has no is_killed check; is_killed (false at the block) only changes reward checkpoints. totalSupply is 0 at the block, so no holder has gauge tokens to approve yet. The only transaction in the 90 days to the block, 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11, set the gauge manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring of permit mentions ERC-1271 and an interface is declared, but permit never calls it (lines 534-579) and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature held by another party is rechecked later; permit is a shortcut beside approve.
- Ruled out: upgradeability: the gauge is not a proxy; the factory admin 0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187 can only kill it (set_killed), which does not gate permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
