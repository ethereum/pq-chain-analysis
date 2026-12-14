---
id: liquiditygaugev6-ad52a81d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed permit stops working once the account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xad52a81d8aea772b8d21fe2bc573ef388bddac69#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: ecrec
  source: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - what
- id: permitok
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  data: '0xd505accf000000000000000000000000c212ce62e460f0bec564341f67d2cc86ac61eeb500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000001bea92d1f0ceaabc36061ea74008a83210c01f699faa96e659d983cf8c03aac76113f3f54c16e1d44d2a27dc23d87b9d101ff726e79dd695759e23b2170a95f697'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a permit signed by a throwaway key''s own address is accepted and returns true: the signed path runs'
  for:
  - justification
  - what
- id: permitbad
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  data: '0xd505accf000000000000000000000000c212ce62e460f0bec564341f67d2cc86ac61eeb500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000001c194d457b77e5e3c4885af21992030baa570c5e7bcca6bf044c3a08c4d56518c63836f67c4927a810675c0eeb75ca4a7b8aa1221b1f383d63fe5ea94fa555db78'
  reverts: true
  says: a permit signed by another key is refused
  for:
  - what
- id: permitbadstub
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  data: '0xd505accf000000000000000000000000c212ce62e460f0bec564341f67d2cc86ac61eeb500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000001c194d457b77e5e3c4885af21992030baa570c5e7bcca6bf044c3a08c4d56518c63836f67c4927a810675c0eeb75ca4a7b8aa1221b1f383d63fe5ea94fa555db78'
  override:
    '0xc212ce62e460f0bec564341f67d2cc86ac61eeb5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad permit is still refused when the owner's address holds code that returns the ERC-1271 magic
    value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xb6e05169d405eE156d5dE37Bff534156A313bcF5'
  is: true
  says: a holder calls approve directly and it returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xad52a81d8aea772b8d21fe2bc573ef388bddac69'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xad52a81d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permitok returns true at the block, so the path is live despite killed=true; permitbadstub shows no ERC-1271 branch; approve works."
  claims: "daac35236c1ef1f56755347925158a27dec0cdada847761e05910ba66fd46a0b"
related: []
---

## What happens

The gauge accepts a permit signed by the holder's key and recovers the signer with ecrecover. A holder whose account takes real code loses that path: the signer is never asked through ERC-1271. A direct approve by the holder still works. Total supply reads 0 and the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0xad52a81d8aea772b8d21fe2bc573ef388bddac69#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecrec shows the permit compares the ecrecover result with the owner. permitok shows a valid signature passes. permitbad and permitbadstub show the same bad signature is refused with or without code that returns the ERC-1271 magic value at the owner. approve shows the direct call works. supply and killed read the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permitbadstub refuses with the stub in place, the same as permitbad without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
