---
id: liquiditygaugev6-0df95f3a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed permit; its own approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: rec
  source: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller
  for:
  - justification
  - what
- id: apprcall
  call: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve from the holder succeeds
  for:
  - what
- id: stub
  call: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: permit still reverts with an ERC-1271-answering stub at the owner
  for:
  - what
- id: nostub
  call: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same permit reverts with no code at the owner
  for:
  - what
- id: supply
  call: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the gauge is not killed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0df95f3a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: gauge is not killed (is_killed false), so deposits are open; say it is empty now but
    live, not dormant (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; total supply is 0 and the killed flag is read; a reviewer rejected the first card (an unbacked claim
    about what deposit checks) and the author narrowed it to supply and the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub and nostub both revert; approve works (apprcall); supply 0 and is_killed false state the path's condition."
  claims: "5bf47ab138f0312be78d8473c97ffb24f5b9f9851dc5c4368664c77ef45544b0"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner; no ERC-1271 call. A holder whose account takes real code loses permit; approve still works. Total supply is 0 and no one holds a balance at the block; the gauge's killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x0df95f3aa70d016a92d68c0ca0c4db4ffaca2cb9#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

rec shows permit compares ecrecover's result to the owner. stub and nostub are the same permit call with and without an ERC-1271-answering stub at the owner; both revert. appr and apprcall show the direct approve path. supply shows total supply 0. supply and killed give the state: total supply is 0 and the killed flag value. supply and killed give the state: total supply is 0 and the killed flag reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub reverts like nostub, so code at the owner that answers the magic value changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
