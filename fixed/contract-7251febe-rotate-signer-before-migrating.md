---
id: contract-7251febe-rotate-signer-before-migrating
format: 2
title: Swap router's signed entry stops if its operator key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves to real code; the owner can set another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  code: bytecode
  code_url: https://etherscan.io/address/0x7251febeabb01ec9de53ece7a96f1c951f886dd2#code
  proxy_of: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbfd7909f709abdb12999fd541beba56e299c817d'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: From owner 0x66a2d663, call setOperator with a new key before moving 0xfe651ec9 to real code.
evidence_level: bytecode
checks:
- id: admin-owner
  call: '0xbfd7909f709abdb12999fd541beba56e299c817d'
  fn: owner()(address)
  is: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  says: the ProxyAdmin is owned by the router owner
  for:
  - what
- id: no-1271
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271
  for:
  - what
- id: owner
  call: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  fn: owner()(address)
  is: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  says: the router owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
  - what
- id: rec
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 604051602081039080840390855afa
  says: the router's code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: sel-operator
  selector: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  fn: operator()
  says: the implementation exposes operator()
  for:
  - what
- id: sel-setoperator
  selector: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  fn: setOperator(address)
  says: the implementation has setOperator(address)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot-operator
  storage: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  slot: '0x9a'
  is: '0x000000000000000000000000fe651ec9eeb964d814c8a628a6312462e9456712'
  says: the operator key is 0xfe651ec9
  for:
  - action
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
  note: 're-rated: Swap router''s signed entry stops if its operator key takes real code. This router runs a signed
    route only when an ECDSA signature recovers to its operator key, 0xfe651ec9…. If that key''s account takes real
    code, signed swaps revert until the owner, a plain account, sets a new operator. From owner 0x66a2d663, call
    setOperator with a new key before moving 0xfe651ec9 to real code. INFORMATIONAL PQ-17 (candidate), re-rated
    from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This router runs a signed route only when an ECDSA signature recovers to its operator key, 0xfe651ec9…. If that key's account takes real code, signed swaps revert until the owner, a plain account, sets a new operator.

## Evidence

- [The router code](https://etherscan.io/address/0x85461e163c64f99a8709dff3bab0db808c358bd6#code) recovers the signer with ecrecover and has setOperator.

## Reviewer notes

### Mechanism

EIP-1967 proxy over unverified 0x85461e16. The signed swap entry 0xec5b999d recovers the signer with ecrecover and compares it with slot 0x9a, which operator() returns (0xfe651ec9). setOperator is owner-only; the owner 0x66a2 also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no 0x1626ba7e in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
