---
id: liquiditygaugev6-ae545112-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; the holder's own approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xae5451128e2096337b5a9419e6626cfc50c02978#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve from the holder's own account instead of signing a permit before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line
  for:
  - name
- id: rec
  source: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the code
  for:
  - what
- id: stub-bad
  call: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000c0de1'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 4102444800
  - 27
  - '0x2bcec0fa106957636b00bf5c83dc9450dcb9b872876a2ea7d0b497b25e56ad6e'
  - '0x21eb381a590b23023510db36f91b87e264077fefadf05721d24715b0a6dfe12a'
  reverts: true
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner holding code that answers the ERC-1271 magic value is refused on a bad signature
  for:
  - what
- id: permit-ok
  call: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 4102444800
  - 27
  - '0x2bcec0fa106957636b00bf5c83dc9450dcb9b872876a2ea7d0b497b25e56ad6e'
  - '0x21eb381a590b23023510db36f91b87e264077fefadf05721d24715b0a6dfe12a'
  is: true
  says: a valid signature of the owner is accepted
  for:
  - what
- id: supply
  call: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: approve-ok
  call: '0xae5451128e2096337b5a9419e6626cfc50c02978'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  from: '0x00000000000000000000000000000000000c0de1'
  is: true
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from an owner holding code needs no signature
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
- who: r-0xae545112, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stub-bad refused, permit-ok accepts, approve-ok needs no signature; live, no kill guard"
  claims: "e7394a7c880a0b22ca01ede0a6064e63a4fa46c8b7884bdd36f646d8234bd99f"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner, and has no ERC-1271 branch. A valid signature is accepted today, total supply reads 0 and the killed flag reads false. An owner's own approve call needs no signature.

## Evidence

- [permit](https://etherscan.io/address/0xae5451128e2096337b5a9419e6626cfc50c02978#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

rec: the permit function compares the ecrecover result with the owner. no1271 and stub-bad: no ERC-1271 selector in the code and an owner holding stub code that answers the magic value is still refused on a bad signature. permit-ok: a valid signature by a throwaway key passes. approve-ok: approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no1271 shows the selector absent and stub-bad shows a stub owner refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
