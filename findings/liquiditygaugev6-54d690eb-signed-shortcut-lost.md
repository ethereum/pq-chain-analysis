---
id: liquiditygaugev6-54d690eb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x54d690eb69cda492d481a8d363afbe7db9cf2289#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders directly before moving their account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: permitdecl
  source: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function declaration
  for:
  - what
- id: ecr
  source: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xFc90779b713f7968EA0692C800af72eF4Ec9aF9E'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '28'
  - '0x70d4b16a41637a1d6a77ad25b7199bbc7054210b9f8e31e0208feb1e0350986e'
  - '0x5e04afde7df0d82979afbcfe483ef6caca6c7a0b9ef2703fadf467c931d062c9'
  is: true
  says: a valid signature of a throwaway key is accepted
  for:
  - justification
- id: nostub
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xFc90779b713f7968EA0692C800af72eF4Ec9aF9E'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '27'
  - '0x70d4b16a41637a1d6a77ad25b7199bbc7054210b9f8e31e0208feb1e0350986e'
  - '0x5e04afde7df0d82979afbcfe483ef6caca6c7a0b9ef2703fadf467c931d062c9'
  reverts: true
  says: the same call with the other v is refused
  for:
  - notes
- id: stubbad
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xFc90779b713f7968EA0692C800af72eF4Ec9aF9E'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '27'
  - '0x70d4b16a41637a1d6a77ad25b7199bbc7054210b9f8e31e0208feb1e0350986e'
  - '0x5e04afde7df0d82979afbcfe483ef6caca6c7a0b9ef2703fadf467c931d062c9'
  override:
    '0xfc90779b713f7968ea0692c800af72ef4ec9af9e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x54d690eb69cda492d481a8d363afbe7db9cf2289'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0xFc90779b713f7968EA0692C800af72eF4Ec9aF9E'
  override:
    '0xfc90779b713f7968ea0692c800af72ef4ec9af9e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an owner that has that code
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
- who: r-0x54d690eb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stubbad reverts with ERC-1271 code, approve works, supply 0 and killed false read."
  claims: "c7fb033b2b376ada0c11eca763d8f3f0843ec44cd8a92a539dd39f0153de50e7"
related: []
---

## What happens

permit approves a spender from the owner's signature, recovered with ecrecover only. A holder whose account takes real code can no longer use it; approve still works. Total supply is 0 and the killed flag reads false: dormant.

## Evidence

- [permit](https://etherscan.io/address/0x54d690eb69cda492d481a8d363afbe7db9cf2289#code) accepts the owner only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

permitdecl and ecr show permit compares the ecrecover result with the owner. permit shows a valid signature from a throwaway key is accepted; stubbad shows a bad signature is refused for an owner given code that answers ERC-1271, as nostub does without code. approve shows the direct path works from that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: stubbad refuses a bad signature for an owner whose code answers the magic value, same as nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
