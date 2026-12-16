---
id: liquiditygaugev6-e51f0224-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code lose this gauge's permit path
status: confirmed
severity: INFORMATIONAL
justification: 'A signed shortcut beside a direct call: permit accepts only an ECDSA signature, so it dies for accounts
  with real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe51f022488246fdb6a93a27a4a43b85ffe49de03#code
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
  source: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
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
  bytecode: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  absent: true
  says: the runtime code holds no final ERC-1271 selector (isValidSignature(bytes32,bytes))
  has: 1626ba7e
  for:
  - evidence-1
  - justification
- id: erc1271-legacy
  bytecode: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  has: 20c13b0b
  for:
  - evidence-1
  - justification
- id: approve-direct
  source: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - what
- id: full-gas
  bytecode: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: permit-works
  call: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xde400C06D92ce50cDC9c0DCA829D572d1Fa2E50B'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0xd55a09a0b0149cfd5af593ff523ce88a09740e090c27843e251c6cf0a5351e73'
  - '0x50f6123acbc1da74c4f7af7c4f8d9c40a6eb8259390f0ea0e547093a23a87179'
  is: true
  says: a valid EIP-2612 permit from a plain account is accepted at the block (simulated)
  for:
  - what
- id: permit-lost
  call: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xde400C06D92ce50cDC9c0DCA829D572d1Fa2E50B'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0xdd5a09a0b0149cfd5af593ff523ce88a09740e090c27843e251c6cf0a5351e73'
  - '0x50f6123acbc1da74c4f7af7c4f8d9c40a6eb8259390f0ea0e547093a23a87179'
  reverts: true
  says: a permit whose recovery returns nothing, what the change gives an account with real code, reverts at the
    assert
  for:
  - what
- id: recovery-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x936b392c6c3ace3b11bc93418521c2f652bf1287112a4131aa104817ed7a75e9000000000000000000000000000000000000000000000000000000000000001bdd5a09a0b0149cfd5af593ff523ce88a09740e090c27843e251c6cf0a5351e7350f6123acbc1da74c4f7af7c4f8d9c40a6eb8259390f0ea0e547093a23a87179'
  is: 0x
  says: the same permit's digest, v, r and s sent to the recovery precompile return no address
  for:
  - what
- id: delegation-kept
  ref: https://github.com/ethereum/pq-chain-analysis/blob/0bb15176d696395f736635d88bb41f2594a9eafa/studies/eip-8151-impact/README.md
  says: 'the change''s own text: ecrecover returns the address only when the recovered account''s code is empty
    or a 7702 delegation indicator'
  for:
  - action
- id: killed
  call: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge token''s supply is zero: nobody holds deposits here'
  for:
  - evidence-3
  - what
- id: lp-balance
  call: '0x5e2fe8a2b316c4565d59fa4dd9b389032d9da78e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - evidence-3
- id: rewards
  call: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are registered on the gauge
  for:
  - evidence-3
- id: restart
  source: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  file: LiquidityGaugeV6.vy
  lines:
  - 752
  - 760
  has: assert msg.sender == Factory(self.factory).admin()
  says: only the factory's admin can change the killed status
  for:
  - what
- id: factory-admin
  call: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  fn: admin()(address)
  is: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  says: the factory's admin address at the block
  for:
  - admin
  - what
- id: author
  source: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as author
  for:
  - project
- id: deposit-credit
  source: '0xe51f022488246fdb6a93a27a4a43b85ffe49de03'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositors' own balances
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e51f0224, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve ZUNFRXETH LiquidityGaugeV6 gauge: permit''s only signature
    check is the assert ecrecover(digest, _v, _r, _s) == _owner (LiquidityGaugeV6.vy lines 558-579) with both ERC-1271
    selectors absent from the runtime code, so a holder whose account takes real code loses the signed path while
    signature-free approve (lines 514-527) keeps working and an EIP-7702 delegation keeps recovering; executed at
    block 26438999 a valid permit returns true and a permit whose recovery returns nothing reverts; the gauge is
    killed with supply 0, LP 0 and rewards 0, and the restart guard is Factory(self.factory).admin() with a live
    admin contract, so a keeper would need its cooperation to reopen deposits; confirmed INFORMATIONAL PQ-19 migration
    notice, project curve. No corrections.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit's only signature check is the ecrecover == owner assert (source lines 558-579), no ERC-1271 selector in the runtime code, approve signature-free, the gauge killed and empty with the restart guarded by the factory admin. The zero recovery is now shown directly: a call to the precompile 0x01 with the same digest, v, r and s (r's first byte flipped by one bit, chosen because other bit flips recover a random wrong signer) returns no address, and the permit with that r reverts at the assert; the link to an account with real code is carried by the delegation-kept study ref. A migration notice is INFORMATIONAL."
  claims: "cf7cb6c0785c8595528a50f9cd5d58e62a844caa17874a3ba7a3c98e5fd150fb"
related: []
---

## What happens

This Curve gauge lets a depositor set an allowance by a signed permit or by calling approve. A depositor whose account takes real code loses the permit path; approve still works, so nothing is locked. At the block the gauge is killed and holds no deposits; the factory's admin can restart it.

## Evidence

- [permit](https://etherscan.io/address/0xe51f022488246fdb6a93a27a4a43b85ffe49de03#code) accepts a signature only when the recovery returns that owner; the code never asks a smart wallet.
- [approve](https://etherscan.io/address/0xe51f022488246fdb6a93a27a4a43b85ffe49de03#code) writes the same allowance for the caller with no signature, so the act stays open to any account.
- The gauge is killed and holds no deposits, LP tokens or reward tokens at the block ([read](https://etherscan.io/address/0xe51f022488246fdb6a93a27a4a43b85ffe49de03)).

## Reviewer notes

### Mechanism

permit takes the owner as an argument, asserts the deadline, builds the EIP-712 digest from an immutable domain separator, and accepts only when ecrecover returns that owner (line 573); it then writes allowance[_owner][_spender] and bumps the nonce. approve (lines 514-530) and increaseAllowance write allowance[msg.sender][...] with no signature, so the same act stays open by a direct call. The docstring at line 547 claims ERC-1271 support, but the declared interface (line 27) is never called and neither ERC-1271 selector is in the runtime code. The precompile call forwards all remaining gas (bytes 60015afa), so no fixed gas amount fails. A fresh EIP-2612 permit signed by a test key, simulated at the block, returns true as the chain is today, and a permit whose recovery returns nothing - the precompile returns no address for the same digest with r's first byte flipped by one bit (recovery-zero), and returning nothing is what the change gives when the recovered account holds real code, per the study text the delegation-kept ref carries - reverts at the same assert. At block 26,438,999 the gauge is killed, its token supply is 0, it holds no LP tokens and has no reward tokens. set_killed, callable only by the factory's admin (0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187 at the block), is the way back from the killed state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for smart wallets: the docstring above permit claims ERC-1271 support, but the declared interface is never called and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount given to the recovery: the precompile call forwards all remaining gas, so no recovery fails on gas today.
- Ruled out: the row being moot because the gauge is dead: it is killed and empty, but only the factory's admin can change that, so the paths return if it restarts.
- Ruled out: a second signed path beside permit: the file's only recovery is permit's (line 573), and deposit, withdraw, transfer, approve and claim_rewards all act on the caller directly.
- Ruled out: the address being unused factory code: it is an initialized gauge for the ZUN/frxETH pool (name 'Curve.fi ZUNFRXETH Gauge Deposit'), with its own killed flag and a call in the last 90 days; no proxy or dependent code points to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
