---
id: contract-bb6c7b5e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit takes only an ECDSA signature; the holder's direct approve stays open, so only the signed
  shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb#code
  copies: 14
  family: 7df8b84e66153cfbc75abf21921d7fa7
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holder's account instead of a permit before moving
  that account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  fn: totalSupply()(uint256)
  is: '55568882434076149'
  says: total supply is not zero
  for:
  - what
- id: good
  call: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb35120316e16821e34edd058ab8b5bfd3af85f25b96b60ca1959d50405de3d905169fabcb0b8eff1ad905103978321ff48726be62844a50e892888ac84c4c2ab'
  is: 0x
  says: a permit signed by the owner's own key is accepted
  for:
  - evidence-1
  - what
- id: bad
  call: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb35120316e16821e34edd058ab8b5bfd3af85f25b96b60ca1959d50405de3d905169fabcb0b8eff1ad905103978321ff48726be62844a50e892888ac84c4c2ab'
  reverts_with: BAL#504
  says: the same signature for another owner is refused
  for:
  - justification
  - what
- id: stub
  call: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb35120316e16821e34edd058ab8b5bfd3af85f25b96b60ca1959d50405de3d905169fabcb0b8eff1ad905103978321ff48726be62844a50e892888ac84c4c2ab'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: BAL#504
  says: the same refusal when that owner holds code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a direct approve from the holder succeeds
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
- who: r-0xbb6c7b5e, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good accepts a permit for the signer, bad and stub refuse it (BAL#504) with and without ERC-1271 code at the owner, approve succeeds; each claim is read by a check."
  claims: "ba6bfb48ebbd369bd8255f1251a35f4ce12a3023c60788f9a30f91f7ce232502"
related: []
---

## What happens

The token accepts a permit whose signature recovers to the named owner. An owner address holding code that answers the ERC-1271 magic value is still refused. The holder's direct approve call works.

## Evidence

- [Contract code](https://etherscan.io/address/0xbb6c7b5e0804d07ae31a43e6e83ea66fb128a3bb#code) accepts a valid permit and refuses the same call for an owner that holds ERC-1271-answering code.

## Reviewer notes

### Mechanism

good: a permit signed by a throwaway key is accepted. bad and stub: the same call with another owner is refused, with and without ERC-1271-answering code at that owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 branch: stub shows the refusal is unchanged when the owner holds code answering the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
