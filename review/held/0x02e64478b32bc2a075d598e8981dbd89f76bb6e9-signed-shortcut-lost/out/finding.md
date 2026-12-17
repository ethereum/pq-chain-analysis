---
id: shroud-02e64478-signed-shortcut-lost
format: 2
title: SHROUD holders with real-code accounts lose permit, keep direct approve
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code loses the signed approval and keeps the
  direct one.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  name: Shroud
  project: shroud
  code: bytecode
  code_url: https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that once an account takes real code, permit stops for it; the holder can still approve directly
  from that account.
evidence_level: bytecode
checks:
- id: name
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  fn: name()(string)
  is: Shroud
  says: the token's name, read from the chain
  for:
  - name
  - what
- id: symbol
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  fn: symbol()(string)
  is: SHROUD
  says: the token's symbol, read from the chain
  for:
  - what
- id: url
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  data: '0x0c55699c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c68747470733a2f2f782e636f6d2f5368726f75645f5072697661637900000000'
  says: a metadata function returns the project's own page, x.com/Shroud_Privacy
  for:
  - project
- id: typehash
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit builds the EIP-2612 digest over the named owner, spender, value, nonce and deadline
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x60015afa'
  says: one static call to the signature-recovery precompile, with all remaining gas forwarded
  for:
  - justification
  - what
- id: invalidsigner
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6325c00723'
  says: the invalid-signer error compiled in its pre-shifted shape; the live call below returns its unshifted selector
  for:
  - evidence-1
  - what
- id: livecheck
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c98bbd9b2e2f07c72e3a300be567f45cec21cf260b7a6ecc9a7c007e68508cbc8645f183c0a45ba11c247a344b1d1243360d77bd6112f57f80772df3f8023a65a'
  reverts_with: '0x4b800e46'
  says: a live permit call whose signature recovers another key reverts with the invalid-signer error naming the
    recovered address and the owner
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6024359033610e1056'
  says: the direct approve entry reads the spender and the caller, and jumps into the same approval code permit
    uses
  for:
  - action
  - justification
  - what
- id: shared
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6103249350610e1056'
  says: after the owner check passes, permit jumps into the same approval code as the direct approve
  for:
  - notes
- id: erc1271
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 interface selector appears in neither compiled shape, so permit never asks the holder's account
  for:
  - notes
- id: delegation
  ref: https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md
  says: 'the study''s own description of the change: the precompile still answers an account whose code is a 7702
    delegation'
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The SHROUD token lets a holder approve a spender by permit signature instead of a transaction. Permit recovers the signer and reverts unless it is the holder named in the call. A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.

## Evidence

- [The token's code](https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code) recovers the signer in permit and reverts with an invalid-signer error when it differs from the holder named in the call.
- [What the change does](https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md): the signature-recovery precompile stops answering an account holding real code; a 7702 delegation still gets an answer.

## Reviewer notes

### Mechanism

Permit (selector 0xd505accf) checks the deadline against the block timestamp, then increments the nonce stored for the owner named in the call and builds the EIP-712 digest over the permit typehash 0x6e71edae...6126c9 with that owner, the spender, the value, the nonce and the deadline. It recovers the signer through the runtime code's only static call, to the signature-recovery precompile, with all remaining gas forwarded (bytes 60015afa). The recovered address is compared with the owner argument; a difference reverts with the invalid-signer error (0x4b800e46, compiled pre-shifted as PUSH4 0x25c00723 before the left shift), and a match jumps into the same allowance-writing code that the direct approve entry reaches with the caller as owner. Under the change, an account holding real code gets no answer from the precompile, so permit reverts for that holder; the account itself can still call approve. An EIP-7702 delegation keeps its answer. The direct approve path has no pause or role gate before the allowance write.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders whose accounts have code: the interface's selector is present in neither compiled shape in the runtime code.
- Ruled out: A second signed path: the runtime code holds one static call, the recovery inside permit, and only permit reaches it.
- Ruled out: A fixed gas amount on the recovery: the precompile call forwards all remaining gas, so recoveries do not starve today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
