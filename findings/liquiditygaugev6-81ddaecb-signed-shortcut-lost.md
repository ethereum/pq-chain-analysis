---
id: liquiditygaugev6-81ddaecb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover alone; approve still works from the holder, so only the signature
  shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x81ddaecb2e5225a881f30920372ba004532b287c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of signing a
  permit.
evidence_level: onchain
checks:
- id: rec
  source: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permok
  call: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xc8863c0fb5f633a9167f812ddb0056891f9788b1'
  - '0x0000000000000000000000000000000000001234'
  - 100
  - 99999999999
  - 28
  - '0x84bf69d5457c19d50f732a8fcd4b02ccc5c28b67f0ee23253d1941fc5ffd5998'
  - '0x778dcddf242e7e0967392e50f38937c07df44b0b8010284aceaa61ab004fa5e2'
  is: true
  says: a valid signature by an owner is accepted
  for:
  - what
- id: stubrev
  call: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xc8863c0fb5f633a9167f812ddb0056891f9788b1'
  - '0x0000000000000000000000000000000000001234'
  - 100
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xc8863c0fb5f633a9167f812ddb0056891f9788b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with ERC-1271-answering code at the owner, an invalid signature is still refused
  for:
  - justification
  - what
- id: stubmagic
  call: '0xc8863c0fb5f633a9167f812ddb0056891f9788b1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x9e0e553d98dbc1ac0f736f018801e1dd13bff647749ddae7781da792055d5087'
  - 0x
  override:
    '0xc8863c0fb5f633a9167f812ddb0056891f9788b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 100
  from: '0xc8863c0fb5f633a9167f812ddb0056891f9788b1'
  is: true
  says: the direct approve call works from a holder
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x81ddaecb2e5225a881f30920372ba004532b287c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x81ddaecb2e5225a881f30920372ba004532b287c'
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
- who: r-0x81ddaecb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573) with no isValidSignature call; stubrev, approve, supply, killed and permok settle the rest."
  claims: "e66403506f146e4c9bde72213fcbf72b1c964f7b911200828a4ef312220dcce0"
related: []
---

## What happens

The permit accepts a signature only if ecrecover returns the owner; an owner whose code answers ERC-1271 is not asked. A holder whose account takes real code can no longer sign a permit, but approve still works. Total supply reads 0, the killed flag reads false, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x81ddaecb2e5225a881f30920372ba004532b287c#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

rec shows permit compares ecrecover output with the owner. permok shows a valid signature is accepted at the block. stubrev shows an owner with ERC-1271-answering code (stubmagic) and an invalid signature is refused. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stubrev shows none is taken for an owner whose code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
