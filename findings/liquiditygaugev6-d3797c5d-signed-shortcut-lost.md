---
id: liquiditygaugev6-d3797c5d-signed-shortcut-lost
format: 2
title: Curve FRAXPYUSD gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9#code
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
  source: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance-owner
  source: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the allowance of the owner named in the call
  for:
  - notes
- id: approve-sets
  source: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: symbol
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: symbol()(string)
  is: FRAXPYUSD-gauge
  says: the gauge's token is the FRAXPYUSD gauge deposit
  for:
  - what
- id: lp-token
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: lp_token()(address)
  is: '0x0816bc9ced716008c88bb8940c297e9c9167755e'
  says: the gauge wraps the FRAXPYUSD pool token
  for:
  - notes
- id: supply
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block, so nobody holds the token
  for:
  - evidence-2
  - what
- id: not-killed
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-2
- id: lpheld
  call: '0x0816bc9ced716008c88bb8940c297e9c9167755e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: reward-count
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token is registered on the gauge
  for:
  - notes
- id: permit-call
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2c0f6f3a1aaa433f35fd1693637ffd38b4deab04'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1900000000
  - 27
  - '0x65e4c975658dbf23cacfb68db563f6bc21d2b3a16f6483699d82682008e65609'
  - '0x665610df0971b6c04b9355290051cf459be4ac651edf222db8ca31703b286504'
  is: true
  says: a permit signed by the key that owns the allowance runs and returns true
  for:
  - notes
- id: permit-other-owner
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1900000000
  - 27
  - '0x65e4c975658dbf23cacfb68db563f6bc21d2b3a16f6483699d82682008e65609'
  - '0x665610df0971b6c04b9355290051cf459be4ac651edf222db8ca31703b286504'
  reverts: true
  says: 'the same signature with a different owner named reverts: the recovered address must equal the owner'
  for:
  - notes
- id: permit-code-owner
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2c0f6f3a1aaa433f35fd1693637ffd38b4deab04'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1900000000
  - 27
  - '0x65e4c975658dbf23cacfb68db563f6bc21d2b3a16f6483699d82682008e65609'
  - '0x665610df0971b6c04b9355290051cf459be4ac651edf222db8ca31703b286504'
  override:
    '0x2c0f6f3a1aaa433f35fd1693637ffd38b4deab04':
      code: '0x60006000fd'
  is: true
  says: 'with real code placed at the owner the call still returns true today: the refusal of real code is the change''s
    precompile rule'
  for:
  - notes
- id: approve-call
  call: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x2c0f6f3a1aaa433f35fd1693637ffd38b4deab04'
  is: true
  says: the direct approve call runs and returns true with no signature
  for:
  - action
  - justification
  - what
- id: manager-log
  logs: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302230
  to: 26302230
  count: 1
  says: 'the gauge''s manager-setting event in the one transaction of its last 90 days: the transaction reached
    it and succeeded'
  for:
  - notes
- id: team
  source: '0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9'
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
- who: r-d3797c5d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve FRAXPYUSD gauge: a holder approves a spender with an ECDSA permit signature or a direct approve
    call, and permit''s only signature check is the raw ecrecover-equals-owner comparison with no ERC-1271 path
    in code or bytecode. INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s own account takes
    real code, approve still works and an EIP-7702 delegation recovers; at the block nobody holds its tokens, so
    the notice is for future holders (fix: approve directly or keep the delegation). No corrections: author and
    refuter agree, and the card carries the ruling''s attempts as checks — the refuter re-ran permit with real code
    placed at the owner (returns true today, so only the change''s precompile rule breaks it), approve with real
    code at the caller (true), totalSupply 0 and is_killed false.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit's only owner check is the recovery-equals-owner assert, both ERC-1271 selectors are absent, and the executed attempts cover the ruling \u2014 a valid permit returns true, the same signature with a different named owner reverts, permit with real code placed at the owner still returns true today (so the refusal comes only from the change's precompile rule), and approve runs with no signature. Dormancy is read at the block (supply 0, not killed, no LP held, no rewards) and the one 90-day transaction is pinned to its manager-setting log. Header facts re-read clean."
  claims: "bbf8ea3d2ebd91ece079f8dda7cbc3169f0c29e04be189f034f2246b9bd85e76"
related: []
---

## What happens

This Curve gauge for the FRAXPYUSD pool lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation. At the block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.
- [At the block](https://etherscan.io/address/0xd3797c5da2cf2db453b995fb8f7a9199f4106ad9) the gauge token's total supply is 0 and the gauge is not killed, so the signed shortcut is live but unused.

## Reviewer notes

### Mechanism

permit (lines 534-578) builds the EIP-2612 digest from the contract's domain separator and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573); only then does it set allowance[_owner][_spender] (line 575) and raise the owner's nonce. That assert is the only check of the owner: the code never calls the owner's account, and neither isValidSignature selector is in the runtime code, although the docstring (line 547) claims ERC-1271 support. approve (lines 514-531) sets allowance[msg.sender][_spender] (line 527) from the caller alone, with no signature. Under EIP-8151 the precompile returns nothing when the recovered account holds real code and still recovers an EIP-7702 delegation, so a holder whose account takes real code loses permit and keeps approve. At the block the gauge is not killed, its token's total supply is 0, it holds none of its LP token and no reward token is registered, so nothing is at stake there today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the docstring (line 547) says permit supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface is declared and never called, and neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: it is Vyper's ecrecover builtin, which forwards all gas; the scan records no constant gas for it and the dossier holds no replay of this family.
- Ruled out: another signed function: permit holds the source's only ecrecover; no other function recovers a signature or asks an account to validate one.
- Ruled out: an unused copy or empty shell: the gauge is built and live at the block (lp_token, name and symbol set, is_killed false), and the one transaction of its last 90 days reached it (its manager-setting event).
- Ruled out: value at stake at the block: totalSupply is 0, the gauge holds none of its LP token and reward_count is 0, so no deposit and no reward pool sits on it.
- Ruled out: the owner's account carrying code today: with real code placed at the owner by a state override, the permit attempt still returns true, because the node runs today's rules; the refusal of real code is the change's rule for the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
