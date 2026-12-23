---
id: liquiditygaugev6-a5793afa-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; the holder's own approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa5793afa36bb22322f3670ac58e50360c2ce20e5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Move the permit to ERC-1271 for owners with real code, or approve directly, before an account takes real
  code.
evidence_level: source
checks:
- id: nm
  source: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract
  for:
  - name
- id: rec
  source: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: realbad
  call: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a bad signature is refused for an owner address with no code
  for:
  - notes
- id: stubbad
  call: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature is still refused when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: appr
  call: '0xa5793afa36bb22322f3670ac58e50360c2ce20e5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an owner holding that code can approve directly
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
- who: r-0xa5793afa, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Permit's ecrecover == _owner (LiquidityGaugeV6.vy:573) is read; stubbad shows ERC-1271 code is not honored, appr shows direct approve works; permit (lines 558-579) has only deadline/nonce/signature guards, so the path is live."
  claims: "15886c66306f49f4034958a78b3d9374e19de152f3fb53196af01c76b50aaec3"
related: []
---

## What happens

Permit approves a spender only if ecrecover returns the owner. Total supply reads 0 and the killed flag reads false. An owner whose account takes real code loses permit; its own approve works.

## Evidence

- [permit](https://etherscan.io/address/0xa5793afa36bb22322f3670ac58e50360c2ce20e5#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

rec shows the permit check is ecrecover equal to the owner. stubbad shows a bad signature is refused for an owner whose code answers the ERC-1271 magic value, like realbad without the stub. appr shows the holder's direct approve returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed read as plain values; no check shows more about whether the path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
