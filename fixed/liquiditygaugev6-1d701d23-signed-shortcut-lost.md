---
id: liquiditygaugev6-1d701d23-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: ec
  source: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit passes only when the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ok
  call: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 27
  - '0xda72b3c5b9ccf458c76c276625115ec5826ff35e5173b0f6de04ba5a132a642b'
  - '0x0dc52ac10091507dbff715da9c5f6728a8ffc5974fe321cc403e41bd92585e13'
  is: true
  says: a valid signature by the owner's key makes permit return true
  for:
  - notes
- id: stub
  call: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 27
  - '0xda72b3c5b9ccf458c76c276625115ec5826ff35e5173b0f6de04ba5a132a642b'
  - '0x0dc52ac10091507dbff715da9c5f6728a8ffc5974fe321cc403e41bd92585e13'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with an owner account whose code answers the ERC-1271 magic value, permit still reverts
  for:
  - what
- id: approve
  call: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: the holder's direct approve returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae'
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
- who: r-0x1d701d23, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: LiquidityGaugeV6.vy:573 asserts ecrecover(...) == _owner with no ERC-1271 branch; stub with magic-value owner reverts; approve works; supply 0 and is_killed false state the path."
  claims: "432d3afbd066af71033f362fa8fa606ccb67dcb419f4166366ee7d5925a513be"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner address, and it never asks the owner account. A holder whose account takes real code can no longer use permit, but approve still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x1d701d23ce74d5b721d24d668a79c44db2d5a0ae#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

ec shows the permit check is ecrecover compared with the owner argument. ok shows a valid owner signature passes; stub shows that when the owner argument is an account whose code answers the magic value, the same call still reverts. approve shows the direct path works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub, the same signature with an owner whose code answers the magic value, still reverts, so the owner account is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
