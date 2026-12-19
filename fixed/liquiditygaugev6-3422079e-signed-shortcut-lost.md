---
id: liquiditygaugev6-3422079e-signed-shortcut-lost
format: 2
title: Curve crvInETHx gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose signer equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  has: 1626ba7e
  absent: true
  says: the runtime code never calls the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards before the recovery are a non-zero owner and an unexpired deadline
  for:
  - what
- id: killed
  call: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - what
- id: valid
  call: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xfb6f397382e28b178b19d330dffa4e17b88f1900de1f98707127c07f2b7a1020'
  - '0x1095e102c3b514ea8c3525a15d181be9214e759017ff6464e12354dd7b2ba36b'
  is: 'true'
  says: a valid permit signed by a throwaway key is accepted at the block
  for:
  - what
- id: nostub
  call: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xfb6f397382e28b178b19d330dffa4e17b88f1900de1f98707127c07f2b7a1020'
  - '0xfb6f397382e28b178b19d330dffa4e17b88f1900de1f98707127c07f2b7a1020'
  reverts: true
  says: a malformed signature is refused
  for:
  - notes
- id: supply
  call: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x952de65765c1fb6181280bb4fa059cb616e35832'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  is: '0'
  says: the gauge holds none of its LP token
  for:
  - notes
- id: name
  call: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  fn: name()(string)
  is: Curve.fi crvInETHx Gauge Deposit
  says: the gauge's token is the crvInETHx gauge deposit
  for:
  - what
- id: mgr
  logs: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301500
  to: 26303000
  count: 1
  says: the gauge logged one SetGaugeManager event around block 26,302,213
  for:
  - notes
- id: team
  source: '0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68'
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
- who: r-3422079e, the row's refuter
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
  claims: "d26044540aeeac1953a915b1e397bfe84bfa3a02af7fd3d3d58ab335cd3a7a68"
related: []
---

## What happens

This Curve crvInETHx gauge lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Permit is live and no kill flag guards it; nobody holds the gauge's tokens at this block.

## Evidence

- [permit](https://etherscan.io/address/0x3422079e3d4e04f8a10c65ca4ff4a222457fdd68#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-580) checks only that the owner is not zero and the deadline has not passed (lines 558-559), builds the EIP-2612 digest, asserts ecrecover(digest, v, r, s) == _owner (line 573) and sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. is_killed (set by the factory admin, lines 758-760) only zeroes CRV emissions in _checkpoint (line 241) and does not gate permit, deposit or approve; it is false at the block. A permit signed by a throwaway key is accepted at the block and a malformed one reverts. totalSupply is 0, the gauge holds 0 of its LP token and reward_count is 0. The only logged call near the last transaction in 90 days (block 26,302,213) is SetGaugeManager, not a permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the isValidSignature selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin; the dossier lists no replay that fails.
- Ruled out: an unused implementation: the gauge was built by its constructor (name and lp_token are set at the block); the code hash read matches the dossier's.
- Ruled out: funds held: totalSupply is 0 and the gauge holds none of its LP token 0x952de65765c1fb6181280bb4fa059cb616e35832.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
