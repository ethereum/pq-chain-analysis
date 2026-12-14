---
id: liquiditygaugev6-6bff8d4e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve before moving the account to real code, since permit needs a signature recovered
  to the owner.
evidence_level: source
checks:
- id: rec
  source: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that ecrecover returns as the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000bb'
  - 5
  - 99999999999
  - 28
  - '0x383161246be2102c3006a7b6adc16fad9a5118fe02968edb440bee5d76476a87'
  - '0x1dffb9fad103404decede5a97c6fada032f243670e2bfa2c8cf4ccbc28a7e71d'
  is: 'true'
  says: a valid signature from an account without code is accepted
  for:
  - what
- id: plain
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000bb'
  - 5
  - 99999999999
  - 28
  - '0x383161246be2102c3006a7b6adc16fad9a5118fe02968edb440bee5d76476a87'
  - '0x1dffb9fad103404decede5a97c6fada032f243670e2bfa2c8cf4ccbc28a7e71d'
  reverts: true
  says: the same signature for another owner without code is refused
  for:
  - notes
- id: stubbad
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000bb'
  - 5
  - 99999999999
  - 28
  - '0x383161246be2102c3006a7b6adc16fad9a5118fe02968edb440bee5d76476a87'
  - '0x1dffb9fad103404decede5a97c6fada032f243670e2bfa2c8cf4ccbc28a7e71d'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same refusal when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 5
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: 'true'
  says: the holder's direct approve works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a'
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
- who: r-0x6bff8d4e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: author''s stubbad check is vacuous (signature is for another owner, reverts with or without the
    stub); what-1 rests on source line 573, not on it'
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); a code-owner with ERC-1271 stub is still refused; valid signature accepted; direct approve works; supply 0, killed false."
  claims: "130dee804236fc60b790be3ab0555e93723bcc98fa9ac51aa918e118be240853"
related: []
---

## What happens

Permit approves a spender when ecrecover returns the owner; it asks no ERC-1271 contract. A holder whose account takes real code can no longer sign a permit; approve still works from that holder. The path is live: a valid signature is accepted. Total supply is 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x6bff8d4eed28951150f3db69c8d170e90fe5fe8a#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

rec shows the owner compared with the ecrecover result. valid shows a valid signature accepted for an account without code; stubbad shows the same bad signature refused with and without ERC-1271-answering code at the owner (plain is the run without it). approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stubbad and plain give the same refusal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
