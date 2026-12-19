---
id: liquiditygaugev6-ecacd099-signed-shortcut-lost
format: 2
title: Curve USDT gauge depositors whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: 'Signed shortcut beside a direct call: permit takes only an ECDSA signature, so it dies for accounts
  with real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xecacd099234e70d8cd5ee1591ae9246b1bba9a89#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly once an account takes real code; an EIP-7702 delegation keeps permit working.
evidence_level: executed
checks:
- id: permit-body
  source: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 579
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: 'permit''s whole body: after the deadline assert, the only signature check is the ecrecover comparison with
    the owner'
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-final
  bytecode: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 selector (isValidSignature(bytes32,bytes))
  for:
  - evidence-1
  - justification
- id: erc1271-legacy
  bytecode: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - evidence-1
  - justification
- id: approve-direct
  source: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: full-gas
  bytecode: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: permit-works
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xed49b2954ad827a410ed1df9a0a1bf2b0bd15f34'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0x2277cc1e51e58bd52eed1db8d45b59efa6c2f7bd430df71399a89d93f7f6db2a'
  - '0x63e7bc199d21ae7322cbf122b426dc2d710b0268477ec2c6f2472ee2c21b82f3'
  is: true
  says: a valid EIP-2612 permit from a plain account is accepted at the block (simulated)
  for:
  - what
- id: permit-lost
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xed49b2954ad827a410ed1df9a0a1bf2b0bd15f34'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0x2a77cc1e51e58bd52eed1db8d45b59efa6c2f7bd430df71399a89d93f7f6db2a'
  - '0x63e7bc199d21ae7322cbf122b426dc2d710b0268477ec2c6f2472ee2c21b82f3'
  reverts: true
  says: a permit whose recovery returns nothing, what the change gives an account with real code, reverts at the
    assert
  for:
  - what
- id: recovery-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x428fde20e6c6bcf3d54c186c7a89e33c2a41a3e0750962720dae822b26c13da2000000000000000000000000000000000000000000000000000000000000001b2a77cc1e51e58bd52eed1db8d45b59efa6c2f7bd430df71399a89d93f7f6db2a63e7bc199d21ae7322cbf122b426dc2d710b0268477ec2c6f2472ee2c21b82f3'
  is: 0x
  says: the same permit's digest, v, r and s sent to the recovery precompile return no address
  for:
  - what
- id: recovery-neighbor
  call: '0x0000000000000000000000000000000000000001'
  data: '0x428fde20e6c6bcf3d54c186c7a89e33c2a41a3e0750962720dae822b26c13da2000000000000000000000000000000000000000000000000000000000000001b2677cc1e51e58bd52eed1db8d45b59efa6c2f7bd430df71399a89d93f7f6db2a63e7bc199d21ae7322cbf122b426dc2d710b0268477ec2c6f2472ee2c21b82f3'
  is: '0x000000000000000000000000a912575c56d0417307ae80bbc4d0618276162d56'
  says: 'a neighboring single-bit flip of the same r recovers a wrong signer rather than nothing: the empty return
    is not a dead region'
  for:
  - notes
- id: delegation-kept
  ref: https://github.com/ethereum/pq-chain-analysis/blob/0bb15176d696395f736635d88bb41f2594a9eafa/studies/eip-8151-impact/README.md
  says: 'the change''s own text: ecrecover returns the address only when the recovered account''s code is empty
    or a 7702 delegation indicator'
  for:
  - action
  - what
- id: killed
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: is_killed()(bool)
  is: false
  says: 'the gauge is not killed at the block: deposits are open'
  for:
  - evidence-3
  - what
- id: supply
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge token''s supply is zero: nobody holds deposits here'
  for:
  - evidence-3
  - what
- id: lp-balance
  call: '0x25f215ec1c7dde3a869423e6903bf0d3f6542d74'
  fn: balanceOf(address)(uint256)
  args:
  - '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - evidence-3
  - what
- id: lp-symbol
  call: '0x25f215ec1c7dde3a869423e6903bf0d3f6542d74'
  fn: symbol()(string)
  is: USDT
  says: the LP token the gauge takes is the pool token with symbol USDT
  for:
  - notes
- id: reward-count
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: reward_count()(uint256)
  is: 1
  says: one reward token is registered on the gauge
  for:
  - what
- id: reward-token
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: reward_tokens(uint256)(address)
  args:
  - 0
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the registered reward token is WETH
  for:
  - what
- id: reward-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  is: 0
  says: the gauge holds none of the registered reward token
  for:
  - evidence-3
  - what
