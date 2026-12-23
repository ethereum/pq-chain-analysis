---
id: liquiditygaugev6-77bcaef8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals fail once a holder's account takes real code; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x77bcaef88a7079d81cecc8f3c8f392cebad80086#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: src
  source: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xEFB4c6e5F2243e73c3952168030db66b5E29e8f8'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '99999999999'
  - '28'
  - '0x2b7e922c7a948de8256467f50193106fb4a5eb03193724aee3291b89b3edc328'
  - '0x613ea29bd55c790f4d5923f963ed208adeb6ceb4d06a900460214d205cd72077'
  says: a signature by the owner's own key is accepted
  is: 'true'
  for:
  - what
- id: wrong
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '99999999999'
  - '28'
  - '0x2b7e922c7a948de8256467f50193106fb4a5eb03193724aee3291b89b3edc328'
  - '0x613ea29bd55c790f4d5923f963ed208adeb6ceb4d06a900460214d205cd72077'
  says: the same signature for another owner reverts
  reverts: true
  for:
  - what
- id: stub
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333'
  - '5'
  - '99999999999'
  - '28'
  - '0x2b7e922c7a948de8256467f50193106fb4a5eb03193724aee3291b89b3edc328'
  - '0x613ea29bd55c790f4d5923f963ed208adeb6ceb4d06a900460214d205cd72077'
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '5'
  from: '0xEFB4c6e5F2243e73c3952168030db66b5E29e8f8'
  is: 'true'
  says: the holder's direct approve works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x77bcaef88a7079d81cecc8f3c8f392cebad80086'
  fn: is_killed()(bool)
  is: 'false'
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
- who: r-0x77bcaef8, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; stub reverts like wrong, valid passes, approve works, supply 0, is_killed false"
  claims: "a9e78366e068911aca19ecfcd91162bdbc79b007d0de34aef445307bf16ffc3a"
related: []
---

## What happens

The permit function accepts a valid owner signature while total supply reads 0 and the killed flag reads false. It requires ecrecover to return the owner and does not ask an owner whose code answers the ERC-1271 magic value. The holder's own approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x77bcaef88a7079d81cecc8f3c8f392cebad80086#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

src shows the signature check. valid accepts a signature by the owner's key; wrong and stub revert for a signature by another key, with and without an ERC-1271-answering stub at the owner. approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub reverts exactly as wrong does (same call, only the stub differs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
