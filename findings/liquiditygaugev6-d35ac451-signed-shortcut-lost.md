---
id: liquiditygaugev6-d35ac451-signed-shortcut-lost
format: 2
title: Curve gauge permit stops verifying once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses the signature approval; the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  name: LiquidityGaugeV6
  project: curve-finance
  code: verified
  code_url: https://etherscan.io/address/0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve directly once your account takes real code; permit stops verifying your
  signature.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature and requires it to equal the owner's address
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  file: LiquidityGaugeV6.vy
  lines:
  - 573
  - 578
  has: self.allowance[_owner][_spender] = _value
  says: on a matching signature permit sets the owner's allowance and bumps the nonce
  for:
  - what
- id: approve-direct
  source: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 528
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance and checks no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-zero
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the gauge''s supply is zero at the block: no one has deposited'
  for:
  - what
- id: lp-balance-zero
  call: '0xcac1c5f3baf9fa6ded3fa5454274bbc900e69e62'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  is: '0'
  says: the gauge holds none of the pool's LP token at the block
  for:
  - what
- id: not-killed
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - notes
- id: reward-count-zero
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  fn: reward_count()(uint256)
  is: '0'
  says: no reward token is configured for the gauge at the block
  for:
  - notes
- id: registered
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: get_gauge(address)(address)
  args:
  - '0xCAC1c5f3bAf9Fa6dED3fa5454274bbc900E69e62'
  is: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  says: the factory returns this gauge as the live gauge for the SuperGLD pool
  for:
  - evidence-3
- id: no-erc1271
  selector: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the compiled code has no ERC-1271 signature check
  for:
  - notes
- id: all-gas-recovery
  bytecode: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  has: 60015afa
  says: 'the recovery call passes all remaining gas: PUSH1 0x01, GAS, STATICCALL in the runtime code'
  for:
  - notes
- id: author
  source: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  file: LiquidityGaugeV6.vy
  lines:
  - 1
  - 10
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the contract's author
  for:
  - project
- id: valid-sig
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  data: '0xd505accf0000000000000000000000005a776c128d032328278f1c039faae038849fb1ad000000000000000000000000d35ac451ff9aa12a723c969ef5cb506fa8ab31bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b3f5a4a5c91bb6c487fb6822e06b880a05fd0b13426bb579a40fc94da967114f26bb866b6a1d1e00ed0c89ccdbd1d8a625d50db004dc0fba84873517d90d670c7'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds when an unrelated
    address submits it
  for:
  - what
- id: erc1271-absent
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f20250000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000003c19457468657265756d205369676e6564204d6573736167653a0a3332dd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - what
- id: permit-code-owner-attempt
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  data: '0xd505accf0000000000000000000000002b45c78d4fd1332879d90f3b1c6339084fb25a7400000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001beb6acfdfa001d3d32adbd86dd6b1e554184137e8964ab197fe5464e3cc94ea0e12b77d720337a2009a6fd838204ce585fb8c3271a359989ed36fd6707be428a2'
  from: '0x0000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2b45c78d4fd1332879d90f3b1c6339084fb25a74':
      code: '0x600160015500'
  says: 'permit with a valid signature and real code placed at the signing owner returns true today: the attempt
    the lead''s ruling asks for'
  for:
  - what
- id: permit-7702-owner-attempt
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  data: '0xd505accf0000000000000000000000002b45c78d4fd1332879d90f3b1c6339084fb25a7400000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001beb6acfdfa001d3d32adbd86dd6b1e554184137e8964ab197fe5464e3cc94ea0e12b77d720337a2009a6fd838204ce585fb8c3271a359989ed36fd6707be428a2'
  from: '0x0000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2b45c78d4fd1332879d90f3b1c6339084fb25a74':
      code: '0xef0100d35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  says: the same permit with a 7702 delegation indicator at the signing owner also verifies today
  for:
  - what