- id: restart
  source: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  file: LiquidityGaugeV6.vy
  lines:
  - 752
  - 760
  has: assert msg.sender == Factory(self.factory).admin()
  says: only the factory's admin can change the killed status
  for:
  - notes
- id: factory
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: factory()(address)
  is: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  says: the gauge's factory address at the block
  for:
  - notes
- id: factory-admin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  says: the factory's admin address at the block
  for:
  - admin
- id: author
  source: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as author
  for:
  - project
- id: deposit-credit
  source: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositors' own balances
  for:
  - whose
- id: symbol
  call: '0xecacd099234e70d8cd5ee1591ae9246b1bba9a89'
  fn: symbol()(string)
  is: USDT-gauge
  says: the gauge's token is the USDT gauge deposit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ecacd099, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: executed at block 26438999 a valid
    test-key permit returns true and a permit whose recovery returns nothing reverts at the same assert, with the
    raw 0x01 zero-recovery call shown directly and a neighbor bit flip recovering a wrong signer; both ERC-1271
    selectors absent; the docstring''s claimed ERC-1271 support is disproven; the gauge is live but empty (nothing
    locked) and whose users is backed by the deposit-credit check; the dossier lists no replay run, so the change
    rests on the study README ref plus the live reads; confirmed INFORMATIONAL PQ-19 migration notice, project curve.
    No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: both executed permit calls at the block (a valid test-key permit returns true, a no-recovery permit reverts at the same assert) with the raw 0x01 zero-recovery call shown directly and a neighbor flip recovering a wrong signer; both ERC-1271 selectors absent and the docstring's claimed ERC-1271 support disproven; the gauge is live but empty and whose users is backed by the deposit-credit check; the admin header fact carries the factory-admin check."
  claims: "8a1ab8ab70fcc10946e32256de3e97686b6c00265a8413a17a4f096301591dc3"
related: []
---

## What happens

This Curve gauge lets a depositor set an allowance by a signed permit or by calling approve. A depositor whose account takes real code loses the permit path; approve still works, so nothing is locked. Not killed but empty at the block: no gauge tokens exist, and it holds no LP or reward tokens.

## Evidence

- [permit](https://etherscan.io/address/0xecacd099234e70d8cd5ee1591ae9246b1bba9a89#code) accepts a signature only when the recovery returns that owner; the code never asks a smart wallet.
- [approve](https://etherscan.io/address/0xecacd099234e70d8cd5ee1591ae9246b1bba9a89#code) writes the same allowance for the caller with no signature, so the act stays open.
- The gauge is not killed but empty at the block: no gauge tokens exist, and it holds no LP or reward tokens ([read](https://etherscan.io/address/0xecacd099234e70d8cd5ee1591ae9246b1bba9a89)).

## Reviewer notes

### Mechanism

permit (lines 534-579) takes the owner as an argument, asserts the deadline, builds the EIP-712 digest for the USDT gauge deposit token, and accepts only when ecrecover(digest, v, r, s) returns that owner (line 573); it then writes allowance[_owner][_spender] (line 575) and bumps the nonce. approve (lines 514-530) writes allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. The docstring at line 547 claims ERC-1271 support, but the declared interface (lines 27-29) is never called and neither ERC-1271 selector is in the runtime code. The precompile call forwards all remaining gas (bytes 60015afa), so no fixed gas amount fails. A fresh EIP-2612 permit signed by a test key, simulated at the block, returns true as the chain is today, and a permit whose recovery returns nothing - the precompile returns no address for the same digest with one bit of r flipped, while a neighboring bit flip recovers a wrong signer - reverts at the same assert. Returning nothing is what the change gives when the recovered account holds real code, per the study text the delegation-kept ref carries; an EIP-7702 delegation still recovers. At block 26,438,999 the gauge is not killed, its token supply is 0, it holds no LP tokens and its one registered reward token (WETH) has a zero balance. set_killed, callable only by the factory's admin (0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187), is the switch that closes deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-29) is declared and never called, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount given to the precompile: the recovery is Vyper's ecrecover builtin, which forwards all remaining gas (bytes 60015afa); the dossier lists no replay for this address, so no real transaction shows a fixed-gas failure.
- Ruled out: a signature checked after another party acted on it: permit checks the signature inside the same call that sets the allowance; no other party holds it first.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol and lp_token are set at the block) and the study's 90-day read holds one call to it.
- Ruled out: a real transaction of this address failing on its sender's gas limit: the dossier lists no replay for this gauge.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
