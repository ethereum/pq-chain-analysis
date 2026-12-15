---
id: contract-28c8350f-7702-own-key-only
format: 2
title: Account logic approves a signature only from the account's own key
status: candidate
severity: INFORMATIONAL
justification: Approval needs the account's own key; a migration notice for its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28c8350f9b4fbc13c1613ed5071c2e3f6df0fcde'
  code: bytecode
  code_url: https://etherscan.io/address/0x28c8350f9b4fbc13c1613ed5071c2e3f6df0fcde#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move the account's key to another signer before the account takes real code instead of this delegation.
evidence_level: bytecode
checks:
- id: ok
  call: '0xa4fa43614a1be4bd083cc8b2852df8dca90a4230'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xf15182652be71a88c028590ad3d539a64854e923ad957b5d3e8fc2af21ffb5e51ed005a9e4ea81577468d03e48b34e846fe4ae3cbfd99c5858f669a823d2a3e61b'
  is: '0x1626ba7e'
  override:
    '0xa4fa43614a1be4bd083cc8b2852df8dca90a4230':
      code: '0xef010028c8350f9b4fbc13c1613ed5071c2e3f6df0fcde'
  says: an account given the delegation to this code accepts a signature by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad
  call: '0xa4fa43614a1be4bd083cc8b2852df8dca90a4230'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x47037e91e175471fc8c7beeb573f97a34417d9e44c86e08358d082bbddc89f6e53d44248e7f86e863762f2f72d85f77d44af4ebc0036b0cfba322ff91fb8d1491c'
  is: '0xffffffff'
  override:
    '0xa4fa43614a1be4bd083cc8b2852df8dca90a4230':
      code: '0xef010028c8350f9b4fbc13c1613ed5071c2e3f6df0fcde'
  says: the same call signed by another key is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0x28c8350f9b4fbc13c1613ed5071c2e3f6df0fcde'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has the signature-validity function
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
- who: r-0x28c8350f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Approval needs the account''s own key; a migration notice for its key holder.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok/bad change only the signing key on the throwaway EIP-7702-delegated account (own key -> 0x1626ba7e, other key -> 0xffffffff), sel confirms isValidSignature is present; candidate/bytecode status matches unverified code with no source checks"
  claims: "449be5ed7d262cac3c57773f00b8cf48e230f533b1d1f9ca9be7cc2f488dcdd0"
related: []
---

## What happens

An account given the delegation to this code gets the signature-validity answer only for a signature by its own key.

## Evidence

- [The contract's code](https://etherscan.io/address/0x28c8350f9b4fbc13c1613ed5071c2e3f6df0fcde#code) answers a signature check with the success value for the account's key and another value for a different key.

## Reviewer notes

### Mechanism

ok and bad give a throwaway account the delegation to this code and ask it the same signature check with one variable changed, the signing key: its own key gets the success value, another key gets 0xffffffff. sel shows the function is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No source is published, so no ERC-1271 branch is read; the card claims only what ok and bad return.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
