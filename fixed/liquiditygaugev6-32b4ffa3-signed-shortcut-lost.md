---
id: liquiditygaugev6-32b4ffa3-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code lose this gauge's permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-def
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the gauge defines permit
  for:
  - what
- id: recover
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the signature are a nonzero owner and an unexpired deadline
  for:
  - what
- id: approve-body
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-pull
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw-send
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the depositor
  for:
  - whose
- id: author
  source: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: no-1271
  bytecode: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge has 0 shares outstanding
  for:
  - what
- id: lp-held
  call: '0x39355d9ddd84c6801c311ac743a0eb55288bfde1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: killed
  call: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - notes
- id: mgr-tx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  to: '0x467947ee34af926cf1dcac093870f613c96b1e0c'
  ok: true
  says: the last transaction that reached the gauge in 90 days is a batch call
  for:
  - notes
- id: mgr-log
  logs: '0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: that batch emitted one SetGaugeManager event from the gauge
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32b4ffa3, the row's refuter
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
  claims: "ce8c50d8db81540fa0dc8681000839906ccc1618b504d980a6ac251cde921dfc"
related: []
---

## What happens

This Curve gauge lets a depositor approve a spender of its gauge shares with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit has no pause, but nothing is deposited at this block.

## Evidence

- [permit](https://etherscan.io/address/0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x32b4ffa358ee53b2efc82115b2f0b8ddc5fe5a05#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-580) asserts a nonzero owner and an unexpired deadline (558-559), builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (573) before setting the allowance. approve (514-531) sets allowance[msg.sender][spender] directly. deposit pulls LP tokens from the caller (430) and withdraw returns them to the caller (459), so what the gauge holds is its depositors' LP tokens. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's permit signatures fail; a delegated account still recovers. is_killed only zeroes the CRV rate in _checkpoint (241-243); it does not gate permit, deposit or withdraw, and it is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the docstring at line 547 says permit supports ERC-1271 wallets, but the body (558-573) has only ecrecover and neither isValidSignature selector is in the runtime code, whose hash matches the dossier's.
- Ruled out: Another signed function: permit is the only ecrecover in the source.
- Ruled out: A dormant or closed path: permit has no pause or kill guard; is_killed is false and gates only CRV emission. totalSupply is 0 and the gauge holds 0 of its LP token at the block, so no depositor is affected today.
- Ruled out: Use: the one transaction in the last 90 days (0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11) is a batch that changed this gauge's manager; it is not a permit.
- Ruled out: A rated issue: there is no fixed gas amount and no signature another party holds and rechecks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
