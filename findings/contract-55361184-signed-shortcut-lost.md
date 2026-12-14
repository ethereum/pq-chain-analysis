---
id: contract-55361184-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit asks only ECDSA, never ERC-1271; a holder that moves to real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  code: bytecode
  code_url: https://etherscan.io/address/0x5536118446951e9f4c75dc4385451e5f87db770b#code
  copies: 4
  family: d623293758b24c034c54003df767d83a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving an account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  fn: totalSupply()(uint256)
  args: []
  is: '500000000000'
  says: total supply is 500000000000
  for:
  - what
- id: ok
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  data: '0xd505accf0000000000000000000000005c2641f852a378a5a85b1fbe143059c67377f17500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b7815464670983cb1fd3c5a9cb6bfafcc9ebdd831c05e4164e575558058a8ef331068a53e3b07ded8f0913c6f6a091accde2373f00f719e3073d2def50f81878c'
  is: 0x
  says: a permit call with a valid signature of a throwaway key that has no code runs without reverting
  for:
  - what
- id: bad
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  data: '0xd505accf0000000000000000000000005c2641f852a378a5a85b1fbe143059c67377f17500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7815464670983cb1fd3c5a9cb6bfafcc9ebdd831c05e4164e575558058a8ef331068a53e3b07ded8f0913c6f6a091accde2373f00f719e3073d2def50f81878c'
  reverts_with: INVALID_SIGNER
  says: the same call with the signature's v flipped reverts with INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: badstub
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  data: '0xd505accf0000000000000000000000005c2641f852a378a5a85b1fbe143059c67377f17500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7815464670983cb1fd3c5a9cb6bfafcc9ebdd831c05e4164e575558058a8ef331068a53e3b07ded8f0913c6f6a091accde2373f00f719e3073d2def50f81878c'
  override:
    '0x5c2641f852a378a5a85b1fbe143059c67377f175':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the flipped call still reverts when the owner's account is given code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: okstub
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  data: '0xd505accf0000000000000000000000005c2641f852a378a5a85b1fbe143059c67377f17500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b7815464670983cb1fd3c5a9cb6bfafcc9ebdd831c05e4164e575558058a8ef331068a53e3b07ded8f0913c6f6a091accde2373f00f719e3073d2def50f81878c'
  override:
    '0x5c2641f852a378a5a85b1fbe143059c67377f175':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the valid call still runs when the owner has that code, since today's recovery ignores the code
  for:
  - notes
- id: direct
  call: '0x5536118446951e9f4c75dc4385451e5f87db770b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x5c2641f852a378a5a85b1fbe143059c67377f175'
  override:
    '0x5c2641f852a378a5a85b1fbe143059c67377f175':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called directly by an account with that code returns true
  for:
  - action
  - justification
  - what
- id: nocode
  code: '0x5c2641f852a378a5a85b1fbe143059c67377f175'
  is: empty
  says: the throwaway owner has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x55361184, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit asks ECDSA only,
    approve works; live (supply nonzero, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bad/badstub and ok/okstub differ only by owner code (same INVALID_SIGNER revert, same success), so permit ignores ERC-1271; direct approve returns true with that code."
  claims: "f217867841786166d77bb7315e737c8b650f6e8cab6a28f0cbffb28824695816"
related: []
---

## What happens

The token has a permit that accepts a valid ECDSA signature and rejects a wrong one; total supply is 500000000000. An owner account given code that answers the ERC-1271 magic value is not asked: the wrong signature still reverts. Such an account can still approve by calling directly.

## Evidence

- [Contract code](https://etherscan.io/address/0x5536118446951e9f4c75dc4385451e5f87db770b#code): a wrong permit signature reverts the same with and without ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

Checks ok and bad show permit executes for a valid signature of the owner and reverts for another; badstub and okstub change only the code at the owner and give the same results, so no ERC-1271 answer is used; direct shows approve works for such an account.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: badstub reverts like bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
