---
id: liquiditygaugev6-70e60cbb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed shortcut; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x70e60cbb7762ef1861d2016447b39da67931ce1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the account before moving that account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ecrecover result equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: is_killed()(bool)
  args: []
  is: 'true'
  says: the killed flag reads true
  for:
  - what
- id: live
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0xc3860bb8d2ff3f6361605b81707b95041362e6ae0baf27227e0961064037e0a8'
  - '0x3974808aad3de41f2924a6de3960a675b48b26805ef3be6ebdd16c28392ebb28'
  is: 'true'
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with ERC-1271-answering code at the owner an invalid signature still reverts
  for:
  - what
- id: nostub
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without that code reverts alike
  for:
  - what
- id: approve
  call: '0x70e60cbb7762ef1861d2016447b39da67931ce1b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: a direct approve from a holder works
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
- who: r-0x70e60cbb, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover(...) == _owner; no isValidSignature call exists beyond the unused interface; live/stub/nostub/approve/supply/killed checks match the text."
  claims: "ad327fe3bb2f4648a6b761c1e1d0561c1b34c644e80545472693e9b8db40fad4"
related: []
---

## What happens

Total supply reads 0 and the killed flag reads true. A valid permit signature is accepted today. The permit signature is checked with ecrecover alone and never asked of the owner's code; approve works.

## Evidence

- [permit](https://etherscan.io/address/0x70e60cbb7762ef1861d2016447b39da67931ce1b#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

permit (check rec) compares the ecrecover result to the owner. stub and nostub: the same invalid signature reverts with and without ERC-1271-answering code at the owner. live: a valid signature is accepted. approve: the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub and nostub revert alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
