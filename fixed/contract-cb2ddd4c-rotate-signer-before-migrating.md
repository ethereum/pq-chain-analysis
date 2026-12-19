---
id: contract-cb2ddd4c-rotate-signer-before-migrating
format: 2
title: Mint signer should be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Mint signatures match one stored signer; the setter's guard is the owner address read.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d#code
  proxy_of: '0xc7709657e221dbd743954829138b2b9e2844fda2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x720fe3f66598b09dcb7ef27da648a504e6d60f0d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  is: contract
  says: the address runs contract code
  for:
  - notes
- id: impl-slot
  storage: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c7709657e221dbd743954829138b2b9e2844fda2'
  says: the address's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: sel-mint
  selector: '0xc7709657e221dbd743954829138b2b9e2844fda2'
  fn: mint(address,uint256,uint256,uint256,uint256,bytes)
  says: the implementation carries the selector of a six-argument mint ending in a bytes signature
  for:
  - what
- id: sel-set
  selector: '0xc7709657e221dbd743954829138b2b9e2844fda2'
  fn: setSignerAddress(address)
  says: the implementation carries the selector of setSignerAddress(address)
  for:
  - evidence-2
- id: signer
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  fn: getSignerAddress()(address)
  is: '0x84c3846f50fa1df9ba6d87b51a9e36f17a29ac95'
  says: the stored signer address reads this value
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x84c3846f50fa1df9ba6d87b51a9e36f17a29ac95'
  is: empty
  says: the stored signer address has no code
  for:
  - evidence-1
  - what
- id: signer-nonce
  nonce: '0x84c3846f50fa1df9ba6d87b51a9e36f17a29ac95'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - evidence-1
  - what
- id: accept
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x25aabd070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416b29625ea1ca505c3fdedd61ec87268271d906aaa22b5d9966c715d298d06722636a1822758a3dabb932f569e30133d450f9474a26449555242b41dadb3901321b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the signer slot set to the address of the key that signed the mint arguments, the mint call does not
    revert
  for:
  - justification
  - what
- id: reject
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x25aabd070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416b29625ea1ca505c3fdedd61ec87268271d906aaa22b5d9966c715d298d06722636a1822758a3dabb932f569e30133d450f9474a26449555242b41dadb3901321b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Invalid signature
  says: the same call against the stored signer reverts with Invalid signature
  for:
  - justification
  - what
- id: stub-same
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x25aabd070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416b29625ea1ca505c3fdedd61ec87268271d906aaa22b5d9966c715d298d06722636a1822758a3dabb932f569e30133d450f9474a26449555242b41dadb3901321b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid signature
  says: with ERC-1271-answering code at the stored signer, the same call from another key's signature still reverts
    with Invalid signature
  for:
  - what
- id: nocode-same
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x25aabd070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416b29625ea1ca505c3fdedd61ec87268271d906aaa22b5d9966c715d298d06722636a1822758a3dabb932f569e30133d450f9474a26449555242b41dadb3901321b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000005555555555555555555555555555555555555555'
  reverts_with: Invalid signature
  says: with no code at that same stored signer, the call reverts the same way
  for:
  - what
- id: stub-magic
  call: '0x5555555555555555555555555555555555555555'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: paused
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: pause-guard
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x25aabd070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416b29625ea1ca505c3fdedd61ec87268271d906aaa22b5d9966c715d298d06722636a1822758a3dabb932f569e30133d450f9474a26449555242b41dadb3901321b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xd93c0665'
  says: with the pause flag set and the signer slot as in the accepted call, the mint call reverts with the pause
    error
  for:
  - what
- id: owner
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  fn: owner()(address)
  is: '0x13ab0aee24e7de735d8f0cd881855b12acecdc2e'
  says: the owner address reads this value
  for:
  - evidence-2
- id: owner-code
  code: '0x13ab0aee24e7de735d8f0cd881855b12acecdc2e'
  is: contract
  says: the owner address has contract code
  for:
  - notes
- id: set-guard
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  fn: setSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: the setter reverts for a caller other than the owner with the not-the-owner error
  for:
  - evidence-2
  - justification
- id: set-owner
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  from: '0x13ab0aee24e7de735d8f0cd881855b12acecdc2e'
  says: the same setter call from the owner address does not revert
  for:
  - evidence-2
- id: rotate
  call: '0x6666666666666666666666666666666666666666'
  data: '0x00000000'
  is: '0x0000000000000000000000000707070707070707070707070707070707070707'
  override:
    '0x6666666666666666666666666666666666666666':
      code: '0x7f046dc166000000000000000000000000000000000000000000000000000000006000527f00000000000000000000000007070707070707070707070707070707070707076004526000600060246000600073cb2ddd4c5f56fe60f86e22473788888cb3eb296d5af1507f1a296e0200000000000000000000000000000000000000000000000000000000600052602060006004600073cb2ddd4c5f56fe60f86e22473788888cb3eb296d5afa5060206000f3'
    '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x0000000000000000000000006666666666666666666666666666666666666666'
  says: an account in the owner slot calls the setter and the stored signer then reads the new address
  for:
  - justification
- id: sel-admin
  selector: '0xc7709657e221dbd743954829138b2b9e2844fda2'
  fn: mintByAdmin(address,uint256)
  says: the implementation carries the selector of mintByAdmin(address,uint256)
  for:
  - notes
- id: admin-guard
  call: '0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d'
  fn: mintByAdmin(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: mintByAdmin reverts for a caller other than the owner with the not-the-owner error
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint signatures match one stored signer; the setter''s guard is the owner
    address read. (candidate); the refuter was unsure, with these remarks the reader accepted as wording or stated
    limits: rechecked-later: implementation unverified, cannot tell whether already-issued mint signatures exist
    that a signer migration would void (PQ-15 vs notice).'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: signer/signer-code/signer-nonce (stored signer, no code, nonce 0), accept/reject (mint passes only when the slot holds the signing key), stub-same/nocode-same (code at the signer changes nothing), paused false and pause-guard, set-guard/set-owner/rotate (owner-guarded setter replaces the signer), admin-guard. Mint path is stated from what was read (open under the signer, unpaused); the owner's reach to the setter and mintByAdmin stay stated open questions of a candidate."
  claims: "a336efa07aa740ca44f5ef8c526627bb97f5a95cefa5b84a1b5e933d2b67e897"
related: []
---

## What happens

The signed mint function checks its signature against the stored signer address. The stored signer is an address with no code that has sent no transactions. ERC-1271-answering code at the stored signer does not change the invalid-signature revert. The pause flag reads false.

## Evidence

- [Signer read](https://etherscan.io/address/0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d#readProxyContract): the stored signer address has no code and no transactions.
- [Setter](https://etherscan.io/address/0xcb2ddd4c5f56fe60f86e22473788888cb3eb296d#writeProxyContract) reverts for a caller that is not the owner address read.

## Reviewer notes

### Mechanism

The proxy runs the implementation (impl-slot). The mint call is accepted when the signer slot holds the signing key's address and rejected against the stored signer (accept, reject); the pause flag guards it (pause-guard). The setter is owner-guarded and replaces the signer for an account in the owner slot (set-guard, rotate).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: stub-same and nocode-same revert alike.
- Ruled out: mintByAdmin: a caller other than the owner reverts with the not-the-owner error (sel-admin, admin-guard).

### Questions

- Does the owner address read (a contract, owner-code) have a way to call the setter? Not read here.
- Can the owner address read reach mintByAdmin? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