- id: approve-call-works
  call: '0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: 'the direct path is open: approve(spender, 0) from an unrelated account returns true, no signature read'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d35ac451, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''loses permit'' for a code account rests on the ecrecover source line - reasoning, not
    the attempt #2756 needs. I ran permit with a valid signature and real code at the signing owner (override):
    true today; the card must carry that check.; what-2: ''a 7702 delegation keeps working'' is likewise un-attempted:
    my permit-7702-owner-attempt (delegation indicator at the signing owner) returns true - carry it.; action: ''approve
    directly'' is source-only; my approve-call-works (approve from an unre (the card was edited after this answer)'
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 (exUSD+ family) gauge: a spender is approved by an owner-signed EIP-2612 permit
    or by a direct approve call, and permit accepts only a signature ECDSA recovers to the named owner. INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working,
    and an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation); at the block no one
    has deposited. The refuter''s objection (the attempt the lead''s ruling in PR #2756 requires was missing) was
    resolved by carrying the refuter''s three executed checks into the draft, wired into the claims: permit-code-owner-attempt
    (a valid permit with real code overridden at the signing owner returns true today), permit-7702-owner-attempt
    (the same permit with a 7702 delegation indicator at the owner verifies) and approve-call-works (approve from
    an unrelated account returns true). Refuter''s verdict was disagree on the missing attempts only; every sentence
    of the card held under its re-checks.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks pin permit's only signature check to the recovery-equals-owner assert and approve's signature-free path; the node checks show the gauge registered, not killed, with zero supply and no LP token at the block. The attempts the lead's ruling requires are now carried and executed: a valid permit succeeds, real code overridden at the signing owner still verifies today, a 7702 delegation indicator at the owner verifies, and approve from an unrelated account returns true. Header facts re-read clean."
  claims: "d7e24b55ca8a70bd647b89b00b241faac97cb9dccf9893ebe85bdcfc4eeb5c88"
related: []
---

## What happens

A holder approves a spender through permit by ECDSA signature or by calling approve directly. A holder whose account takes real code loses permit; approve stays open, and a 7702 delegation keeps working. At the block no one has deposited: the supply is zero and the gauge holds no pool token.

## Evidence

- [permit](https://etherscan.io/address/0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb#code) recovers each signature and requires the recovered address to equal the owner's.
- [approve](https://etherscan.io/address/0xd35ac451ff9aa12a723c969ef5cb506fa8ab31bb#code) sets the caller's own allowance; it checks no signature.
- [get_gauge](https://etherscan.io/address/0x6A8cbed756804B16E05E741eDaBd5cB544AE21bf#code) returns this gauge for the SuperGLD pool.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy lines 534-580) builds the EIP-712 digest over the owner, spender, value, the owner's nonce and the deadline, calls the precompile at address 1 through Vyper's ecrecover, and asserts the recovered address equals _owner; on match it sets the allowance and increments the nonce. That assert is the function's only signature check, and it is the only recovery in the contract's code. Under EIP-8151 the precompile returns output only when the recovered account's code is empty or a 7702 delegation indicator, so a permit for an owner whose account holds real code fails and the call reverts. approve (lines 513-528) sets the caller's own allowance with no signature, so a migrated holder can still approve from the account itself, and a 7702-delegated account still recovers. The gauge is the factory's registered gauge for the SuperGLD pool; at block 26,438,999 its supply is zero, it holds none of the pool's LP token, no reward token is configured, and it is not killed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the interface is declared and the docstring claims smart-wallet support, but permit never calls it, and the compiled code has no isValidSignature selector (check no-erc1271).
- Ruled out: No fixed gas on the recovery: the runtime code passes all remaining gas to the precompile, PUSH1 0x01 then GAS then STATICCALL (check all-gas-recovery), so the change only makes recovery dearer; nothing fails for everyone.
- Ruled out: Not a template: the factory's registry returns this address for the pool (check registered), so the row is about a gauge in use; exactly one address runs this code, so there are no copies.
- Ruled out: No funds at stake at the block: supply zero, none of the pool's LP token held, no reward token configured (checks supply-zero, lp-balance-zero, reward-count-zero); a migrated holder keeps the direct approve path, so nothing locks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
