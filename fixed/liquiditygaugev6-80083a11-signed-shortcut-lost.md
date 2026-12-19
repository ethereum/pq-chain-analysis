---
id: liquiditygaugev6-80083a11-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve still works for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x80083a1199aa5d4837f150cc4f3167303038b869#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit signature is accepted only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x45CA711Ab41C37e9838389079546E618271fb91E'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '2000000000'
  - '28'
  - '0x7eb400fbf20bfdd78bbcfe3e9301813d829bd7ca2091af310b9aabcc2a7e6677'
  - '0x35fe2d2512d40749fd26236bff558726ef60217b655db97b1a3caa59f53963d5'
  is: 'true'
  says: a valid permit signature by a key is accepted
  for:
  - what
- id: stubbad
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '2000000000'
  - '28'
  - '0x7eb400fbf20bfdd78bbcfe3e9301813d829bd7ca2091af310b9aabcc2a7e6677'
  - '0x35fe2d2512d40749fd26236bff558726ef60217b655db97b1a3caa59f53963d5'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner whose code answers the ERC-1271 magic value is not accepted for a signature that is not its own
  for:
  - what
- id: nostub
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '2000000000'
  - '28'
  - '0x7eb400fbf20bfdd78bbcfe3e9301813d829bd7ca2091af310b9aabcc2a7e6677'
  - '0x35fe2d2512d40749fd26236bff558726ef60217b655db97b1a3caa59f53963d5'
  reverts: true
  says: the same call without that code reverts the same way
  for:
  - what
- id: approve
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x45CA711Ab41C37e9838389079546E618271fb91E'
  is: 'true'
  says: the holder can approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x80083a1199aa5d4837f150cc4f3167303038b869'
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
- who: r-0x80083a11, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573); stubbad and nostub both revert, approve works, supply 0 and is_killed false read."
  claims: "1ffb8694774543f3b2b2a798ce47c34115f6bf211063c593b08959c3911d8d59"
related: []
---

## What happens

Total supply is 0 and the killed flag reads false; a valid permit signature is accepted. The permit signer is recovered with ecrecover and an owner with ERC-1271 code is not asked. Holders whose accounts take real code lose permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x80083a1199aa5d4837f150cc4f3167303038b869#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the permit signature is checked with ecrecover against the owner. stubbad and nostub give the same bad signature to an owner address, with and without ERC-1271 answering code, and both revert. valid shows a good signature is accepted; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stubbad reverts with an owner whose code answers the magic value, same as nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
