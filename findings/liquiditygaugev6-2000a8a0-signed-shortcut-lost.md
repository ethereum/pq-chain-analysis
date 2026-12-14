---
id: liquiditygaugev6-2000a8a0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA recovery; the holder can still approve directly, so only the signed
  shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2000a8a073c8f267467ffd118c211753c47a0e35#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's account instead of a permit signature before moving that account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: is_killed()(bool)
  is: false
  says: the killed flag is false
  for:
  - what
- id: ecr
  source: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature test is the ECDSA recovery equal to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x57388dd4f0194e4b63e9237319855c4af89eb9661f3f947b09e05fb563ef13a6'
  - '0x32c63a8d4fed3f9a1aa4e09536d7e52a354e151891696b4eeb02596219b99c9c'
  says: a valid signature from a throwaway key makes permit return true
  is: true
  for:
  - justification
  - what
- id: stub
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 27
  - '0x57388dd4f0194e4b63e9237319855c4af89eb9661f3f947b09e05fb563ef13a6'
  - '0x32c63a8d4fed3f9a1aa4e09536d7e52a354e151891696b4eeb02596219b99c9c'
  says: with ERC-1271-answering code at the owner, an invalid signature still reverts
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: nostub
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 27
  - '0x57388dd4f0194e4b63e9237319855c4af89eb9661f3f947b09e05fb563ef13a6'
  - '0x32c63a8d4fed3f9a1aa4e09536d7e52a354e151891696b4eeb02596219b99c9c'
  says: without that code, the same invalid signature reverts
  reverts: true
  for:
  - notes
- id: approve
  call: '0x2000a8a073c8f267467ffd118c211753c47a0e35'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the holder can approve directly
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
- who: r-0x2000a8a0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) sets allowance only if ecrecover equals owner; stub/nostub show no ERC-1271 branch; approve works; supply 0 and killed false state the path is live."
  claims: "decb99f71cae9a78aa5b01fc3c6c6eace0e807fee92a31c930b1c04b27b0d2c0"
related: []
---

## What happens

Total supply is 0 and no one holds a balance at the block; the killed flag reads false. Permit sets an allowance only when the recovered signer equals the owner, with no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x2000a8a073c8f267467ffd118c211753c47a0e35#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecr shows permit's only signature test is the ECDSA recovery equal to the owner. valid shows a valid signature from a throwaway key passes at the block. stub shows an invalid signature still reverts when the owner has code that answers the ERC-1271 magic value, as it does without that code (nostub). approve shows the direct path works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub and nostub both revert with an invalid signature, so owner code answering the magic value changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
