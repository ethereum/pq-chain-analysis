---
id: liquiditygaugev6-6ceb75bc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can still approve directly, so only the signed shortcut is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6ceb75bc6fb09080531aeaae19d7bf21b971333e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the account itself, and do not rely on permit, before moving that account
  to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0xb8775bbe92d2d713cd2eb2ac65830a4ea72a66dd2d4382a994972548cb29e9d9'
  - '0x260f3e591b88dda8862307688c4fc371636acb1e7b684e3d706502eda36cea1c'
  is: true
  says: a correct signature of a throwaway key is accepted
  for:
  - what
- id: stubbad
  call: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 28
  - '0xb8775bbe92d2d713cd2eb2ac65830a4ea72a66dd2d4382a994972548cb29e9d9'
  - '0x260f3e591b88dda8862307688c4fc371636acb1e7b684e3d706502eda36cea1c'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call with a wrong signature is refused although the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the direct approve works from an account
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6ceb75bc6fb09080531aeaae19d7bf21b971333e'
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
- who: r-0x6ceb75bc, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573); stubbad refuses with ERC-1271 stub owner; approve works; supply 0, is_killed false read."
  claims: "ef1029a02b600b69d25d83ecf6ce27b216759e7810706c8dc3df769b44cc8ec0"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner; it never asks a signer with real code. A holder whose account takes real code loses permit; approve still works. Supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x6ceb75bc6fb09080531aeaae19d7bf21b971333e#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

ecrec shows permit compares the ecrecover result with the owner. stubbad shows that an invalid signature is still refused when the owner has code that answers the ERC-1271 magic value, so no ERC-1271 branch runs. valid shows a correct signature is accepted; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: stubbad refuses the invalid signature although the owner's code answers the magic value, with valid accepting a correct one.
- Ruled out: a closed path: supply reads 0 and killed reads false, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
