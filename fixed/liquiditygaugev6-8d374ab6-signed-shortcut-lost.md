---
id: liquiditygaugev6-8d374ab6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8d374ab634a5a5396fce288d50cbe394a2018812#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: onchain
checks:
- id: permit-src
  source: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 575
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller directly
  for:
  - action
  - justification
- id: ok
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '27'
  - '0x1fc498a7963d85ce4b2379600b6d5060593f1f3f0c7f49220341e4753cdcf99b'
  - '0x6c13514ad4545e57f67e825dc2c448eab93a1027888012bf71d45360686b18c4'
  is: true
  says: a valid signature of a throwaway owner is accepted
  for:
  - justification
- id: bad
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '6'
  - '99999999999'
  - '27'
  - '0x1fc498a7963d85ce4b2379600b6d5060593f1f3f0c7f49220341e4753cdcf99b'
  - '0x6c13514ad4545e57f67e825dc2c448eab93a1027888012bf71d45360686b18c4'
  reverts: true
  says: a signature for another value reverts
  for:
  - justification
  - what
- id: bad-stub
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '6'
  - '99999999999'
  - '27'
  - '0x1fc498a7963d85ce4b2379600b6d5060593f1f3f0c7f49220341e4753cdcf99b'
  - '0x6c13514ad4545e57f67e825dc2c448eab93a1027888012bf71d45360686b18c4'
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve-ok
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x8d374ab634a5a5396fce288d50cbe394a2018812'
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
- who: r-0x8d374ab6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...)==_owner (LiquidityGaugeV6.vy:534-575, no 1271 branch); bad-stub reverts with magic-value code; approve-ok works; supply 0, killed false read."
  claims: "bfce914d57d96b079a5e0393592feaff2babc762032d99292fe531029f577d9d"
related: []
---

## What happens

Permit accepts an owner's signature only if it recovers to that owner; an owner address that holds code is not asked. The direct approve still works. Total supply is 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x8d374ab634a5a5396fce288d50cbe394a2018812#code) compares the recovered signer with the owner.

## Reviewer notes

### Mechanism

permit-src shows the only signature check is the recovery compared with the owner. ok: a valid signature from a throwaway owner is accepted. bad and bad-stub: the same wrong-value call reverts with and without code answering the ERC-1271 magic value at the owner. approve-ok: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: bad-stub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
