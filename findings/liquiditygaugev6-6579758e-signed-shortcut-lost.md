---
id: liquiditygaugev6-6579758e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA only; the direct approve stays open to the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6579758e9e85434450d638cfbea0f2fe79856dda#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve the spender directly instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0xa8e539d02b8d57794eb2a10d1fbe95f264f81225a46599d2c9c88d4bc76c7a09'
  - '0x2f075390bd62094aa84759fe369bf8c768e2bfdcf81d960e1963494c8dbf01c3'
  is: 'true'
  says: a valid signature by a throwaway key with no code is accepted
  for:
  - what
- id: stub
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2f075390bd62094aa84759fe369bf8c768e2bfdcf81d960e1963494c8dbf01c3'
  reverts: true
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an invalid signature is rejected for an owner whose code answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: nostub
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2f075390bd62094aa84759fe369bf8c768e2bfdcf81d960e1963494c8dbf01c3'
  reverts: true
  says: the same invalid signature is rejected for an owner with no code
  for:
  - what
- id: approve
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6579758e9e85434450d638cfbea0f2fe79856dda'
  fn: is_killed()(bool)
  args: []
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
- who: r-0x6579758e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); stub and nostub both revert, a throwaway-key signature is accepted, and direct approve works."
  claims: "f9a638b91ace40089fc4627bfa6d223a44f5efb490cd799196dc0b9072d54183"
related: []
---

## What happens

Permit sets an allowance when the signature recovers to the owner; no other signature check. An owner whose code answers ERC-1271 is not asked: the same call reverts with or without that code. The holder's direct approve works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x6579758e9e85434450d638cfbea0f2fe79856dda#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature check of permit. valid shows a signature by a throwaway key accepted. stub and nostub show a garbage signature rejected for that owner whether or not the owner has code answering ERC-1271. approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: stub reverts for an owner whose code answers the magic value, as nostub does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
