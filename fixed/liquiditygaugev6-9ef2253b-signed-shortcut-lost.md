---
id: liquiditygaugev6-9ef2253b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit breaks only if a holder moves its account to real code; approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct call instead of a signed permit before moving the account to real code.
evidence_level: source
checks:
- id: permit-plain
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x00000000000000000000000000000000000000a5'
  - 1
  - 4102444800
  - 28
  - '0xa3258aba10190298fb89af0a84a9b57744a5e06231d11e30480537fe5d1846e4'
  - '0x6ffe1f63e93b4ef95761f0a99e6fefff6a7ad4d3b18fff8501aaee9509bdde74'
  is: true
  says: permit accepts the owner's valid signature for an account without code
  for:
  - notes
- id: permit-code
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x00000000000000000000000000000000000000a5'
  - 1
  - 4102444800
  - 28
  - '0xa3258aba10190298fb89af0a84a9b57744a5e06231d11e30480537fe5d1846e4'
  - '0x6ffe1f63e93b4ef95761f0a99e6fefff6a7ad4d3b18fff8501aaee9509bdde74'
  is: true
  says: with the owner's address given ERC-1271-answering code, permit still accepts the owner's valid signature
    today
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: permit-1271-bad
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x00000000000000000000000000000000000000a5'
  - 1
  - 4102444800
  - 27
  - '0x3ea729792f3629c126e200148f2d7baaec8c451073c7ccac7be22a9dc9a1a4fd'
  - '0x768a5907bff9c37b58ca218e5ec94893fde7f2fb7e3f7e7178d576d228035349'
  says: 'with ERC-1271-answering code at the owner, a signature by another key is refused: permit does not ask the
    owner'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - what
- id: permit-nocode-bad
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x00000000000000000000000000000000000000a5'
  - 1
  - 4102444800
  - 27
  - '0x3ea729792f3629c126e200148f2d7baaec8c451073c7ccac7be22a9dc9a1a4fd'
  - '0x768a5907bff9c37b58ca218e5ec94893fde7f2fb7e3f7e7178d576d228035349'
  says: the same bad signature is refused without that code
  reverts: true
  for:
  - notes
- id: approve
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a5'
  - 1
  from: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: true
  says: the owner's own approve call succeeds
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the allowance
  for:
  - notes
- id: supply
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: name
  call: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  fn: name()(string)
  is: Curve.fi cvcrvUSD Gauge Deposit
  says: the token name reads this
  for:
  - notes
- id: cname
  source: '0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source titles the contract LiquidityGaugeV6
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9ef2253b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence_level: header says Code verified and claims rest on source lines 573/514, so evidence
    level should be source, not bytecode (the card was edited after this answer)'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections. The first refuter objected to the evidence
    level (bytecode while the code is verified); the author corrected it and resubmitted.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); permit-1271-bad shows 1271 code is not asked; approve works; supply 0 and is_killed false are read."
  claims: "fe145d4113b3476ea6791f9a24e2ecbe33964dfc4177bba04350258d5b9dce96"
related: []
---

## What happens

The token's permit accepts a signature only if ecrecover returns the owner; it never asks the owner's own code. A holder whose account takes real code can no longer permit, but a direct approve still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x9ef2253b60337cccec1674e3cdbbcbb44148cfdd#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

recover shows permit's only signature check; permit-code and permit-1271-bad differ only in the signature; approve is the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-nocode-bad: the refusal of the bad signature does not depend on code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
