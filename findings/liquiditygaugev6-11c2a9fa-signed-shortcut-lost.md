---
id: liquiditygaugev6-11c2a9fa-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the signed path; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x11c2a9fac65809c527bcb04fb7ec52080f053dc0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly instead of permit before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA recovery equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: okperm
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '27'
  - '0xd62ac79db68c8b7cef73a5e40a09a7c6ea4fd9287daf90e562c00133fd0a2fb7'
  - '0x4cc2b7be956172ab7ef196e44f8c7a31e42f289b2ca50326e43cd8db8b5a7cac'
  is: 'true'
  says: permit runs and returns true for a valid owner signature
  for:
  - justification
- id: stub
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, permit still reverts on a bad signature
  for:
  - justification
  - what
- id: nostub
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without code at the owner also reverts
  for:
  - what
- id: approvecall
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x5555555555555555555555555555555555555555'
  is: 'true'
  says: approve returns true from a caller
  for:
  - action
  - what
- id: killed
  call: '0x11c2a9fac65809c527bcb04fb7ec52080f053dc0'
  fn: is_killed()(bool)
  is: 'true'
  says: the is_killed flag is true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x11c2a9fa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''No one holds gauge tokens yet'' implies a live gauge; is_killed() is true at the block,
    so the card should say the gauge is killed (rate 0) (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; total supply is 0 and the killed flag is read; a reviewer rejected the first card (an unbacked claim
    about what deposit checks) and the author narrowed it to supply and the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecr (LiquidityGaugeV6.vy:573) shows permit needs ecrecover == owner; approve (line 527) needs no signature; stub/nostub revert alike; supply 0 and is_killed true state the state."
  claims: "2830975bfce556bb096960759a808d61cf1863a5806af3de0d49e8f3f6359290"
related: []
---

## What happens

permit accepts a signature only if ECDSA recovers the owner; the owner's code is never asked. A holder whose account takes real code loses permit; approve still works. Total supply is 0 and no one holds a balance at the block; the gauge's killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x11c2a9fac65809c527bcb04fb7ec52080f053dc0#code) requires the ECDSA recovery to equal the owner.
- [approve](https://etherscan.io/address/0x11c2a9fac65809c527bcb04fb7ec52080f053dc0#code) sets the allowance from the caller with no signature.

## Reviewer notes

### Mechanism

ecr shows permit compares the ECDSA recovery to the owner. okperm shows a valid owner signature is accepted; stub and nostub show a stub owner answering the ERC-1271 magic value changes nothing. approve shows the direct path needs no signature, approvecall runs it. supply and killed give the state: total supply is 0 and the killed flag value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub and nostub revert alike, so the owner's code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
