---
id: contract-d33398d4-rotate-signer-before-migrating
format: 2
title: Uniswap v4 hook gate stops if its approver key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the approver moves to real code; the owner can set another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  code: bytecode
  code_url: https://etherscan.io/address/0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0#code
  proxy_of: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: From owner 0xc5d3c245, set a new approver with setApprover before 0x9af2ea55 moves to real code.
evidence_level: bytecode
checks:
- id: approver
  call: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  fn: approver()(address)
  is: '0x9af2ea5565594df91d14c95f48de6b59ea2fae45'
  says: the approver key is 0x9af2ea55
  for:
  - action
  - what
- id: approver-code
  code: '0x9af2ea5565594df91d14c95f48de6b59ea2fae45'
  is: empty
  says: the approver has no code
  for:
  - what
- id: owner
  call: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  fn: owner()(address)
  is: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
  says: the hook's owner is 0xc5d3c245
  for:
  - action
  - justification
  - what
- id: owner-del
  code: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
  is: delegation
  says: the owner is a key account with an EIP-7702 delegation, so it still acts
  for:
  - action
  - what
- id: rec
  bytecode: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  has: 604051602081039080840390855afa
  says: the hook's code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: sel-approver
  selector: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  fn: approver()
  says: approver() selector is in the code
  for:
  - evidence-1
  - what
- id: sel-setapprover
  selector: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  fn: setApprover(address)
  says: setApprover selector is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap v4 hook gate stops if its approver key takes real code. This hook lets a trader into
    its gated pools only with an approval recovered by ECDSA to its approver key, 0x9af2ea55…. If that key''s account
    takes real code, gated swaps stop until the owner sets a new approver. From owner 0xc5d3c245, set a new approver
    with setApprover before 0x9af2ea55 moves to real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old
    unrated entry. Refuter agreed.'
related: []
---

## What happens

This hook lets a trader into its gated pools only with an approval recovered by ECDSA to its approver key, 0x9af2ea55…. If that key's account takes real code, gated swaps stop until the owner sets a new approver.

## Evidence

- [The hook code](https://etherscan.io/address/0xba7b889588d6c449a30066344dd47759cfcb4fc0#code) recovers with ecrecover and has approver() and setApprover.

## Reviewer notes

### Mechanism

EIP-1967/UUPS proxy over unverified 0xba7b8895. beforeSwap recovers the approval signer with ecrecover and reverts unless it equals approver(); setApprover is owner-only in the decompile. The owner 0xc5d3c245 is a key account with an EIP-7702 delegation (nonce 4,502).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds held by the hook: none; it cannot take swap amounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
