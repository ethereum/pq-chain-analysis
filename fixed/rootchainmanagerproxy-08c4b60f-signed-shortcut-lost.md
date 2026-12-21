---
id: rootchainmanagerproxy-08c4b60f-signed-shortcut-lost
format: 2
title: Shibarium RootChainManager meta-transactions stop for users with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed meta-transaction is lost; the user still deposits and exits by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82'
  name: RootChainManagerProxy
  code: verified
  code_url: https://etherscan.io/address/0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Users whose accounts take real code call the bridge directly instead of sending signed meta-transactions.
evidence_level: bytecode
checks:
- id: impl
  call: '0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82'
  fn: implementation()(address)
  is: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  says: the proxy runs 0x1b50...e925
  for:
  - notes
- id: meta
  selector: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code accepts meta-transactions signed by the user
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  has: 5369676e657220616e64207369676e617475726520646f206e6f74206d61746368
  says: the meta-transaction rejects a signature that does not recover to the named user
  for:
  - evidence-1
  - justification
  - what
- id: direct
  selector: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  fn: depositFor(address,address,bytes)
  says: the user can deposit by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: exit
  selector: '0x1b50d902f01ad1e6358fd6116bc115e0a43fe925'
  fn: exit(bytes)
  says: the user exits by a direct call
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08c4b60f, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Shibarium RootChainManager meta-transactions stop for users with real code. The bridge''s RootChainManager
    runs a call for a user who signs it with ECDSA (a meta-transaction). A user whose account takes real code loses
    that route; direct calls such as depositFor still work. Users whose accounts take real code call the bridge
    directly instead of sending signed meta-transactions. INFORMATIONAL PQ-19 (candidate), moved from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

The bridge's RootChainManager runs a call for a user who signs it with ECDSA (a meta-transaction). A user whose account takes real code loses that route; direct calls such as depositFor still work.

## Evidence

- [The code](https://etherscan.io/address/0x1b50d902f01ad1e6358fd6116bc115e0a43fe925#code) (unverified) has executeMetaTransaction with a signer check, and depositFor for direct calls.

## Reviewer notes

### Mechanism

Unverified implementation 0x1b50...e925 behind the proxy, read from selectors and strings. executeMetaTransaction (0x0c53c51c) recovers the user's signature and reverts with 'Signer and signature do not match' unless it is the named user, then runs the call on the user's behalf. The same functions (depositFor, exit) are callable directly. The code has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored operator key: the meta-transaction is checked against the user named in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
