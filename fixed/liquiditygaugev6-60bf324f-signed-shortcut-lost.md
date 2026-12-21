---
id: liquiditygaugev6-60bf324f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; the direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x60bf324fecc663d5674eb0b7aca8a3f15c83d667#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct call, not a signed permit, before moving the account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0, so no account holds a balance
  for:
  - what
- id: killed
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: live
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9980bCA3bdb37b265901f348De293933c5057B97'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - '28'
  - '0x62b7ec896aeddf3047cde26174a1b192d333351953696a7fd904655dded8d549'
  - '0x056fecdc9d84ff28d1a8a8f1a34fdb1b0b17ce48a026bab93030d19042a5b530'
  says: a permit signed by the owner's key is accepted and returns true
  is: 'true'
  for:
  - what
- id: bad
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9980bCA3bdb37b265901f348De293933c5057B97'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - '28'
  - '0x62b7ec896aeddf3047cde26174a1b192d333351953696a7fd904655dded8d549'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: the same permit with a wrong signature reverts
  reverts: true
  for:
  - what
- id: bad-stub
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9980bCA3bdb37b265901f348De293933c5057B97'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - '28'
  - '0x62b7ec896aeddf3047cde26174a1b192d333351953696a7fd904655dded8d549'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  says: the wrong-signature permit still reverts when the owner has code answering the ERC-1271 magic value
  reverts: true
  override:
    '0x9980bca3bdb37b265901f348de293933c5057b97':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: approve
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x9980bCA3bdb37b265901f348De293933c5057B97'
  is: 'true'
  says: the holder's own direct approve call succeeds
  for:
  - action
  - what
- id: approve-stub
  call: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x9980bCA3bdb37b265901f348De293933c5057B97'
  is: 'true'
  override:
    '0x9980bca3bdb37b265901f348de293933c5057b97':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the direct approve call also succeeds when the holder has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: ecr
  source: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit's only signature check compares the ecrecover result to the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitdef
  source: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - what
- id: approvedef
  source: '0x60bf324fecc663d5674eb0b7aca8a3f15c83d667'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: approve is the direct call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x60bf324f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is the ecrecover==_owner assert (LiquidityGaugeV6.vy:573); direct approve (514-527) works with and without owner code; supply 0, killed false were read."
  claims: "ff87b1125095db19446331abd7aabce34b214ab84a438f389042354c54c11533"
related: []
---

## What happens

A holder approves by a signed permit or a direct call. The permit takes a signature only if ecrecover returns the owner; owner code is not asked. A holder whose account takes real code loses the permit; approve still works. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x60bf324fecc663d5674eb0b7aca8a3f15c83d667#code) compares the ecrecover result to the owner and has no other signature check.

## Reviewer notes

### Mechanism

ecr shows the permit's signature check; bad and bad-stub are the same call with and without ERC-1271-answering code at the owner and both revert; live shows a valid signature passes; approve and approve-stub show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: bad-stub reverts with such code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
