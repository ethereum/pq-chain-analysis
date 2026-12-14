---
id: liquiditygaugev6-54693db0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for a holder whose account takes real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x54693db0c8015c7cda2186e5005da99714ce57ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with the direct approve call, not a signed permit, once the account has moved to real code.
evidence_level: source
checks:
- id: recover
  source: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf05E5B34c44E07795A67D3554c38b752388D9186'
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x3a4baffab415dd12cf6171c545357043781d8bc4a5eefa0ec07d2d6dc632cbf6'
  - '0x2871eb1c3ccab99fd721c043b0278e3fe1259440da370f3896735c656e80eb60'
  says: a signature by the owner's key is accepted by permit
  is: true
  for:
  - justification
  - what
- id: stub
  call: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x3a4baffab415dd12cf6171c545357043781d8bc4a5eefa0ec07d2d6dc632cbf6'
  - '0x2871eb1c3ccab99fd721c043b0278e3fe1259440da370f3896735c656e80eb60'
  says: the same signature for an owner whose code returns the ERC-1271 magic value reverts
  reverts: true
  override:
    '0x00000000000000000000000000000000000000b2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  from: '0x00000000000000000000000000000000000000b2'
  is: true
  override:
    '0x00000000000000000000000000000000000000b2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the direct approve works from the account that has that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x54693db0c8015c7cda2186e5005da99714ce57ff'
  fn: is_killed()(bool)
  is: false
  says: the killed flag is false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x54693db0, the row's refuter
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
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); valid accepts, stub (owner with magic-value code) reverts, direct approve works; supply 0 and killed false state live path."
  claims: "6112a30cc967aeb6a30cb087b054b109d0dc893613a497c54dde9968f6bd638a"
related: []
---

## What happens

Permit sets an allowance if ecrecover returns the owner. An owner that answers the ERC-1271 magic value is not asked: a holder whose account takes real code loses permit, not approve. Total supply is 0 and no one holds a balance; the killed flag reads false and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x54693db0c8015c7cda2186e5005da99714ce57ff#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

recover shows permit compares the ecrecover result with the owner. valid shows a throwaway key's signature is accepted. stub shows an owner with code that returns the ERC-1271 magic value is refused with the same signature. direct shows approve works from that same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stub shows none is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
