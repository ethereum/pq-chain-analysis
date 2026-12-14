---
id: liquiditygaugev6-5da1d3f5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve by a direct call instead of permit before moving your account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller without a signature
  for:
  - action
- id: live
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '27'
  - '0x2b30eaf46913fc8954af688153258a9361ad24227e1bc3b41898050a8e2647a2'
  - '0x75700a99bcdaecaeb3dec5abc086ccffa204492f7ad31c3476afa186c61e80ad'
  is: 'true'
  says: permit accepts a valid signature of an owner whose account has no code
  for:
  - what
- id: livestub
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '27'
  - '0x2b30eaf46913fc8954af688153258a9361ad24227e1bc3b41898050a8e2647a2'
  - '0x75700a99bcdaecaeb3dec5abc086ccffa204492f7ad31c3476afa186c61e80ad'
  is: 'true'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same valid signature is accepted when the owner's account has code that answers the ERC-1271 magic value
  for:
  - notes
- id: bad
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: a signature that does not recover to the owner is refused
  for:
  - notes
- id: badstub
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'with ERC-1271-answering code at the owner the same wrong signature is still refused: the owner is never
    asked'
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: the holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9'
  fn: is_killed()(bool)
  args: []
  is: 'false'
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
- who: r-0x5da1d3f5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); badstub with 1271 code at owner still reverts; approve direct works; supply 0, killed false read."
  claims: "c9d49f7571cb566719bad115c5fe4f67c1943a22ef40f3f482e458318e4b231f"
related: []
---

## What happens

permit lets a holder approve a spender by signature, accepted only when ecrecover returns the owner. An owner with ERC-1271 code is never asked, so a holder whose account takes real code loses permit; approve by a direct call still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x5da1d3f5b16baeb93a63cd5c9ab3346164a385d9#code) approves only when ecrecover returns the owner, with no other signature check.

## Reviewer notes

### Mechanism

ecr shows permit's only signature check is ecrecover against the owner. live and livestub show a valid signature passes with or without code at the owner today; bad and badstub show a wrong signature is refused either way, so code at the owner is never asked. appr and direct show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: badstub shows ERC-1271-answering code at the owner changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
