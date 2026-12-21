---
id: contract-6ef4276f-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored account
status: candidate
severity: INFORMATIONAL
justification: The signed call needs a signature from one stored account; the owner can set that account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Queue a new attestor with queueAttestorRotation before the attestor's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  is: contract
  bytes: 21640
  says: the address has 21,640 bytes of code
  for:
  - evidence-1
- id: sel-submit
  selector: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: submitHedgeAttestation(uint256,uint256,uint256,uint256,string,uint256,bytes32,bytes)
  says: the code has the selector of submitHedgeAttestation
  for:
  - evidence-1
  - what
- id: sel-getter
  selector: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: hedgeAttestor()
  says: the code has the selector of hedgeAttestor
  for:
  - what
- id: sel-set
  selector: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: setHedgeAttestor(address)
  says: the code has the selector of setHedgeAttestor
  for:
  - what
- id: sel-queue
  selector: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: queueAttestorRotation(address)
  says: the code has the selector of queueAttestorRotation
  for:
  - action
- id: sel-owner
  selector: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: owner()
  says: the code has the selector of owner
  for:
  - what
- id: no-1271
  bytecode: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: att-zero
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: hedgeAttestor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: hedgeAttestor reads the zero address
  for:
  - what
- id: att-slot
  storage: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  slot: '0xd'
  is: '0x0'
  says: storage slot 13 reads zero
  for:
  - what
- id: att-slot-getter
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: hedgeAttestor()(address)
  is: '0x79A1B3a6cE45ee9f15cc5C59a746C118dF2CE077'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  says: with slot 13 set to a throwaway account, hedgeAttestor returns that account
  for:
  - what
- id: own
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0x75afa5ed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006afd0f87abababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f02841a7413058f4b47c92ba0586e21b8c2a04d2794899714fa0ee8fe5668e609ba7812d84360ee64d4f48ba8a26db7b6568b39bd7e8804827b04b64d1a9e711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x79A1B3a6cE45ee9f15cc5C59a746C118dF2CE077'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  is: 0x
  says: with the throwaway account in slot 13, a call from it with its own signature does not revert
  for:
  - justification
  - what
- id: other
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0x75afa5ed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006afd0f87abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a7a810b6c9655d1a5022a19477f615b831cb505cfe89f50adf7543921d906cc77e77e53eb3caebfe2aae987387a323dcd9b76ac7b0721ce2f8abe86baf4be8811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x79A1B3a6cE45ee9f15cc5C59a746C118dF2CE077'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  reverts: true
  says: the same call with another key's signature reverts
  for:
  - justification
  - what
- id: stranger
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0x75afa5ed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006afd0f87abababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f02841a7413058f4b47c92ba0586e21b8c2a04d2794899714fa0ee8fe5668e609ba7812d84360ee64d4f48ba8a26db7b6568b39bd7e8804827b04b64d1a9e711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  reverts: true
  says: the same call with the throwaway account's signature from another caller reverts
  for:
  - what
- id: unset
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0x75afa5ed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000006afd0f87abababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410f02841a7413058f4b47c92ba0586e21b8c2a04d2794899714fa0ee8fe5668e609ba7812d84360ee64d4f48ba8a26db7b6568b39bd7e8804827b04b64d1a9e711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x79A1B3a6cE45ee9f15cc5C59a746C118dF2CE077'
  reverts: true
  says: as the chain stands, with slot 13 at zero, the same call reverts
  for:
  - notes
- id: owner-read
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  fn: owner()(address)
  is: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
  says: owner returns the account the tool names as admin
  for:
  - what
- id: owner-code
  code: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
  min: 600
  says: the owner account has sent at least 600 transactions
  for:
  - evidence-2
- id: set-owner
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0xe5df11a400000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  from: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
  is: 0x
  says: from the owner, setHedgeAttestor with a throwaway account does not revert
  for:
  - justification
  - what
- id: set-stranger
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0xe5df11a400000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: from another account, the same call reverts
  for:
  - justification
  - what
- id: queue-owner
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0xa3118f8800000000000000000000000000000000000000000000000000000000000000bb'
  from: '0xc82a59594560a3010f336ebe2e9cc4794dcd46cf'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  is: 0x
  says: with slot 13 set, queueAttestorRotation from the owner does not revert
  for:
  - action
- id: queue-stranger
  call: '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41'
  data: '0xa3118f8800000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000079a1b3a6ce45ee9f15cc5c59a746c118df2ce077'
  reverts: true
  says: with slot 13 set, queueAttestorRotation from another account reverts
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6ef4276f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call needs a signature from one stored account; the owner can
    set that account. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other/stranger/unset pairs with the slot 13 override, att-zero, set-owner/set-stranger and owner-code/nonce settle every sentence; the open questions are stated."
  claims: "6f2b6ab29e120c300e2becc2f7a513df0fd788e525dbb0b90a0f7b7e793f7215"
related: []
---

## What happens

With a throwaway account in the slot hedgeAttestor reads, a call to the signed function from that account passes with its signature and reverts with another key's. The slot reads zero, and the owner, an account with no code, can call setHedgeAttestor.

## Evidence

- [The 21,640-byte code](https://etherscan.io/address/0x6ef4276fc86d0bf3dcc0321eea18fbe6400e9d41#code) has the signed function's selector.
- [The owner account](https://etherscan.io/address/0xc82a59594560a3010f336ebe2e9cc4794dcd46cf) has no code and has sent at least 600 transactions.

## Reviewer notes

### Mechanism

own, other, stranger and unset change one variable each: the signature, the caller, the stored account. att-slot-getter ties the slot to hedgeAttestor. set-owner and set-stranger show the guard of the setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 selector in the code: absent (no-1271).

### Questions

- What the signed call writes after the signature passes is not read.
- Whether an attestor is set later by the owner is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
