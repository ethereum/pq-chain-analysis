---
id: liquiditygaugev6-a1bd666b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly instead of signing a permit before moving your account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is an ECDSA recovery compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a function of the holder's own call
  for:
  - action
  - justification
- id: name-src
  source: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source titles the contract LiquidityGaugeV6
  for:
  - name
- id: good
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 99999999999
  - 28
  - '0xd412a11a7c5c5b34bb8c0c1347db24a06c51c15003138b52c8177ab3159b13f4'
  - '0x03394a09aa9c49cc75922101d7ae1ee12e10752939441cd8021643fa77295266'
  is: true
  says: a permit signed by the owner's key is accepted
  for:
  - what
- id: bad-nostub
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 99999999999
  - 28
  - '0x2553d139c9c5bb112205a413f493ccb3c3e5a2baeea5215308c76262a2159d8c'
  - '0x5daa15752a21118c7585f3175807b0de52ca238005262d0d570869b5e07e14f3'
  reverts: true
  says: a permit with another key's signature reverts
  for:
  - what
- id: bad-stub
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 99999999999
  - 28
  - '0x2553d139c9c5bb112205a413f493ccb3c3e5a2baeea5215308c76262a2159d8c'
  - '0x5daa15752a21118c7585f3175807b0de52ca238005262d0d570869b5e07e14f3'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the owner's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d'
  fn: is_killed()(bool)
  args: []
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
- who: r-0xa1bd666b, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit ends in assert ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573); bad-stub reverts like bad-nostub; owner's approve works; supply 0, killed false, good permit accepted."
  claims: "07e88aab7a2de726527a35b5690417b6e902f2b68d8079afc57c40c8047b5770"
related: []
---

## What happens

The gauge's permit accepts a signature only when ECDSA recovery returns the owner. An owner whose account takes real code is no longer recovered, so permit fails for it; approve by the owner still works. Total supply is 0, the killed flag reads false, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xa1bd666be078a5ea2c80672f8e7b8abe5a129d3d#code) compares the ECDSA-recovered address with the owner and asks no one else.

## Reviewer notes

### Mechanism

recover: permit ends in an ECDSA recovery compared with the owner. bad-nostub and bad-stub are the same call with a wrong-key signature, without and with ERC-1271-answering code at the owner; both revert, so the code at the owner is never asked. good shows a valid signature passes; approve-ok shows the owner's direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: bad-stub reverts with a stub that answers the magic value, same as bad-nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
