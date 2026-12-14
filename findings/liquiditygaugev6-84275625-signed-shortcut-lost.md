---
id: liquiditygaugev6-84275625-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit trusts only the recovered address; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x84275625a1bfaec7dfde91f987f10352624547a7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the holder's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
- id: approve
  call: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: 'true'
  says: a direct approve from a holder succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '99999999999'
  - '27'
  - '0xfb77d342623aad35a9d5ea798a18eb489b11edc3a9300d6b4d7e0c76e2fad874'
  - '0x10b950256e0a3205682a835514336d6d195f3a365d9a7dcb2b3f65a589567b44'
  is: 'true'
  says: a valid signature by a key without code is accepted
  for:
  - what
- id: stub
  call: '0x84275625a1bfaec7dfde91f987f10352624547a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner holding code that answers the ERC-1271 magic value does not pass with a junk signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x84275625, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); direct approve (line 527) and calls for supply 0, killed false, valid and junk-signature stub back every sentence."
  claims: "480a7480ca6e19747376c0b42f36e5e396d18053f87b4800f9bbd6797b9200de"
related: []
---

## What happens

The permit function accepts an allowance only if the recovered address equals the owner, so a holder whose account takes real code loses it. Direct approve from the holder still works. Total supply is 0 and the killed flag reads false. A valid signature from a key without code is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x84275625a1bfaec7dfde91f987f10352624547a7#code) asserts that the recovered address equals the owner.

## Reviewer notes

### Mechanism

rec shows the comparison of ecrecover with the owner. valid shows a signature by a key without code is accepted. stub shows an owner holding code that answers the magic value does not pass with a junk signature. approve-src and approve show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed flag: read by supply and killed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
