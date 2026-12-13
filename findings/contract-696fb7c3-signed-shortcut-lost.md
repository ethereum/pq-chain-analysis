---
id: contract-696fb7c3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit accepts the recovered signer only; a holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  code: bytecode
  code_url: https://etherscan.io/address/0x696fb7c32843711bafabedc89a87c5bb398d6cca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Holders should use approve themselves instead of signing permits before moving their account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: the token's name() returns TEST
  fn: name()(string)
  args: []
  is: TEST
  for:
  - notes
- id: permitok
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: a permit signed by the owner's own key, with owner set to that key's address, runs without reverting
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc363abed58ceEFb0dc4C1De4e1D367CAA1F8c498'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '99999999999'
  - '27'
  - '0xd9b665b2ea1dadc7310584a60a1b9391be073a4afae9eaaffc5e5151c549abed'
  - '0x077a98562c26297d0cdedeb6250d6dc2f034257468b820dadd7c7f07fcb94f32'
  is: ''
  for:
  - evidence-1
  - justification
  - what
- id: permitokcode
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: the same call runs without reverting when the owner's address is given code
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc363abed58ceEFb0dc4C1De4e1D367CAA1F8c498'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '99999999999'
  - '27'
  - '0xd9b665b2ea1dadc7310584a60a1b9391be073a4afae9eaaffc5e5151c549abed'
  - '0x077a98562c26297d0cdedeb6250d6dc2f034257468b820dadd7c7f07fcb94f32'
  is: ''
  override:
    '0xc363abed58ceefb0dc4c1de4e1d367caa1f8c498':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: permitother
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: the same signature with another address as owner reverts
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1A8d871186ea731587f166605b324dbC451d0De6'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '99999999999'
  - '27'
  - '0xd9b665b2ea1dadc7310584a60a1b9391be073a4afae9eaaffc5e5151c549abed'
  - '0x077a98562c26297d0cdedeb6250d6dc2f034257468b820dadd7c7f07fcb94f32'
  reverts_with: '0x4b800e460000000000000000000000006acb1a1a76cd2d014d3ca96b28822c39983ee31d0000000000000000000000001a8d871186ea731587f166605b324dbc451d0de6'
  for:
  - what
- id: permitother1271
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: the same call reverts with the same data when the other owner address is given code that answers the ERC-1271
    magic value to any call
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1A8d871186ea731587f166605b324dbC451d0De6'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '99999999999'
  - '27'
  - '0xd9b665b2ea1dadc7310584a60a1b9391be073a4afae9eaaffc5e5151c549abed'
  - '0x077a98562c26297d0cdedeb6250d6dc2f034257468b820dadd7c7f07fcb94f32'
  reverts_with: '0x4b800e460000000000000000000000006acb1a1a76cd2d014d3ca96b28822c39983ee31d0000000000000000000000001a8d871186ea731587f166605b324dbc451d0de6'
  override:
    '0x1a8d871186ea731587f166605b324dbc451d0de6':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x696fb7c32843711bafabedc89a87c5bb398d6cca'
  says: the holder's direct approve call returns true
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  is: 'true'
  from: '0xc363abed58ceEFb0dc4C1De4e1D367CAA1F8c498'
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
- who: r-0x696fb7c3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok/permitother1271 show permit runs for the key's signature and an ERC-1271 owner is not asked (same ERC2612InvalidSigner revert); approve returns true from the holder."
  claims: "473660c70228111ceb601db14929f08ce7de8a6308410d1aba6e218a6d36c9e5"
related: []
---

## What happens

The token lets a holder set an allowance with a signed permit or by calling approve. The permit takes the signer by ECDSA recovery only: an owner address with code that answers ERC-1271 is not asked.

## Evidence

- [Contract code](https://etherscan.io/address/0x696fb7c32843711bafabedc89a87c5bb398d6cca#code) is unverified; a permit with a valid signature runs, and a permit with a wrong signature reverts the same when the owner has ERC-1271 code.

## Reviewer notes

### Mechanism

permitok shows a permit runs for a signature by the owner's key; permitother shows another owner address reverts; permitother1271 shows the revert is unchanged when that owner address has code answering ERC-1271; approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permitokcode: a signature by the owner's key still runs with code at the owner, so only the recovery decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
