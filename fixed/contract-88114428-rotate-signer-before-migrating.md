---
id: contract-88114428-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The stored signer account has no code and passes the signature check; an owner-guarded call is read.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  code: bytecode
  code_url: https://etherscan.io/address/0x88114428e17f749ea8d89d8fdee7efbd74bfc220#code
  proxy_of: '0xb4b9761e2ac4983f0641af4879f93d415e541704'
  copies: 2
  family: f146d3c33ddd9f15c79270ba7ab53e9a
  upgradeable: 'yes'
  admin: '0xded0a7611f326256df21e1f73a2dee4ac3733d8d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  storage: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b4b9761e2ac4983f0641af4879f93d415e541704'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - evidence-1
- id: entry
  bytecode: '0xb4b9761e2ac4983f0641af4879f93d415e541704'
  has: 631feae0ca
  says: the implementation's code contains a PUSH4 of selector 0x1feae0ca
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000101'
  is: '0x00000000000000000000000539096b6ea5cf801cb7c34b810bac83340201ef8d'
  says: slot 0x101 of the proxy holds the account 0x39096b6e... in its low 160 bits
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x39096b6ea5cf801cb7c34b810bac83340201ef8d'
  is: empty
  says: the account in slot 0x101 has no code
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x39096b6ea5cf801cb7c34b810bac83340201ef8d'
  is: 0
  says: the account in slot 0x101 has sent no transaction
  for:
  - evidence-2
  - what
- id: base-own
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173a43951e6dbce0691b49041f63922a5b321d0e97940efd89617fe00029164a875dbb94a183a924824cd0f185c3188794524172619e1928a2c566fb6c9334cbb1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: with the stored signer unchanged, a signature by the throwaway key reverts with invalid signature
  for:
  - notes
- id: diff-own
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173a43951e6dbce0691b49041f63922a5b321d0e97940efd89617fe00029164a875dbb94a183a924824cd0f185c3188794524172619e1928a2c566fb6c9334cbb1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x88114428e17f749ea8d89d8fdee7efbd74bfc220':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000101': '0x000000000000000000000005e8169f3a9fccee9be581080d7701189ee603dad1'
  reverts_with: price is insufficient
  says: with slot 0x101 set to the throwaway key's account, the same call passes the signature check and reverts
    at a later guard
  for:
  - justification
  - what
- id: diff-other
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411545364decb308a0e92ded5601ca7ff231c2dcb30d6966e04dfd8b02a1c2574a21d888fb9de370a501bb15e224f7f25d5626003c2ae927006c822226540af5ed1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x88114428e17f749ea8d89d8fdee7efbd74bfc220':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000101': '0x000000000000000000000005e8169f3a9fccee9be581080d7701189ee603dad1'
  reverts_with: invalid signature
  says: under the same override, another key's signature reverts with invalid signature
  for:
  - justification
  - what
- id: stub-other
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411545364decb308a0e92ded5601ca7ff231c2dcb30d6966e04dfd8b02a1c2574a21d888fb9de370a501bb15e224f7f25d5626003c2ae927006c822226540af5ed1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x88114428e17f749ea8d89d8fdee7efbd74bfc220':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000101': '0x000000000000000000000005e8169f3a9fccee9be581080d7701189ee603dad1'
    '0xe8169f3a9fccee9be581080d7701189ee603dad1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: invalid signature
  says: with ERC-1271 magic-returning code at the stored signer, another key's signature still reverts
  for:
  - what
- id: stub-own
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173a43951e6dbce0691b49041f63922a5b321d0e97940efd89617fe00029164a875dbb94a183a924824cd0f185c3188794524172619e1928a2c566fb6c9334cbb1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x88114428e17f749ea8d89d8fdee7efbd74bfc220':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000101': '0x000000000000000000000005e8169f3a9fccee9be581080d7701189ee603dad1'
    '0xe8169f3a9fccee9be581080d7701189ee603dad1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: price is insufficient
  says: under the same override, the stored signer's own signature reaches the later guard
  for:
  - what
