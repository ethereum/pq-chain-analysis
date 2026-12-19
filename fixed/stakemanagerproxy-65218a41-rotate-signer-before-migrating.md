---
id: stakemanagerproxy-65218a41-rotate-signer-before-migrating
format: 2
title: Shibarium validators must rotate signer keys before they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a validator's signer moves to real code; its owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  name: StakeManagerProxy
  code: verified
  code_url: https://etherscan.io/address/0x65218a41fb92637254b4f8c97448d3df343a3064#code
  copies: 1
  admin: '0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Each validator installs a new signer with updateSigner before its current signer account takes real code.
evidence_level: bytecode
checks:
- id: impl
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: implementation()(address)
  is: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  says: the proxy runs 0x269c...b87a
  for:
  - notes
- id: sigsel
  selector: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  fn: checkSignatures(uint256,bytes32,bytes32,address,uint256[3][])
  says: the code has checkSignatures, which counts validator votes
  for:
  - evidence-1
  - what
- id: setsel
  selector: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  fn: updateSigner(uint256,bytes)
  says: the code has updateSigner
  for:
  - action
  - evidence-1
- id: size
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: currentValidatorSetSize()(uint256)
  is: 11
  says: 11 validators at the block
  for:
  - what
- id: map
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: signerToValidator(address)(uint256)
  args:
  - '0x83f93e670b1a7c1a200befa97fe6555b92c72851'
  is: 1
  says: 0x83f9...2851 is validator 1's signer
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x83f93e670b1a7c1a200befa97fe6555b92c72851'
  is: 524
  says: validator 1's signer is a live account
  for:
  - notes
- id: signercode
  code: '0x83f93e670b1a7c1a200befa97fe6555b92c72851'
  is: empty
  says: validator 1's signer has no code
  for:
  - notes
- id: v1owner
  call: '0x495eea66b0f8b636d441dc6a98d8f5c3d455c4c0'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf6aa8b10baa3c228fc94f3344b4a4a3bbf152ccd'
  says: validator 1's NFT owner
  for:
  - action
- id: setowner
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: updateSigner(uint256,bytes)()
  args:
  - 1
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xf6aa8b10baa3c228fc94f3344b4a4a3bbf152ccd'
  is: ''
  says: the validator's owner can install a new signer key
  for:
  - action
  - evidence-1
  - justification
- id: setother
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: updateSigner(uint256,bytes)()
  args:
  - 1
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: no1271
  bytecode: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65218a41, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shibarium validators must rotate signer keys before they take real code. Shibarium''s StakeManager
    checks checkpoint votes from its 11 validators by ECDSA, matching each recovered address to a validator''s signer.
    A validator whose signer account takes real code stops counting; an EIP-7702 delegation keeps working. Each
    validator installs a new signer with updateSigner before its current signer account takes real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Shibarium's StakeManager checks checkpoint votes from its 11 validators by ECDSA, matching each recovered address to a validator's signer. A validator whose signer account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) (unverified) has checkSignatures and updateSigner; validator 1's owner can replace its signer.

## Reviewer notes

### Mechanism

Unverified implementation 0x269c...b87a behind the proxy; read from selectors and calls. checkSignatures (0x2fa9d18b) recovers each vote and looks the signer up in signerToValidator (validator 1's signer 0x83f9...2851, no code, nonce 524). updateSigner(uint256,bytes) installs a new signer key: a call from validator 1's NFT owner 0xf6aa...2ccd succeeds, from anyone else it reverts. 11 validators are in the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the code has no 0x1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
