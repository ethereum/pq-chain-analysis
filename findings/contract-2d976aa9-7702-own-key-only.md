---
id: contract-2d976aa9-7702-own-key-only
format: 2
title: Account logic that accepts a signature only from its own key
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the account''s own key is the only signer this code accepted in the test.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d976aa9567a2a25d532714944dc288abcc8397e'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d976aa9567a2a25d532714944dc288abcc8397e#code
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
- id: code
  code: '0x2d976aa9567a2a25d532714944dc288abcc8397e'
  is: contract
  bytes: 6854
  says: the address holds 6,854 bytes of contract code
  for:
  - notes
- id: sel
  selector: '0x2d976aa9567a2a25d532714944dc288abcc8397e'
  fn: isValidSignature(bytes32,bytes)
  says: the code carries the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01002d976aa9567a2a25d532714944dc288abcc8397e'
  is: 1626ba7e00000000000000000000000000000000000000000000000000000000
  says: an account given a delegation to this code answers the success value to a signature from its own key
  for:
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01002d976aa9567a2a25d532714944dc288abcc8397e'
  is: ffffffff00000000000000000000000000000000000000000000000000000000
  says: the same call with a signature from another key gets the failure value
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
- who: r-0x2d976aa9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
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
  note: "tools/verify_card.py, another model, from --prepare: own/other calls on an account delegated to this code: signature recovering to the account returns 0x1626ba7e, a signature from another key returns 0xffffffff; selector present."
  claims: "24ba014c6db1a2079cef7004e1672c979598b8f03cd6d8993d2e3fe771dbe293"
related: []
---

## What happens

This contract is account code whose ERC-1271 signature check accepts a signature from the account's own key. With an account given an EIP-7702 delegation to it, a signature from another key is refused.

## Evidence

- [Contract code](https://etherscan.io/address/0x2d976aa9567a2a25d532714944dc288abcc8397e#code) carries the isValidSignature selector.

## Reviewer notes

### Mechanism

Checks own and other call isValidSignature on a throwaway account whose code is overridden to the delegation to this contract; they differ only in which key signed the same hash: own gets the success value, other gets the failure value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored owner: not read; the test shows only that the account's own key is accepted and one other key is not.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