- id: price-slot
  storage: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000ff'
  is: '0x0000000000000000000000000000001d6329f1c35ca4bfabb9f5610000000000'
  says: slot 0xff reads 10^40
  for:
  - what
- id: later-guard
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x1feae0ca000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002aabb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173a43951e6dbce0691b49041f63922a5b321d0e97940efd89617fe00029164a875dbb94a183a924824cd0f185c3188794524172619e1928a2c566fb6c9334cbb1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x88114428e17f749ea8d89d8fdee7efbd74bfc220':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000101': '0x000000000000000000000005e8169f3a9fccee9be581080d7701189ee603dad1'
        '0x00000000000000000000000000000000000000000000000000000000000000ff': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: mintable count is insufficient
  says: with slot 0xff also set to zero, the call reaches a further guard and reverts with mintable count is insufficient
  for:
  - notes
- id: owner-slot
  storage: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000c9'
  is: '0x0000000000000000000000003aca7b40ad58d13fb5f5d6420aae0595012e7833'
  says: 'slot 0xc9 of the proxy holds the account 0x3aca7b40... '
  for:
  - notes
- id: owner-code
  code: '0x3aca7b40ad58d13fb5f5d6420aae0595012e7833'
  is: empty
  says: the account in slot 0xc9 has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x3aca7b40ad58d13fb5f5d6420aae0595012e7833'
  min: 1
  says: the account in slot 0xc9 has sent transactions
  for:
  - notes
- id: setter-sel
  bytecode: '0xb4b9761e2ac4983f0641af4879f93d415e541704'
  has: 636c19e783
  says: the implementation's code contains a PUSH4 of selector 0x6c19e783
  for:
  - notes
- id: setter-owner
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x6c19e783000000000000000000000000cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd'
  from: '0x3aca7b40ad58d13fb5f5d6420aae0595012e7833'
  is: 0x
  says: a call with selector 0x6c19e783 from the account in slot 0xc9 does not revert
  for:
  - justification
- id: setter-stranger
  call: '0x88114428e17f749ea8d89d8fdee7efbd74bfc220'
  data: '0x6c19e783000000000000000000000000cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'the same call from another account reverts with Ownable: caller is not the owner'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x88114428, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer account has no code and passes the signature check; an
    owner-guarded call is read. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is backed: slot 0x101 pair (diff-own/diff-other) with code/nonce reads, owner-guard pair, and the unread setter and later guards stated as open questions of a candidate."
  claims: "9abc0e3b18d58a950938bf43f844355ef108c4ea71357a022a009c47093aa3d1"
related: []
---

## What happens

A call with selector 0x1feae0ca passes its signature check for the account in slot 0x101, which has no code and sent no transaction. With that account's signature it then reverts with 'price is insufficient'.

## Evidence

- [Implementation code](https://etherscan.io/address/0xb4b9761e2ac4983f0641af4879f93d415e541704#code) contains selector 0x1feae0ca.
- [Signer account](https://etherscan.io/address/0x39096b6ea5cf801cb7c34b810bac83340201ef8d) has no code and sent no transaction.

## Reviewer notes

### Mechanism

entry shows the selector; signer-slot, diff-own and diff-other show the signature is checked against slot 0x101; stub-other shows a stub with the ERC-1271 magic value at the stored signer does not make another key's signature pass; later-guard shows a further guard after slot 0xff; setter-owner and setter-stranger show a call with selector 0x6c19e783 passes from the account in slot 0xc9 and reverts for a stranger.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: stub-other shows another key's signature still reverts with a stub at the signer.

### Questions

- What selector 0x6c19e783 writes is not read by a call: whether it replaces the account in slot 0x101 is unread.
- The guards after the signature check (slot 0xff, a count guard) are read only as revert messages: whether the path can ever succeed is unread.
- The owner in slot 0xc9 and the proxy admin are not shown to be able to reach the setter beyond the guard read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
