---
id: liquiditygaugev6-4b7edc22-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the holder before the account takes real code.
evidence_level: source
checks:
- id: sup
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: nm
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: name()(string)
  args: []
  is: Curve.fi punk30wstE Gauge Deposit
  says: the contract's name() is this string
  for:
  - notes
- id: src
  source: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that ecrecover recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: dl
  source: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit has a deadline guard
  for:
  - notes
- id: ok
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  - '2000000000'
  - '27'
  - '0xee4322a2469c8249e344dfc113af57b82065389bd860e928b02af5cae31233f0'
  - '0x02b2144163f3ddd5481f79d38841a48fa30d710fb8945ce55d27ded4645ed842'
  says: a permit signed by a throwaway key is accepted for its owner
  is: 'true'
  for:
  - evidence-1
- id: bad
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x000000000000000000000000000000000000dEaD'
  - '6'
  - '2000000000'
  - '27'
  - '0xee4322a2469c8249e344dfc113af57b82065389bd860e928b02af5cae31233f0'
  - '0x02b2144163f3ddd5481f79d38841a48fa30d710fb8945ce55d27ded4645ed842'
  says: the same call with a changed value, which the signature does not cover, reverts
  reverts: true
  for:
  - evidence-1
- id: stub
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x000000000000000000000000000000000000dEaD'
  - '6'
  - '2000000000'
  - '27'
  - '0xee4322a2469c8249e344dfc113af57b82065389bd860e928b02af5cae31233f0'
  - '0x02b2144163f3ddd5481f79d38841a48fa30d710fb8945ce55d27ded4645ed842'
  says: the same changed-value call reverts when the owner has code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: okstub
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  - '2000000000'
  - '27'
  - '0xee4322a2469c8249e344dfc113af57b82065389bd860e928b02af5cae31233f0'
  - '0x02b2144163f3ddd5481f79d38841a48fa30d710fb8945ce55d27ded4645ed842'
  says: the validly signed call is accepted when the owner has that same code
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  for:
  - what
- id: appr
  call: '0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: the holder's direct approve call succeeds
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
- who: r-0x4b7edc22, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature test is assert ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub/okstub show no ERC-1271 branch; supply 0 and killed false read; appr shows direct approve works."
  claims: "96455095e65f1d4af84cfc55c8bbd789a3cfe7ec598c50cbd93d8bc4d7f516fd"
related: []
---

## What happens

Total supply is 0 and no one holds a balance at the block; the killed flag reads false. Permit accepts a signature only if ecrecover returns the owner, with no ERC-1271 call for owners with code. A holder's own approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x4b7edc22ebbbf5532aab5d5744ff8ffc8f8e032f#code) requires that ecrecover returns the owner.

## Reviewer notes

### Mechanism

src shows the only signature test in permit. ok and bad show it runs for a valid signature and rejects a changed one; stub shows an owner with ERC-1271-answering code is not asked; appr shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub reverts where okstub passes only for the signed value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
