---
id: liquiditygaugev6-0a60f643-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ecrecover only; a holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0a60f6438d56a0d829b560e008f33df511e05727#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFfFFF393308Dea96E9E19EAeE5847aB608CC945'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x04e9ca2ad7fb9b86c753e96bac5d0d6a1a6e4640901c4c19d7b7929c965c705c'
  - '0x6638f43ea2ed2183e23da074f608cba76a058f619a8d93019182e708d7ee1a74'
  says: a valid signature of the owner is accepted by permit
  is: true
  for:
  - what
- id: bad
  call: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFfFFF393308Dea96E9E19EAeE5847aB608CC945'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x1dd9ce490e5db3ee2feecdf5be0910d37f07c2aad4b5ecc1b323b2d99896e5be'
  - '0x0ffb2d266dfc216f9ce5a22ce67cfdcb75b1b83a62afb3101aa94537eda4844f'
  says: a signature of another key is refused
  reverts: true
  for:
  - what
- id: badstub
  call: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFfFFF393308Dea96E9E19EAeE5847aB608CC945'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x1dd9ce490e5db3ee2feecdf5be0910d37f07c2aad4b5ecc1b323b2d99896e5be'
  - '0x0ffb2d266dfc216f9ce5a22ce67cfdcb75b1b83a62afb3101aa94537eda4844f'
  says: the same wrong signature is still refused when the owner's account has code that returns the ERC-1271 magic
    value
  reverts: true
  override:
    '0xafffff393308dea96e9e19eaee5847ab608cc945':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xAFfFFF393308Dea96E9E19EAeE5847aB608CC945'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x0a60f6438d56a0d829b560e008f33df511e05727'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0a60f643, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ecrecover result equal to the owner,
    approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); good runs, bad and badstub revert with an ERC-1271 stub at the owner, approve works, totalSupply 0."
  claims: "fe80e30559a7edd97dadef71ae4b166808900be016f535199b9fe14f70bd905a"
related: []
---

## What happens

permit sets an allowance when the signature recovers to the owner's address. It never asks the owner's account: a wrong signature still reverts when the owner has code that answers ERC-1271. The holder's own approve works. No one holds the token yet: the total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x0a60f6438d56a0d829b560e008f33df511e05727#code) accepts a signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

permitsrc shows the signature is accepted only when ecrecover returns the owner. good passes for a valid signature of a throwaway key, so the path runs. bad and badstub show a wrong signature reverts with and without an ERC-1271 stub at the owner, so the account is not asked. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts although the owner's code returns the ERC-1271 magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
