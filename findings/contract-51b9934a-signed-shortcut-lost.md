---
id: contract-51b9934a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only a signature by the owner's own key; the holder's direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  code: bytecode
  code_url: https://etherscan.io/address/0x51b9934a2857a89f69089696bd70d4de878e2dc4#code
  copies: 4
  family: b485d791c9f19ae75e3b5c2e44d9ad05
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of signing a permit before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  fn: name()(string)
  is: Test USD
  says: the contract's name() returns Test USD
  for:
  - what
- id: supply
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  fn: totalSupply()(uint256)
  is: '1393796574908163946346000839784596303675393'
  says: total supply is not zero
  for:
  - what
- id: good
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b444eea95ff64151dc677a7adc8d58d5a83c7052ae130748ad620ff7be4ea1f831197de6add91de2a6aec0568d38e0530fbb6713b069359a8a167be3a3eae61a1'
  is: 0x
  says: permit succeeds for a signature made by the owner's own key, owner account without code
  for:
  - justification
  - what
- id: good-code
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b444eea95ff64151dc677a7adc8d58d5a83c7052ae130748ad620ff7be4ea1f831197de6add91de2a6aec0568d38e0530fbb6713b069359a8a167be3a3eae61a1'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the same permit succeeds when the owner account holds code that answers the ERC-1271 magic value
  for:
  - what
- id: wrong
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b4a1a2784afa5fb2dedaefbaf82832ff4f5385b6c9da95a2bfea2a1104381997606aafb6b5a1103968f5d4e053aab534a7db3e77f2b4efc8cfe32ab74c2f61604'
  reverts_with: INVALID_SIGNER
  says: permit with a signature by another key is refused, owner account without code
  for:
  - what
- id: wrong-code
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b4a1a2784afa5fb2dedaefbaf82832ff4f5385b6c9da95a2bfea2a1104381997606aafb6b5a1103968f5d4e053aab534a7db3e77f2b4efc8cfe32ab74c2f61604'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the same permit is still refused when the owner account holds code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x51b9934a2857a89f69089696bd70d4de878e2dc4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the holder's direct approve succeeds from an account holding that code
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
- who: r-0x51b9934a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name, supply, good/good-code (permit passes), wrong/wrong-code (INVALID_SIGNER despite ERC-1271 stub) and approve checks back every sentence; permit is live at the block."
  claims: "78951ee54aa015164f1e3aea4c8363b2fe7e1d24769cbfda19233bc6352eff2a"
related: []
---

## What happens

Its name() returns Test USD and its total supply is not zero. Permit accepts the owner's own key's signature and refuses another key's, even if the owner's account holds code answering ERC-1271. A holder whose account takes real code loses permit; direct approve still works.

## Evidence

- [Code page](https://etherscan.io/address/0x51b9934a2857a89f69089696bd70d4de878e2dc4#code): permit refuses another key's signature even with ERC-1271-answering code at the owner.

## Reviewer notes

### Mechanism

good and good-code: permit passes for the owner's own key's signature with or without code at the owner. wrong and wrong-code: a signature by another key is refused in both cases. approve: the direct call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: wrong-code shows a stub answering the magic value is not asked (same call as wrong, only the owner's code changes).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
