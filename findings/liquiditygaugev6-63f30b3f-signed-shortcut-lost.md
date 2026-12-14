---
id: liquiditygaugev6-63f30b3f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the permit signature; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x63f30b3f61e9f123a0051b183bb7489eb537e131#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature before moving the account to real
  code.
evidence_level: source
checks:
- id: ecr
  source: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - what
- id: nosel
  selector: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: stuboff
  call: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7777777777777777777777777777777777777777'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: permit reverts for a made-up signature
  for:
  - justification
  - what
- id: stubon
  call: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7777777777777777777777777777777777777777'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same permit still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: appr
  call: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve succeeds from an account with that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x63f30b3f61e9f123a0051b183bb7489eb537e131'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x63f30b3f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; approve (line 527) needs no signature; supply 0 and is_killed true read."
  claims: "c0f55fdafded94e01b9ff6ac05a1f5e0a46be5b39d13200af29b89f7eaceee86"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner. An owner whose account takes real code can no longer sign a permit; a direct approve call still works. Total supply is 0 at the block, so no one holds a balance; the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x63f30b3f61e9f123a0051b183bb7489eb537e131#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

ecr shows the recovery compared with the owner; nosel shows no ERC-1271 selector in the code; stuboff and stubon are the same permit call without and with ERC-1271-answering code at the owner, both revert; appr and apprsrc show the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: nosel, stubon.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
