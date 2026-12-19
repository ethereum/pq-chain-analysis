---
id: liquiditygaugev6-67dc122a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x67dc122a237fba55412be6e2bb6611a4f7bec6b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: onchain
checks:
- id: rec
  source: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct call that sets the allowance for the caller
  for:
  - action
  - justification
- id: supply
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '27'
  - '0x22723a53342f62d4bf770825e9f7dc33d8f4bcfafa18bf3f33a6afbaee87237e'
  - '0x521d6a21d0774a7411ac2e5398f54c5f8c85f1fa4474f6bbd506b8fb6418d779'
  says: a throwaway key's valid permit signature is accepted
  is: true
  for:
  - what
- id: stub-bad
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '2000'
  - '4102444800'
  - '27'
  - '0x22723a53342f62d4bf770825e9f7dc33d8f4bcfafa18bf3f33a6afbaee87237e'
  - '0x521d6a21d0774a7411ac2e5398f54c5f8c85f1fa4474f6bbd506b8fb6418d779'
  says: a signature that does not match, with ERC-1271-answering code at the owner, reverts
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - what
- id: nostub-bad
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '2000'
  - '4102444800'
  - '27'
  - '0x22723a53342f62d4bf770825e9f7dc33d8f4bcfafa18bf3f33a6afbaee87237e'
  - '0x521d6a21d0774a7411ac2e5398f54c5f8c85f1fa4474f6bbd506b8fb6418d779'
  says: the same call without code at the owner reverts the same way
  reverts: true
  for:
  - notes
- id: approve-ok
  call: '0x67dc122a237fba55412be6e2bb6611a4f7bec6b2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: approve from the holder returns true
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
- who: r-0x67dc122a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''dormant'' is supported by supply 0 and is_killed false, but is_killed does not gate
    deposit and anyone can deposit; the card should say the gauge is empty now but open to deposits, not closed
    (the card was edited after this answer)'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections. The first refuter objected to the word dormant
    (deposit is open); the author reworded it to plain supply and flag values.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner; stub-bad and nostub-bad show no ERC-1271 branch; approve-ok shows direct approve; supply 0 and is_killed false are read."
  claims: "b16ac3e9b4b7b187cd34cc55779b4fa3d87add54872787cec36b38571542fcd7"
related: []
---

## What happens

The contract's permit accepts a signature only if ecrecover returns the owner; it asks no ERC-1271 contract. A holder whose account takes real code stops being able to use permit; approve from the holder still works. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x67dc122a237fba55412be6e2bb6611a4f7bec6b2#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

rec shows the ecrecover-equals-owner assertion; valid shows a throwaway key's signature accepted; stub-bad and nostub-bad show a wrong signature reverts with or without ERC-1271-answering code at the owner; appr shows the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-bad reverts like nostub-bad, so code at the owner is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
