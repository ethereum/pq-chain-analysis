---
id: liquiditygaugev6-d5e56807-signed-shortcut-lost
format: 2
title: Curve weETHsWETH gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrec
  source: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: the deadline is the only other guard on the permit path
  for:
  - what
- id: approvesrc
  source: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - what
- id: deposit
  source: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: gasconst
  bytecode: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  has: '0x60015afa'
  says: the recovery calls the signature precompile with all remaining gas (the GAS opcode precedes the call), not
    a fixed amount
  for:
  - what
- id: supply
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xb92b054b9cc33685e7f8c3f85177c4b6dc061391'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: rewards
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are configured at the block
  for:
  - what
- id: killed
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed, so deposits can resume
  for:
  - what
- id: symbol
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: symbol()(string)
  is: weETHsWETH-gauge
  says: the gauge token is the weETHsWETH gauge deposit
  for:
  - what
- id: valid
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x113ed45d30d21cf54d1fd927bfc4640441dcb0c1056d4cd046b1c9d2aace07fb'
  - '0x4d16e898d0a6923f78b8ddb5d842b2e45098b199317384e57b49e407bad4557e'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5e56807, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve weETHsWETH gauge: the gauge token accepts a permit only when ECDSA recovers the owner, with
    no ERC-1271 branch, beside a direct approve. INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s
    own account takes real code, approve from the holder still works and an EIP-7702 delegation recovers; total
    supply is 0 at the block, so the signed path sits dormant (fix: approve directly or keep the delegation). No
    corrections: author and refuter agree, and the card carries the ruling''s attempts as checks — the refuter re-ran
    permit against owner code answering the ERC-1271 magic (still refused), approve with code at the holder (true),
    the initialized live gauge, code identity, $0 value and whose at the block.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit's acceptance rests solely on the recovery-equals-owner assert with the deadline as the only other guard, both read in source; the executed checks cover the ruling: a valid signature is accepted, a junk signature is refused even with ERC-1271-answering code at the owner, and approve from the holder returns true. Dormancy is read at the block (supply 0, no LP held, no rewards, not killed) and the precompile call forwards all remaining gas. Header facts re-read clean."
  claims: "954eb1802aef85460cf37f80c8c78d2e5e19c32510527e5634142f9592610b20"
related: []
---

## What happens

The gauge token accepts a permit only when ECDSA recovers the owner; no ERC-1271 branch exists. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. Total supply is 0 at the block, so the signed path sits dormant.

## Evidence

- [permit](https://etherscan.io/address/0xd5e56807dfa48a411e2bfa335c63a07b6f04eddf#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-582) builds the EIP-712 digest from a domain separator fixed at deployment (name, version v6.1.0, chain id, this address, deployment salt), asserts a non-zero owner and the deadline (line 559), recovers the signer with the signature precompile and requires it to equal the _owner argument (line 573), then sets that owner's allowance (line 575) and increments the nonce. approve (line 527) sets the caller's allowance with no signature. The doc comment promises ERC-1271 support (line 547) but the interface is declared and never called. deposit (line 425) credits gauge tokens to the depositing user. At the block: total supply 0, no reward tokens configured, none of the LP token held, and the gauge is not killed, so deposits and the permit path can return.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the same permit with a junk signature still reverts when the owner's code answers the ERC-1271 magic value (stub); the source never calls isValidSignature.
- Ruled out: a second recovery or a code-size branch: the source has one ecrecover (ecrec) and the runtime code one call to the precompile, given all remaining gas rather than a fixed amount (gasconst), so no fixed-gas failure and no other path.
- Ruled out: a stored or replaceable key: the recovered address is compared with the _owner argument, never with storage (ecrec).
- Ruled out: the path being closed for good: the gauge is not killed (killed) and anyone may deposit, so the dormant permit path can return; the notice stands with the dormancy stated.
- Ruled out: a replay: the dossier records no transaction of this address, and nothing here fails under the change with nobody migrating.
- Ruled out: use: the one call in the 90 days before the block (dossier lead) has no hash I could name through the block-pinned gateway; the state at the block (supply 0, nothing held) decides the dormancy either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
