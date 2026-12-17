---
id: contract-55815367-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signed call is checked against one account stored in slot 6, whose key signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55815367381d776ff2b0d785934be65ac1de6908'
  code: bytecode
  code_url: https://etherscan.io/address/0x55815367381d776ff2b0d785934be65ac1de6908#code
  copies: 2
  family: ee4c9cb69e6725652c4b4d4fec659b74
  upgradeable: 'no'
  admin: '0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0x55815367381d776ff2b0d785934be65ac1de6908'
  is: contract
  bytes: 8701
  says: the address holds 8,701 bytes of runtime code
  for:
  - notes
- id: sel-sig
  bytecode: '0x55815367381d776ff2b0d785934be65ac1de6908'
  has: 915394eb
  says: the runtime code contains the 4-byte value 0x915394eb
  for:
  - evidence-1
  - what
- id: sel-set
  bytecode: '0x55815367381d776ff2b0d785934be65ac1de6908'
  has: b0129f5e
  says: the runtime code contains the 4-byte value 0xb0129f5e
  for:
  - notes
- id: signer
  storage: '0x55815367381d776ff2b0d785934be65ac1de6908'
  slot: '0x6'
  is: '0x882562ca614e78ff9834850e04686c6f5ac57a18'
  says: storage slot 6 reads the account 0x882562ca614e78ff9834850e04686c6f5ac57a18
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x882562ca614e78ff9834850e04686c6f5ac57a18'
  is: empty
  says: the account in slot 6 has no code
  for:
  - evidence-1
  - what
- id: signer-nonce
  nonce: '0x882562ca614e78ff9834850e04686c6f5ac57a18'
  is: 8
  says: the account in slot 6 has sent 8 transactions
  for:
  - evidence-2
  - what
- id: own
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0x915394eb00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e04272514e37c24c7cee8e6e95437c5d3ed8b66947857d8db7261c0eac6af15fa276e9740c1e5a2a32559cf83b3ebdbb1cc6bce8e027633a8ff1e4cd3817ab41d0000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x55815367381d776ff2b0d785934be65ac1de6908':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000ac9706901bc16951219f196ef08824a90fbd1013'
  is: 0x
  says: with a test key's address written into slot 6, a call with selector 0x915394eb carrying that key's signature
    does not revert
  for:
  - justification
  - what
- id: other
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0x915394eb00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e01292108e343124a47fdd804cb0308d45bb5b494002e85493eaba563cd7189a7a32abd407852fcbf003176f19901d46216e2901cd027870829567cfb750e1e119000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x55815367381d776ff2b0d785934be65ac1de6908':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000ac9706901bc16951219f196ef08824a90fbd1013'
  reverts_with: invalid signature
  says: with the same slot 6, the same call carrying another key's signature reverts with 'invalid signature'
  for:
  - justification
  - what
- id: base
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0x915394eb00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e04272514e37c24c7cee8e6e95437c5d3ed8b66947857d8db7261c0eac6af15fa276e9740c1e5a2a32559cf83b3ebdbb1cc6bce8e027633a8ff1e4cd3817ab41d0000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: invalid signature
  says: without the override, the test key's signature reverts with 'invalid signature'
  for:
  - notes
- id: stub
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0x915394eb00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e01292108e343124a47fdd804cb0308d45bb5b494002e85493eaba563cd7189a7a32abd407852fcbf003176f19901d46216e2901cd027870829567cfb750e1e119000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x55815367381d776ff2b0d785934be65ac1de6908':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000000000000000000000000000000000000000057a1'
    '0x00000000000000000000000000000000000057a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: invalid signature
  says: with code returning the ERC-1271 magic value at the slot 6 address, the other key's signature still reverts
  for:
  - notes
- id: owner
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  fn: owner()(address)
  is: '0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16'
  says: owner() reads 0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16
  for:
  - what
- id: set-owner
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0xb0129f5e0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16'
  is: 0x
  says: a call with selector 0xb0129f5e and one address argument does not revert when sent from the owner
  for:
  - what
- id: set-stranger
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  data: '0xb0129f5e0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: caller is not the owner
  says: 'the same call from another address reverts with ''Ownable: caller is not the owner'''
  for:
  - what
- id: owner-code
  code: '0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x737dce2a6fe6de0f17c2b0dcfa39c9c00bef2d16'
  is: 93
  says: the owner account has sent 93 transactions
  for:
  - notes
- id: supply
  call: '0x55815367381d776ff2b0d785934be65ac1de6908'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x55815367, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call is checked against one account stored in slot 6, whose key
    signs. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: slot 6 account, its empty code and 8 nonce (signer, signer-code, signer-nonce); the own/other override pair (slot 6 = test key; that key's signature passes, another key's reverts 'invalid signature'; base without override reverts); totalSupply 0; owner() and the set-owner/set-stranger guard on 0xb0129f5e. The title and justification say only that the signature is checked against the account in slot 6, which the pair shows. The card states what it reads and leaves who can replace the signer and the live/dormant state of the signed path as stated open questions of a candidate (rule 6)."
  claims: "b66b15a72cbd71c90fa2a64e19ef0a80bf774ce43bb2a0ca13ff2e055cefae9c"
related: []
---

## What happens

Slot 6 holds an account with no code that has sent 8 transactions. With a test key in slot 6, a call with selector 0x915394eb passes for that key's signature and reverts for another key's. Total supply reads 0. The owner's call with selector 0xb0129f5e does not revert; a stranger's does.

## Evidence

- [Runtime code](https://etherscan.io/address/0x55815367381d776ff2b0d785934be65ac1de6908#code) contains the selector 0x915394eb; slot 6 reads an account with no code.
- [The slot 6 account](https://etherscan.io/address/0x882562ca614e78ff9834850e04686c6f5ac57a18) has sent 8 transactions.

## Reviewer notes

### Mechanism

Checks own and other change one variable, the signature, with a test key's address in slot 6: own does not revert, other reverts with 'invalid signature'; base shows the stored account in slot 6 is not the test key. Check stub shows an address in slot 6 with code that returns the ERC-1271 magic value does not make the other key's signature pass. Checks set-owner and set-stranger show the owner guard on selector 0xb0129f5e.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a pass through ERC-1271 for a signer with code: check stub, with the other key's signature, still reverts.

### Questions

- What the call with selector 0xb0129f5e writes, and so whether it replaces the account in slot 6, is not shown by a check.
- Other signed entries, a direct call that does the same, and who can reach the owner are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
