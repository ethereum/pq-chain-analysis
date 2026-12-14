---
id: liquiditygaugev6-a15538e9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa15538e922436e7361aa1cdaa446eacf1e328e34#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; permit stops then.
evidence_level: source
checks:
- id: ecr
  source: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover's result to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 28
  - '0x411411b4753fe6ab822eef55724a209d9329d9fc5fb2307131474be90a453a1e'
  - '0x602dd910c7646ff6611616ac4ef997fd20c33444ab32add29e3df2da2fcb1f50'
  is: true
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: badplain
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a1271'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a bad signature for an owner without code reverts
  for:
  - what
- id: badstub
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a1271'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000a1271':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa15538e922436e7361aa1cdaa446eacf1e328e34'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa15538e9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; badstub reverts with a magic-value stub, approve works, supply 0, is_killed false."
  claims: "24464b407dcc44638be06e7adbac132f17518cfe47e3d65bd7e52a0adda4cff1"
related: []
---

## What happens

Permit accepts a signature only when ECDSA recovers the stated owner. An owner whose code answers the ERC-1271 magic value is not asked: its bad signature reverts. A holder whose account takes real code loses permit; a direct approve works. Total supply reads 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa15538e922436e7361aa1cdaa446eacf1e328e34#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the permit line that compares ecrecover's result with the owner. valid shows a signature by a throwaway key accepted. badstub and badplain give the same bad signature for an owner with and without an ERC-1271 answering stub; both revert. approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: badstub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
