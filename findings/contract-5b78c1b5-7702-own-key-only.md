---
id: contract-5b78c1b5-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: confirmed
severity: INFORMATIONAL
justification: 'Notice only: an account given only this delegation accepts its own key''s signature and refuses
  another key''s.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b78c1b529690f80701fc615487ea333549b8153'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b78c1b529690f80701fc615487ea333549b8153#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation instead of moving the account to real code.
evidence_level: bytecode
checks:
- id: own1
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  is: '0x1626ba7e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01005b78c1b529690f80701fc615487ea333549b8153'
  says: the account given the delegation accepts its own key's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other1
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x4914b8597861af031d71076096d005030c92d651b3295add8a2e94cb70c8b69418072cb5e3c695d1a0f58ac4d760c76dc45746e04e284f5544d0a72b72871d791b'
  is: '0xffffffff'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01005b78c1b529690f80701fc615487ea333549b8153'
  says: the same account refuses another key's signature on the same hash
  for:
  - justification
  - what
- id: own2
  call: '0x1563915e194d8cfba1943570603f7606a3115508'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x4914b8597861af031d71076096d005030c92d651b3295add8a2e94cb70c8b69418072cb5e3c695d1a0f58ac4d760c76dc45746e04e284f5544d0a72b72871d791b'
  is: '0x1626ba7e'
  override:
    '0x1563915e194d8cfba1943570603f7606a3115508':
      code: '0xef01005b78c1b529690f80701fc615487ea333549b8153'
  says: a second account given the delegation accepts its own key's signature
  for:
  - what
- id: other2
  call: '0x1563915e194d8cfba1943570603f7606a3115508'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  is: '0xffffffff'
  override:
    '0x1563915e194d8cfba1943570603f7606a3115508':
      code: '0xef01005b78c1b529690f80701fc615487ea333549b8153'
  says: the second account refuses the first key's signature
  for:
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
- who: r-0x5b78c1b5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own1/other1 vary only the signature and own2/other2 swap the accounts, so isValidSignature returns 0x1626ba7e for the account's own key and 0xffffffff for the other key's signature."
  claims: "6749bfa84015706431d169d3e17960061998ed1dab0a5572b8da6fed40f40150"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code is unverified bytecode. All 4 checks re-ran ok on the node at block 26,438,999."
  claims: "511d5b0c22a54db5c084789283b185154ac40902862ab126cf1aa457d108995b"
related: []
---

## What happens

This unverified code, given to an account as its only EIP-7702 delegation, answers isValidSignature with the magic value for its own key's signature. A signature from another key on the same hash gets the refusal value.

## Evidence

- [Code](https://etherscan.io/address/0x5b78c1b529690f80701fc615487ea333549b8153#code) is unverified bytecode.

## Reviewer notes

### Mechanism

own1 and own2: a throwaway account given the delegation accepts the signature of its own key. other1 and other2: the same call with the other throwaway key's signature on the same hash is refused, so the compare is against the account running the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No source: bytecode-level candidate; effect of real code on the account is not tested here; accounts with other state set later are not tested.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
