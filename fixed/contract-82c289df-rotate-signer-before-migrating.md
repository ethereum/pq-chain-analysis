---
id: contract-82c289df-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: One stored account's signature is the one accepted, and that account holds no code today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  code: bytecode
  code_url: https://etherscan.io/address/0x82c289df678dd3a0a7ff16b786acab626605a43d#code
  proxy_of: '0xb786684e16d60b1e8bb7789810098dab833fe91f'
  copies: 2
  family: 21fa5cb6e936b3bbe215d7296f7c336e
  upgradeable: 'yes'
  admin: '0xe9e55774070082d2453787eaef29263b57f89fe6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the stored signer through the setter its owner can call, before its account takes real code.
evidence_level: bytecode
checks:
- id: own
  call: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000051697f5cb6a959059dcfbe4396044dcbdc7c061700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000018181000000000000000000000000000280a3000000000000000000000000000000000000000000000000000000000000c86600000000000000000000000004b8eb06000000000000000000000000094c06060000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e82c289df678dd3a0a7ff16b786acab626605a43d0000000000000000000000000000d9f40000000000000000000000000000000000000000000000000000000000000000006aeab6da00000000000000000000000000000000000000007d9d2a48dbdebaaea668e119988ecdc2a00a5d71e08b0d5046b97688bafd7e1f57c4aaf5dd3b298cecba8839e5058018e296afb54eb1b9862fed599af657d9c91b00000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x82c289df678dd3a0a7ff16b786acab626605a43d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000009f8c47714077ce9c14a6c3ca243eb4036bc33842'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000006aeab6da00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: with a throwaway key stored as the signer, a call signed by that key returns a result with no failure flag
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000051697f5cb6a959059dcfbe4396044dcbdc7c061700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000018181000000000000000000000000000280a3000000000000000000000000000000000000000000000000000000000000c86600000000000000000000000004b8eb06000000000000000000000000094c06060000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e82c289df678dd3a0a7ff16b786acab626605a43d0000000000000000000000000000d9f40000000000000000000000000000000000000000000000000000000000000000006aeab6da0000000000000000000000000000000000000000a802817f0001f539ef00ebd63e61b106e25a90739237c0ad8e1c12dc573afcd9695e05d44d78ea999f19c0d5866d27fd96f94d5dcf9edd3302b51ea59303d2081b00000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x82c289df678dd3a0a7ff16b786acab626605a43d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000009f8c47714077ce9c14a6c3ca243eb4036bc33842'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the same call signed by another key returns 1 in its validation data
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  slot: '0x2'
  is: '0x000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  says: the account stored in slot 2 today
  for:
  - justification
  - what
- id: signer-code
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  says: the stored account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the stored account has sent no transactions
  for:
  - what
- id: admin-slot
  storage: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000e9e55774070082d2453787eaef29263b57f89fe6'
  says: the proxy admin slot holds this account
  for:
  - action
- id: set-admin
  call: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  data: '0x8459a93d000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  from: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  is: 0x
  says: the call does not revert from the admin account
  for:
  - action
  - what
- id: set-stranger
  call: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  data: '0x8459a93d000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: the same call from a stranger reverts
  for:
  - action
  - what
- id: setter-body
  bytecode: '0xb786684e16d60b1e8bb7789810098dab833fe91f'
  has: 5b6106fb61087a565b600280546001600160a01b0319166001600160a01b03831690811790915560
  says: the code behind the proxy has a body that calls a guard, then reads slot 2, replaces its low 20 bytes and
    stores it back
  for:
  - action
  - what
- id: owner-is-admin
  call: '0x82c289df678dd3a0a7ff16b786acab626605a43d'
  fn: owner()(address)
  is: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  says: owner() returns the account held in the proxy admin slot
  for:
  - action
  - what
- id: dispatch
  bytecode: '0xb786684e16d60b1e8bb7789810098dab833fe91f'
  has: 638459a93d1461028f57
  says: the dispatcher routes selector 0x8459a93d to the offset that jumps to the setter body
  for:
  - action
  - what
- id: owner-gate
  bytecode: '0xb786684e16d60b1e8bb7789810098dab833fe91f'
  has: '336108ac7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  says: the guard at 0x87a compares the caller with the owner in the ERC-7201 owner slot; it recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x82c289df, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3: the author''s dispatch check shows only the jump to 0x028f; the link to the setter body
    is shown by my stub-chain check (wording is fine)'
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: One stored account''s signature is the one accepted, and that account holds
    no code today. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: what-3: the author''s dispatch check shows only the jump to 0x028f; the link to the setter body is shown
    by my stub-chain check (wording is fine).'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The own/other override pair on slot 2 backs the signer differential; signer code/nonce and set-admin/set-stranger/setter-body back the rest."
  claims: "c4c2f328ba806b65f43df0e0c6e8aa7dd5c107d76e1fc7d427950ceecf23ccc5"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0xe9e5...9fe6 (owner-is-admin) calls 0x8459a93d directly; the function passes a plain caller check against the owner slot and writes the new signer into slot 2 without any signature being recovered (dispatch, setter-body, owner-gate, set-admin, set-stranger). No check shows that the owner is live; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

A call signed by the stored account gives a different result than one signed by another key. The stored account has no code and has sent no transactions. Selector 0x8459a93d does not revert from the owner account, reverts from a stranger, and its code stores an address in slot 2.

## Evidence

- [Code page](https://etherscan.io/address/0x82c289df678dd3a0a7ff16b786acab626605a43d#code): the stored account's signature gives a different result than another key's.

## Reviewer notes

### Mechanism

own and other: one call at the block with the stored account replaced by a throwaway key, differing in the signature (own: the throwaway key's, other: another key's). signer-slot shows the account stored today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Which other functions of this code check signatures is unread.

### Questions

- Which other functions of this code check signatures is unread.
- How the owner account reaches the setter is unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: 0x8459a93d replaces the key by a direct caller-checked call.
