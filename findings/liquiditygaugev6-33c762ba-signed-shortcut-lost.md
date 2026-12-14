---
id: liquiditygaugev6-33c762ba-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops, for holders whose accounts take real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge token holders to use approve instead of permit before their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never calls an account's ERC-1271 check
  for:
  - evidence-1
  - what
- id: approve
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lp
  call: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  fn: symbol()(string)
  is: sdai-usdm-gauge
  says: the gauge token is named after the sdai-usdm pool
  for:
  - what
- id: killed
  call: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed at the block
  for:
  - what
- id: killrate
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: 'if gauge_is_killed:'
  says: the killed flag sets the CRV emission rate to zero in the checkpoint
  for:
  - what
- id: supply
  call: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: deposit
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposits are the depositors' own LP tokens
  for:
  - whose
- id: withdraw
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP tokens to the depositor
  for:
  - whose
- id: author
  source: '0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33c762ba, the row's refuter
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
  claims: "1b008c8e91f399b4ce6b642c7b86606aa92f1f11c3c0b258c744ea0af6c8f251"
related: []
---

## What happens

This Curve sdai-usdm gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The gauge is killed, which zeroes its CRV rewards but leaves permit open; nobody holds gauge tokens.

## Evidence

- [permit](https://etherscan.io/address/0x33c762ba96b6b0b5b0cf1f34505ecef76b1735e9#code) requires ecrecover to return the owner and has no ERC-1271 path; approve sets the allowance directly.

## Reviewer notes

### Mechanism

permit (lines 534-578) checks the owner is not zero and the deadline has not passed, builds the EIP-712 digest with the owner's nonce, and asserts ecrecover(digest, v, r, s) == _owner (line 573); it then sets allowance[_owner][_spender] and bumps the nonce. The ERC1271 interface is declared and the docstring claims ERC-1271 support, but no code calls it, and the selector of isValidSignature(bytes32,bytes) is absent from the runtime code. approve (line 527), increaseAllowance and decreaseAllowance set the same allowance for msg.sender without a signature. is_killed (true at the block) is read only in the CRV checkpoint (lines 237-249), where it sets the rate to zero; permit, approve, deposit and withdraw do not read it. Deposits move the caller's LP tokens in and credit balanceOf[_addr]; withdraw returns them to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none, and the isValidSignature(bytes32,bytes) selector is absent from the code at the block.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no signature another party holds is checked later; approve keeps the act open.
- Ruled out: dormancy from the killed flag: it zeroes CRV emission only; permit does not read it. totalSupply is 0 and the gauge's LP balance is 0 at the block.
- Ruled out: the one call in the last 90 days (tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11) set the gauge manager in a batch; it did not use permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
