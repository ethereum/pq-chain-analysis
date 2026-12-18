---
id: liquiditygaugev6-67c443b4-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses the signed path; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, as permit will no longer
  work.
evidence_level: source
checks:
- id: ecr
  source: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
- id: supply
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: is_killed()(bool)
  args: []
  is: false
  says: the killed flag reads false
  for:
  - what
- id: live
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x4cc67111f192573e9be7e3288cd48e1bab123d72da264454d02a7e7423f18e78'
  - '0x6634dc7968b45ec8cba32f1b6f05d63da8305b26fe0fa8075c7abdb8eb4358cd'
  says: a valid signature by the owner is accepted by permit
  is: true
  for:
  - what
- id: wrongsig
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '28'
  - '0x37b860db04e9d2cc2f727bd8e40018d33108c8e39b329d479a6364834715d9bb'
  - '0x7d00a9e7b00d9d2ff9d6eb1c1bf486bdc661df1b901e53017699d7bf9e54d671'
  says: a signature by another key is refused when the owner has no code
  reverts: true
  for:
  - notes
- id: wrongstub
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '28'
  - '0x37b860db04e9d2cc2f727bd8e40018d33108c8e39b329d479a6364834715d9bb'
  - '0x7d00a9e7b00d9d2ff9d6eb1c1bf486bdc661df1b901e53017699d7bf9e54d671'
  says: 'the same refusal when the owner''s account holds code that answers the ERC-1271 magic value: no ERC-1271
    branch'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: direct
  call: '0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the holder's direct approve succeeds
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x67c443b4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover == _owner (LiquidityGaugeV6.vy:573) is read; wrongsig/wrongstub differ only by owner code and both revert; live, supply 0 and is_killed false are read."
  claims: "62e3b3d5e4bbb4384ea35d616ba49a8762fe87c87ecfbdcfebf6d8c3639856e6"
related: []
---

## What happens

Permit accepts a holder's signature only if ECDSA recovers the holder's own address; an account with an ERC-1271 answer is not asked. A holder whose account takes real code loses permit; an approve call still works. Supply is 0 and the killed flag reads false; permit accepts a valid signature.

## Evidence

- [permit](https://etherscan.io/address/0x67c443b43d48528c1d65bcaab6f28ea8eddaf66d#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the recovery compared with the owner argument; wrongsig and wrongstub differ only by code at the owner and both refuse, so no ERC-1271 answer is used; live shows a valid signature passes; direct shows approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: wrongstub refuses the same signature that wrongsig refuses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
