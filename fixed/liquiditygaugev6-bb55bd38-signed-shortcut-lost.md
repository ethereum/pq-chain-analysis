---
id: liquiditygaugev6-bb55bd38-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit path ends for such holders while the holder's own approve call still returns true.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xbb55bd38931de134e4c4cd745ccb6a7eac073c10#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly, not permit, once an account moves to real code.
evidence_level: source
checks:
- id: supply
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: is_killed()(bool)
  is: false
  says: the killed flag is false
  for:
  - what
- id: permit-def
  source: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function declaration
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7879BD51df9858982F8C93284F51B3B8c05F7E84'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 99999999999
  - 27
  - '0xa3dede90b7274741a1451e79f7297df25746312e7dcd7e1517f56db571cf59d6'
  - '0x41dac29e67743b7a764ec75b8f0bda391f29c2fe07ee5d9b160d4791f5619799'
  says: a permit signed by the owner's key for the owner is accepted
  is: true
  for:
  - what
- id: wrong-owner
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000cafe'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 99999999999
  - 27
  - '0xa3dede90b7274741a1451e79f7297df25746312e7dcd7e1517f56db571cf59d6'
  - '0x41dac29e67743b7a764ec75b8f0bda391f29c2fe07ee5d9b160d4791f5619799'
  says: the same signature for a different owner is refused
  reverts: true
  for:
  - what
- id: wrong-code
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000cafe'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 99999999999
  - 27
  - '0xa3dede90b7274741a1451e79f7297df25746312e7dcd7e1517f56db571cf59d6'
  - '0x41dac29e67743b7a764ec75b8f0bda391f29c2fe07ee5d9b160d4791f5619799'
  says: the same call with code that answers the ERC-1271 magic value at the owner address is refused too
  reverts: true
  override:
    '0x000000000000000000000000000000000000cafe':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xbb55bd38931de134e4c4cd745ccb6a7eac073c10'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1000
  from: '0x000000000000000000000000000000000000cafe'
  is: true
  says: the holder's own approve call returns true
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
- who: r-0xbb55bd38, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); owner-key permit passes, wrong-owner and ERC-1271-code owner both revert, approve returns true; killed false."
  claims: "912816612cd8f7a5eb82342aa923fd49502bf56c32d1574de518ffc234010f5d"
related: []
---

## What happens

Total supply reads 0 and the killed flag reads false. permit accepts an ECDSA signature only if the recovered address equals the owner. A holder whose account takes real code can no longer sign one, while the holder's own approve call still returns true.

## Evidence

- [permit](https://etherscan.io/address/0xbb55bd38931de134e4c4cd745ccb6a7eac073c10#code) compares the address recovered by ecrecover with the owner.

## Reviewer notes

### Mechanism

ecrec compares the recovered address with the owner. valid shows a signature by the owner's key passes; wrong-owner shows the same signature fails for another owner. wrong-code and wrong-owner are the same call, one with ERC-1271-answering code at the owner address: both refuse. approve shows the direct call returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: wrong-code is refused exactly as wrong-owner is, though the owner address holds code that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
