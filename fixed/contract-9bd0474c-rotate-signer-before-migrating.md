---
id: contract-9bd0474c-rotate-signer-before-migrating
format: 2
title: Room share contract's signer key must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: New rooms stop if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c'
  code: bytecode
  code_url: https://etherscan.io/address/0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c#code
  proxy_of: '0x67e68c27ba24c8bff087ea1d578ef755abba70c4'
  copies: 2
  family: 949b48679499cffa6c95debc9ca89c36
  upgradeable: 'yes'
  admin: '0x66d2a6236d571479b926d7e387ea5f9b280f9535'
value:
  usd: 3187
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c'
  fn: signer()(address)
  is: '0x4f39a9fc358daef361badf7cafb22c7421c5d2b9'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x4f39a9fc358daef361badf7cafb22c7421c5d2b9'
  is: empty
  says: the signer is a plain key account
  for:
  - what
- id: owner
  call: '0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c'
  fn: owner()(address)
  is: '0xcb1d410a7a6c16d4a11f190aa35626143a0af06b'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xcb1d410a7a6c16d4a11f190aa35626143a0af06b'
  min: 1
  says: the owner key has sent transactions
  for:
  - notes
- id: setsig
  selector: '0x67e68c27ba24c8bff087ea1d578ef755abba70c4'
  fn: setSigner(address)
  says: setSigner exists in the code that runs here
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrec
  bytecode: '0x67e68c27ba24c8bff087ea1d578ef755abba70c4'
  has: 604051602081039080840390855afa
  says: the ecrecover call forwards all gas
  for:
  - what
- id: tx
  tx: '0xae82935def3160c17a49a5cf09dbc8be9018ae278d103e52c483f8497a56632d'
  to: '0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c'
  ok: true
  says: a user's signed share call succeeded
  for:
  - evidence-1
  - what
- id: room-branch
  bytecode: '0x67e68c27ba24c8bff087ea1d578ef755abba70c4'
  has: 866020015160001415611d1257
  says: a non-zero room id jumps past the signature check
  for:
  - what
- id: create-open
  call: '0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c'
  data: '0xd7a868bc00000000000000000000000000000000000000000000000000000000000003e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1234567890123456789012345678901234567891'
  reverts_with: 'ECDSA: invalid signature'
  says: a room creation call still reaches the signature check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9bd0474c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signature gates only creating a new room (0xd7a868bc with room id 0); buying shares
    in existing rooms needs no signature, and room creation is still open at the pinned block. The card should say
    a key migration stops new rooms, not share calls (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy (implementation 0x67e68c27, unverified): creating a new room (selector 0xd7a868bc with
    room id 0) needs a signature from the signer in slot 0x168 (no ERC-1271, all gas); buying shares in an existing
    room needs none. The owner (live key) can replace the signer with setSigner. Re-rated from LOW to INFORMATIONAL
    PQ-17. The refuter''s objection is taken: the card now says only room creation needs the signature. Holds 1.77
    ETH (whose open). Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run hold: one stored EOA signer gates room creation (cited tx is a room-0 creation, signer unchanged since that block), setSigner exists and is owner-guarded, owner is a live EOA; INFORMATIONAL PQ-17 with liveness impact follows the rules."
  claims: "253b95c658e1f8a2b87912f497ffd66f47c53b01c41057bd4e67c9c078c2cafa"
related: []
---

## What happens

This contract needs a signature from one stored signer key to create a new room; buying shares in an existing room needs none. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- [A user's call](https://etherscan.io/tx/0xae82935def3160c17a49a5cf09dbc8be9018ae278d103e52c483f8497a56632d) carries a signature that recovers to the stored signer.
- The [code](https://etherscan.io/address/0x67e68c27ba24c8bff087ea1d578ef755abba70c4#code) has setSigner, callable by the owner, which replaces the stored signer.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified implementation 0x67e68c27. Selector 0xd7a868bc (five arguments, the last a bytes signature) recovers a signature with ecrecover, forwarding all gas (DUP6 GAS STATICCALL), and the recovered address is the stored signer (slot 0x168, read by signer()). setSigner(address) (0x6c19e783) is guarded by the owner check and writes slot 0x168. The owner is an EOA with 122 transactions; the signer EOA has never sent one. Read from a decompilation; the exact message signed is not established.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas for the recovery: the only STATICCALL with a stack address in the precompile pattern passes GAS.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
