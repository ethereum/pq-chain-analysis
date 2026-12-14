---
id: liquiditygaugev6-33ea6ea1-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so no signer is asked through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total supply is 0 at the block
  for:
  - what
- id: killed
  call: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - what
- id: lpbal
  call: '0x0418205c250a5eb1f4ecaab5f7c76c08b57b5aaf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  is: '0'
  says: the gauge holds 0 of its LP token at the block
  for:
  - notes
- id: curve
  source: '0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db'
  file: LiquidityGaugeV6.vy
  lines:
  - 5
  - 8
  has: '@author Curve.Fi'
  says: the verified source is Curve's factory liquidity gauge
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33ea6ea1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; whose
    empty at usd 0; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "1ffe1aa79d71592d38ad639f54845b142851bf75daedcce98ed4450a1a1d7b41"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by a signed permit, checked with ECDSA only, or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. The path is live but idle: nobody holds gauge tokens at the block.

## Evidence

- [permit](https://etherscan.io/address/0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db#code) requires that ecrecover of the signed digest equals the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x33ea6ea11a485d3ec6f28558e76cd838e8e9e8db#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. The source declares an ERC1271 interface and its docstring mentions ERC-1271, but permit never calls it; the selector 0x1626ba7e is absent from the runtime code. approve (lines 513-531) sets allowance[msg.sender][_spender] directly, so a holder with real code keeps the same act by calling approve itself. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner only. At block 26,438,999 totalSupply is 0 and is_killed is false; is_killed only stops CRV emissions in _checkpoint and gates neither permit nor deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector 0x1626ba7e and the legacy 0x20c13b0b are absent from the runtime code; the ERC1271 interface is declared but unused.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards enough gas; no replay or recovery is listed for this address.
- Ruled out: a rechecked signature: a permit sets an allowance at once and is not checked again later.
- Ruled out: value: the address holds no LP tokens (lp_token balanceOf is 0) and value.usd is 0, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
