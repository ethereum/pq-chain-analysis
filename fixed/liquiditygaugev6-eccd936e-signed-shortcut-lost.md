---
id: liquiditygaugev6-eccd936e-signed-shortcut-lost
format: 2
title: A depositor moving its account to real code loses this gauge's permit
status: confirmed
severity: INFORMATIONAL
justification: 'Signed shortcut beside a direct call: permit accepts only an ECDSA signature, so it dies for accounts
  with real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xeccd936eb5494e59e879eee8d207c58dfdabce14#code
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
  source: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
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
  bytecode: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 selector (isValidSignature(bytes32,bytes))
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-legacy
  bytecode: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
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
  bytecode: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: permit-works
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xA6fd3C178e85f0CCBbE58DB9AeAa74c2b96fCa5F'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0xef8e4c211e7fef1c94d307eb3925e6eff52203afe6e5ea3a653f6f041ab81539'
  - '0x4b76c1275c45405d3f1c6625a74f149c171fc9dde37afbbfbbce0a687e1d4cc1'
  is: true
  says: a valid EIP-2612 permit from a plain account is accepted at the block (simulated)
  for:
  - what
- id: recovery-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc054456c831bf97d7f57df91a7750d77c2f0fd95b227a8a5c78435acde01fca2000000000000000000000000000000000000000000000000000000000000001bee8e4c211e7fef1c94d307eb3925e6eff52203afe6e5ea3a653f6f041ab815394b76c1275c45405d3f1c6625a74f149c171fc9dde37afbbfbbce0a687e1d4cc1'
  is: 0x
  says: the same digest, v and s with one bit of r flipped return no address
  for:
  - what
- id: recovery-control
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc054456c831bf97d7f57df91a7750d77c2f0fd95b227a8a5c78435acde01fca2000000000000000000000000000000000000000000000000000000000000001bef8e4c211e7fef1c94d307eb3925e6eff52203afe6e5ea3a653f6f041ab815394b76c1275c45405d3f1c6625a74f149c171fc9dde37afbbfbbce0a687e1d4cc1'
  is: '0x000000000000000000000000a6fd3c178e85f0ccbbe58db9aeaa74c2b96fca5f'
  says: the same digest, v and s with the unflipped r recover the owner, so the empty result comes from the flip
  for:
  - notes
- id: recovery-wrong
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc054456c831bf97d7f57df91a7750d77c2f0fd95b227a8a5c78435acde01fca2000000000000000000000000000000000000000000000000000000000000001be78e4c211e7fef1c94d307eb3925e6eff52203afe6e5ea3a653f6f041ab815394b76c1275c45405d3f1c6625a74f149c171fc9dde37afbbfbbce0a687e1d4cc1'
  is: '0x000000000000000000000000f4f1afe583ff755e02bdffd2dc00d3a19a4e1d7b'
  says: another flip of that r byte recovers a wrong signer, not the owner
  for:
  - notes
- id: permit-lost
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xA6fd3C178e85f0CCBbE58DB9AeAa74c2b96fCa5F'
  - '0x00000000000000000000000000000000000000c0'
  - 1000
  - 1794973079
  - 27
  - '0xee8e4c211e7fef1c94d307eb3925e6eff52203afe6e5ea3a653f6f041ab81539'
  - '0x4b76c1275c45405d3f1c6625a74f149c171fc9dde37afbbfbbce0a687e1d4cc1'
  reverts: true
  says: a permit whose recovery returns nothing, what the change gives an account with real code, reverts at the
    signature assert
  for:
  - what
- id: delegation-kept
  ref: https://github.com/ethereum/pq-chain-analysis/blob/0bb15176d696395f736635d88bb41f2594a9eafa/studies/eip-8151-impact/README.md
  says: 'the change''s own text: ecrecover answers only when the recovered account''s code is empty or a 7702 delegation'
  for:
  - action
  - justification
  - what
- id: killed
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge token''s supply is zero: nobody holds deposits here'
  for:
  - evidence-3
  - what
- id: lp-balance
  call: '0x38c6dd189bbeb0e0dc324f5802440fa756a4cb59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  is: 0
  says: the gauge holds none of its LP token (Duo/GHO)
  for:
  - evidence-3
  - what
- id: rewards
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are registered on the gauge
  for:
  - evidence-3
  - what
- id: factory-admin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  says: the factory's admin address at the block
  for:
  - admin
- id: author
  source: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as author
  for:
  - project
- id: deposit-credit
  source: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  file: LiquidityGaugeV6.vy
  lines:
  - 423
  - 430
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositors' own balances, and the gauge takes the LP tokens from the depositor
  for:
  - whose
