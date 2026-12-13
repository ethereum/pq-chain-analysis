---
id: contract-c9aaee59-signed-shortcut-lost
format: 2
title: PreferMarket holders whose accounts take real code lose permit but keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9aaee598a778216e2ef744137983ffa21dbb20d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d51c4a2cf43e76c3d5a602dcbfbee45b8a34449'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Use approve directly instead of a signed permit once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  fn: name()(string)
  is: PreferMarket
  says: the token's own name
  for:
  - what
- id: permit-ok
  call: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb2826afcb50d8a4cbfce52d1f5d40b6a539ba648411d2fa7bf8eee9f190f3493'
  - '0x33b1913bd6000202ac030a4dc674b9e356a2be6718a1b42909cb64d21317926c'
  from: '0x3333333333333333333333333333333333333333'
  says: a permit signed by the owner's key runs
  is: []
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad-nostub
  call: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb2826afcb50d8a4cbfce52d1f5d40b6a539ba648411d2fa7bf8eee9f190f3493'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x6c79cd96'
  says: the same permit with an invalid signature is refused
  for:
  - what
- id: permit-bad-stub
  call: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xb2826afcb50d8a4cbfce52d1f5d40b6a539ba648411d2fa7bf8eee9f190f3493'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x6c79cd96'
  says: with ERC-1271-answering code at the owner the invalid signature is still refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xc9aaee598a778216e2ef744137983ffa21dbb20d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x3333333333333333333333333333333333333333'
  is: true
  says: the holder's direct approve works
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
- who: r-0xc9aaee59, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed; a reviewer''s rejection of
    an ERC-1271 stub that returned no data fixed by correcting the stub bytecode.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok runs a valid ECDSA permit; permit-bad-stub and permit-bad-nostub revert with the same 0x6c79cd96 (one variable: owner code), approve returns true; name returns PreferMarket."
  claims: "fab9b4ce6e32ba4adb0a18056b863cfbaca55f304c1ea69a02ac21c6c17acf31"
related: []
---

## What happens

PreferMarket accepts a permit signed with ECDSA, and the holder can also call approve directly. An invalid permit signature is refused even when the owner's code answers ERC-1271 with the magic value. A holder whose account takes real code can no longer use the signed path, and still has approve.

## Evidence

- A [permit](https://etherscan.io/address/0xc9aaee598a778216e2ef744137983ffa21dbb20d#code) with a valid ECDSA signature runs; the same call with a bad signature fails whatever code the owner has.

## Reviewer notes

### Mechanism

permit-ok: a permit signed by a throwaway key runs. permit-bad-nostub and permit-bad-stub: an invalid signature fails with the same error with and without ERC-1271-answering code at the owner, so the check does not ask the owner. approve: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit-bad-stub shows the invalid signature is refused even when the owner answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
