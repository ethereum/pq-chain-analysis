---
id: contract-a995e962-7702-own-key-only
format: 2
title: Account logic that accepts a signed request only from its own key
status: confirmed
severity: INFORMATIONAL
justification: 'Notice only: in a test the signed entry accepts the account''s own key and refuses another key.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa995e962be89b1fab073b5c0ee1b610741eb4ee9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa995e962be89b1fab073b5c0ee1b610741eb4ee9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: sel
  selector: '0xa995e962be89b1fab073b5c0ee1b610741eb4ee9'
  fn: executeSigned((address,uint256,bytes)[],uint256,bytes)
  says: the code has the signed entry
  for:
  - evidence-1
  - what
- id: own1
  call: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  fn: executeSigned((address,uint256,bytes)[],uint256,bytes)()
  args:
  - - - '0x000000000000000000000000000000000000dead'
      - 0
      - 0x
  - 7
  - '0x950a5e7b127b3d2cb82a61e519b556f3a69b246b6128c77f9fcf5f7a2e027fe93f4cf5f2047ff667d7c060c4b61709f43fb8ce4de5f1b9bd28462e8b1dcf62041b'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0xef0100a995e962be89b1fab073b5c0ee1b610741eb4ee9'
  says: a test account given the delegation accepts a request signed by its own key
  is: []
  for:
  - justification
  - what
- id: other1
  call: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  fn: executeSigned((address,uint256,bytes)[],uint256,bytes)()
  args:
  - - - '0x000000000000000000000000000000000000dead'
      - 0
      - 0x
  - 7
  - '0x90e1d26a5c5e27c79b8f02677aae4755f8475f52b1eba5686827ac8e7218a3cb751c8e7af16d0b441340f1d9052974a4c0eb11db0a16eb4f8ff0a6e9cd59cb001c'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0xef0100a995e962be89b1fab073b5c0ee1b610741eb4ee9'
  says: the same request signed by another key reverts
  reverts_with: '0x5cd5d233'
  for:
  - justification
  - what
- id: own2
  call: '0x89fd7c610ac4aa2e17c3b15a2c386a4b215f96d9'
  fn: executeSigned((address,uint256,bytes)[],uint256,bytes)()
  args:
  - - - '0x000000000000000000000000000000000000dead'
      - 0
      - 0x
  - 7
  - '0x44ffff93fb9c3f2917336ec04684c4b98d29728cf29203ba7b97bb5d91424ec420ce374b1f17e6f3789d85b13e751ce3e9fcae02f09e6a24eafc01eedc0782231c'
  override:
    '0x89fd7c610ac4aa2e17c3b15a2c386a4b215f96d9':
      code: '0xef0100a995e962be89b1fab073b5c0ee1b610741eb4ee9'
  says: a second test account given the delegation accepts a request signed by its own key
  is: []
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xa995e962, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title ''only'' rests on one other key tested; wording acceptable'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1/own2 return empty (accepted) for each account's own-key signature and other1 reverts 0x5cd5d233 with only the signature changed; sel finds executeSigned."
  claims: "0d02bc6c84bee3ee136d2d4ce455f5147fbd3281d1789f5b7610d41bc7c399df"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Contract page on Etherscan; the test accounts are in the checks. All 4 checks re-ran ok on the node at block 26,438,999."
  claims: "1ddd30819bb105cbc1c667eaec756ddc4505779bf0798d03d8683fcbf40523c7"
related: []
---

## What happens

The code has a signed entry that runs a list of calls. Given as delegation to a test account, it accepts a request signed by that account's own key. The same request signed by a different key reverts.

## Evidence

- [Contract page](https://etherscan.io/address/0xa995e962be89b1fab073b5c0ee1b610741eb4ee9#code) on Etherscan; the test accounts are in the checks.

## Reviewer notes

### Mechanism

own1 and own2: an account given the delegation accepts a request signed by its own key (two different accounts, each with its own key). other1: the signature of another key over the same request reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not read: a real account's use of this code, who holds it, or what the account does when it takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