- id: gauge-name
  call: '0xeccd936eb5494e59e879eee8d207c58dfdabce14'
  fn: name()(string)
  is: Curve.fi DuoGHO Gauge Deposit
  says: 'the gauge''s own name at the block: an initialized Curve gauge for the Duo/GHO pool'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eccd936e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit''s only signature check is the ecrecover==owner assert with
    no ERC-1271 path, so a depositor whose account takes real code loses permit while approve writes the same allowance
    with no signature; the gauge is open but empty (not killed, supply 0, no LP held, no rewards), a migration notice.
    The refuter''s single objection — that recovery-zero''s calldata was 4 bytes short with the digest''s first
    word dropped after a selector — was re-checked and rejected: the digest read from the gauge''s DOMAIN_SEPARATOR
    and the owner''s nonce 0 at the block is exactly the calldata''s first word, whose first four bytes merely coincide
    with the ecrecover call selector; the card now carries recovery-control (the unflipped r recovers the permit''s
    owner) and recovery-wrong (another flip recovers a wrong signer) so the empty result provably comes from the
    flip, not the input.'
- who: "reader-102"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit's only signature check is the ecrecover==owner assert, no ERC-1271 selector in the 10,725-byte runtime code, a valid permit from a plain account succeeds, the flipped-r raw precompile call returns empty while the unflipped control recovers the permit's owner and another flip recovers a wrong signer, and the flipped-r permit reverts at the assert. The gauge is open but empty (not killed, supply 0, no LP held, no rewards), so this is a migration notice with approve as the direct path: PQ-19, INFORMATIONAL."
  claims: "37997ed8586d11e1d4b25835acbc1440fb394ccc423f9bfc13627dd1f390d93b"
related: []
---

## What happens

This Curve gauge lets a depositor set an allowance by a signed permit or by calling approve. A depositor whose account takes real code loses the permit path; approve still works, so nothing is locked. At the block the gauge is open but empty: no deposits and no registered reward tokens.

## Evidence

- [permit](https://etherscan.io/address/0xeccd936eb5494e59e879eee8d207c58dfdabce14#code) accepts a signature only when the recovery returns that owner; the code never asks a smart wallet.
- [approve](https://etherscan.io/address/0xeccd936eb5494e59e879eee8d207c58dfdabce14#code) writes the same allowance for the caller with no signature, so the act stays open to any account.
- The gauge is open and empty at the block: no deposits, none of its LP token, no registered reward tokens ([read](https://etherscan.io/address/0xeccd936eb5494e59e879eee8d207c58dfdabce14)).

## Reviewer notes

### Mechanism

permit takes the owner as an argument, asserts the deadline, builds the EIP-712 digest from an immutable domain separator, and accepts only when ecrecover returns that owner (line 573); it then writes allowance[_owner][_spender] and bumps the nonce. approve (lines 514-530) and increaseAllowance write allowance[msg.sender][...] with no signature, so the same act stays open by a direct call. The docstring above permit claims smart-wallet support, but the ERC-1271 interface declared at line 27 is never called and neither ERC-1271 selector is in the runtime code. The precompile call forwards all remaining gas (bytes 60015afa), so no recovery fails on gas. A fresh EIP-2612 permit signed by a test key, simulated at the block, returns true as the chain is today; the same digest, v and s with one bit of r flipped return no address from the recovery precompile (other single-bit flips of that byte recover wrong signers, so the empty answer is this input's, not a general failure), and a permit with that r reverts at the assert - what the change does to a signature whose recovered account holds real code, per the study text the delegation-kept ref carries. At block 26,438,999 the gauge is open (is_killed false) and empty: supply 0, none of its LP token, no reward tokens registered. set_killed, callable only by the factory's admin, is the only switch over the deposit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for smart wallets: the docstring above permit claims support, but the declared interface is never called and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount given to the recovery: the precompile call forwards all remaining gas, so no recovery fails on gas today.
- Ruled out: a second signed path beside permit: the file's only recovery is permit's (line 573), and deposit, withdraw, transfer, approve and claim_rewards act on the caller directly.
- Ruled out: the row being moot because the gauge is empty: it is open and empty (supply 0, LP balance 0, no registered rewards), and the paths matter once a depositor arrives; it was called in the last 90 days.
- Ruled out: the address being unused factory code: it is an initialized gauge for Curve's Duo/GHO pool (its own name reads 'Curve.fi DuoGHO Gauge Deposit'), not a proxy, with no dependent code pointing to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
