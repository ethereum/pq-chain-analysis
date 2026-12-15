---
id: contract-7b8b8afb-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: The signature of the account's own key passed and a different signature reverted; a notice for its
  key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b8b8afb31be0dd0b95e8739af1a6abb86ade644'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b8b8afb31be0dd0b95e8739af1a6abb86ade644#code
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
- id: own
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0x2f37da7400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d68727fc1399c5b797c06e74bd3e7b62cb64a3abd7fbae86911b89a429c83363dc1360a35ffcdd4ec367cb40a017d2e6a3bf354a8af8e2f78282ca7ccb945b31b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef01007b8b8afb31be0dd0b95e8739af1a6abb86ade644'
  is: 0x
  says: an account given this delegation accepts a request signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0x2f37da7400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413ca36f4b62116de3f0edafeeb635a2aa9fcfbc1bab660753d4f2d782db3ce01043005d1ff2ca3691f959ed3103a508ae05276aadeeb16a7cb779e83ce49326c61b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef01007b8b8afb31be0dd0b95e8739af1a6abb86ade644'
  reverts_with: Invalid signature
  says: the same request with a different signature reverts
  for:
  - evidence-1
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
- who: r-0x7b8b8afb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was agree, with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calldata of own and other differ only in the 65-byte signature; own returns 0x, other reverts 'Invalid signature' on an account with the 0xef0100 delegation, as the card states."
  claims: "6095da8387d28005d1fc038c513d8e88cc37b7224271e6943d3b4d43bd94309b"
related: []
---

## What happens

On an account given this delegation, a signed request with one call of no value and empty data passes when the account's own key signed it. The same request with a different signature reverts.

## Evidence

- [Code page](https://etherscan.io/address/0x7b8b8afb31be0dd0b95e8739af1a6abb86ade644#code) of the delegate; two eth_call runs differ only in the signature.

## Reviewer notes

### Mechanism

Checks own and other call the same entry on a throwaway account given only this delegation, with a one-call list of no value and empty data: the signature of that account's own key returns, a different signature reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not read: the setter or owner paths, and any ERC-1271 branch; the card claims only the two runs.

### Questions

- Who holds the delegating accounts and what they hold is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
