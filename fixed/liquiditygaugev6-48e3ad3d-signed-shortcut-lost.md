---
id: liquiditygaugev6-48e3ad3d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for such holders while approve still works; total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve instead of permit before moving their account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid-sig
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5c957be5246ed6cd8bc269e081349749ad0c5058'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x954cf25f75ccaa57186085e47d66c23aed71590ba2078827c5e772c8ba7d35b2'
  - '0x483dc84ce18cf5e1ca97b1f90c9bcb5deb92a5a87ec2dd257edf46c2de132fc9'
  says: a valid signature by a key with no code makes permit return true
  is: true
  for:
  - notes
- id: stub-bad
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5c957be5246ed6cd8bc269e081349749ad0c5058'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x954cf25f75ccaa57186085e47d66c23aed71590ba2078827c5e772c8ba7d35b2'
  - '0x483dc84ce18cf5e1ca97b1f90c9bcb5deb92a5a87ec2dd257edf46c2de132fc9'
  says: with a stub answering the ERC-1271 magic value at the owner, a signature recovering to another address still
    reverts
  reverts: true
  override:
    '0x5c957be5246ed6cd8bc269e081349749ad0c5058':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: plain-bad
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5c957be5246ed6cd8bc269e081349749ad0c5058'
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x954cf25f75ccaa57186085e47d66c23aed71590ba2078827c5e772c8ba7d35b2'
  - '0x483dc84ce18cf5e1ca97b1f90c9bcb5deb92a5a87ec2dd257edf46c2de132fc9'
  says: the same call without the stub also reverts
  reverts: true
  for:
  - what
- id: approve
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 1000
  from: '0x5c957be5246ed6cd8bc269e081349749ad0c5058'
  is: true
  says: approve from the holder returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - evidence-2
  - justification
  - what
- id: killed
  call: '0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b'
  fn: is_killed()(bool)
  is: false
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
- who: r-0x48e3ad3d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature test is ecrecover == _owner (LiquidityGaugeV6.vy:573); stub-bad vs plain-bad differ only by the ERC-1271 stub and both revert; approve works; supply 0, killed false."
  claims: "27e9ea0f64e610c74b3871d3e6c1ddc25c81dd042e09e23949013aba3fb64841"
related: []
---

## What happens

permit accepts a signature only when ECDSA recovery returns the owner's address. An owner with code that answers the ERC-1271 magic value changes nothing; approve from the holder works. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b#code) compares the recovered address with the owner.
- [Total supply](https://etherscan.io/address/0x48e3ad3dd00f48b97e4846591b27832b26e3bb4b#readContract) is 0 at the block.

## Reviewer notes

### Mechanism

ecrec shows the comparison; valid-sig shows permit runs for a valid signature; stub-bad and plain-bad are the same call with and without a stub at the owner, and both revert; approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub-bad against plain-bad: an owner with code answering the magic value does not change the result.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
