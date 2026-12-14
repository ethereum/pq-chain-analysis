---
id: bytecode20-09dea995-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; approve from that holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  name: Bytecode20
  code: verified
  code_url: https://etherscan.io/address/0x09dea9959ab0ff4a002db455fa7b57fb8397ea72#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly, not permit, before moving an account to real code.
evidence_level: bytecode
checks:
- id: noerc
  bytecode: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: stub
  call: '0xde15e326ccd161a27f9e7114e1052bc9b0626dd4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  override:
    '0xde15e326ccd161a27f9e7114e1052bc9b0626dd4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub at the owner answers the ERC-1271 magic value
  for:
  - what
- id: live
  call: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  data: '0xd505accf000000000000000000000000de15e326ccd161a27f9e7114e1052bc9b0626dd40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc1baec2046bb22fdda6396f9e034eb41e5f1fbf523a278b115cfab07002f4d84534c71eb6f3cfbf72dc96a9acd94f699bc88264ffc81c8fa5be2ca3a09694ee0'
  is: 0x
  says: a permit signed by an owner without code is accepted
  for:
  - what
- id: badstub
  call: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  data: '0xd505accf000000000000000000000000de15e326ccd161a27f9e7114e1052bc9b0626dd40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc1baec2046bb22fdda6396f9e034eb41e5f1fbf523a278b115cfab07002f4d840000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  override:
    '0xde15e326ccd161a27f9e7114e1052bc9b0626dd4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the stub at the owner, a permit with a bad signature reverts
  for:
  - action
  - justification
  - what
- id: badplain
  call: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  data: '0xd505accf000000000000000000000000de15e326ccd161a27f9e7114e1052bc9b0626dd40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc1baec2046bb22fdda6396f9e034eb41e5f1fbf523a278b115cfab07002f4d840000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  says: the same permit without the stub reverts the same way
  for:
  - justification
  - what
- id: approve
  call: '0x09dea9959ab0ff4a002db455fa7b57fb8397ea72'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xde15e326ccd161a27f9e7114e1052bc9b0626dd4'
  is: true
  override:
    '0xde15e326ccd161a27f9e7114e1052bc9b0626dd4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from the owner with the stub code succeeds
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
- who: r-0x09dea995, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence): a valid owner signature passes, a bad one
    still reverts with an ERC-1271 stub at the owner as without, approve works; a reviewer rejected the first card
    (source checks on unverified code) and the author rebuilt it on differential checks.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live permit from an owner without code is accepted; with an ERC-1271 stub at the owner a bad signature reverts identically (badstub/badplain); approve works; selector 1626ba7e absent."
  claims: "7e8dfb4c801fb237098bc528de185e1a218ebd89a3a13ad0d6ef9da3dc6e61e5"
related: []
---

## What happens

A permit signed by the owner's own key is accepted. With an ERC-1271-answering stub at the owner, a permit with a bad signature still reverts, as without code. The ERC-1271 selector is absent from the runtime code; approve from the holder works.

## Evidence

- [Contract code](https://etherscan.io/address/0x09dea9959ab0ff4a002db455fa7b57fb8397ea72#code) has no ERC-1271 selector in its runtime code.

## Reviewer notes

### Mechanism

live shows a valid owner signature is accepted. stub answers the magic value at the owner; badstub and badplain show a bad-signature permit reverts the same with and without it. noerc shows no ERC-1271 selector in the runtime code. approve shows the direct call works with the stub code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: noerc finds no selector, and badstub shows the stub does not change the result.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
