---
id: liquiditygaugev6-a257b28b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa257b28b00511724ac1a64be3c2e6fffc2522574#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: title
  source: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: permit-fn
  selector: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: recover
  source: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit also requires a non-expired deadline and a non-zero owner
  for:
  - what
- id: approve-body
  source: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve acts for the caller and takes no signature
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0xd4064732ecd563a9b2a21c0591ff2f52b246421f39decad4cb7e947e030a1f92'
  - '0x470d230926a1f077bb231ca920dbdba22faf6b40378c413571e12025ca3aa50f'
  is: true
  says: permit succeeds for a valid signature of the owner (a throwaway key, nonce 0)
  for:
  - what
- id: wrong-owner
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0xd4064732ecd563a9b2a21c0591ff2f52b246421f39decad4cb7e947e030a1f92'
  - '0x470d230926a1f077bb231ca920dbdba22faf6b40378c413571e12025ca3aa50f'
  reverts: true
  says: the same signature with another owner argument reverts
  for:
  - notes
- id: wrong-owner-stub
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0xd4064732ecd563a9b2a21c0591ff2f52b246421f39decad4cb7e947e030a1f92'
  - '0x470d230926a1f077bb231ca920dbdba22faf6b40378c413571e12025ca3aa50f'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same call reverts when that owner holds code that answers the ERC-1271 magic value: permit does not
    ask it'
  for:
  - what
- id: direct
  call: '0xa257b28b00511724ac1a64be3c2e6fffc2522574'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a direct approve call from the holder succeeds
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
- who: r-0xa257b28b, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573), no 1271 selector, direct approve works; supply 0 and is_killed false read as the path state"
  claims: "1bec78b938fdd981d6cc72c09f6e1c1d5a17c991f885aa4faf11aa4dada7e9b1"
related: []
---

## What happens

A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. Total supply is 0; the killed flag reads false. Permit needs the ecrecover result to equal the owner, so a holder whose account takes real code can no longer use it.

## Evidence

- [permit](https://etherscan.io/address/0xa257b28b00511724ac1a64be3c2e6fffc2522574#code) requires the ecrecover result to equal the owner and holds no ERC-1271 selector; approve takes no signature.

## Reviewer notes

### Mechanism

recover shows permit's signature check is ecrecover equal to the owner argument; guards shows the other two requires; no-1271 and no-1271-legacy show no isValidSignature selector in the code; wrong-owner-stub shows an owner holding code that answers the magic value is not asked. valid shows permit runs for a valid signature; direct shows approve from the holder succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no-1271, no-1271-legacy and wrong-owner-stub show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
