---
id: liquiditygaugev6-78bab0e7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own account to real code lose the permit signature; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x78bab0e7150890cd26f2de22cf631154886a8ff8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: onchain
checks:
- id: recover
  source: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is recovered and compared with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '4000000000'
  - '28'
  - '0x74ab56a915ca21418caa9a9218fe83a20840e16ca1c02424e40dd5e0202e9ada'
  - '0x12a8d2d163a4a618d2886a35c42b89cc13d414f03d04f4fee915ae1e45369cf0'
  is: 'true'
  says: a valid signature of the owner key is accepted
  for:
  - what
- id: stubbad
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '4000000000'
  - '28'
  - '0x74ab56a915ca21418caa9a9218fe83a20840e16ca1c02424e40dd5e0202e9ada'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with owner code that answers the ERC-1271 magic value, a bad signature is still refused
  for:
  - justification
  - what
- id: nostubbad
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '4000000000'
  - '28'
  - '0x74ab56a915ca21418caa9a9218fe83a20840e16ca1c02424e40dd5e0202e9ada'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: the same call without that code is refused too
  for:
  - what
- id: approve
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's direct approve works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x78bab0e7150890cd26f2de22cf631154886a8ff8'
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
- who: r-0x78bab0e7, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573) with no isValidSignature call; stubbad/nostubbad, valid, approve, supply 0 and killed false all read as stated."
  claims: "65894952c862fa3630d6135e314be5d9e890f019d96fe3cef4ed2718dcb8bce1"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner; an owner with ERC-1271 code is not asked. Total supply is 0 and the killed flag reads false; a valid signature is accepted. Approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x78bab0e7150890cd26f2de22cf631154886a8ff8#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

recover shows the signature check is ecrecover compared with the owner. valid accepts a signature of a throwaway key. stubbad and nostubbad show an owner whose code answers the magic value does not change a bad signature's result. approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed: read at the block in supply and killed; deadline: recover and valid use a far deadline.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
