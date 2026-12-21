---
id: contract-2bf5f245-rotate-signer-before-migrating
format: 2
title: Owner key that signs for Permit2 must be handed over before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  code: bytecode
  code_url: https://etherscan.io/address/0x2bf5f2453df5e442db47adfa8268375f60551690#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e222bb6e6c586e9950ecba7cda956c26b987a88'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Hand ownership to a new key with transferOwnership, accepted by it, before moving the owner's account to
  real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: owner()(address)
  is: '0x9e222bb6e6c586e9950ecba7cda956c26b987a88'
  says: the owner read at the block
  for:
  - notes
- id: ownercode
  code: '0x9e222bb6e6c586e9950ecba7cda956c26b987a88'
  is: empty
  says: the owner's account has no code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x9e222bb6e6c586e9950ecba7cda956c26b987a88'
  min: 1
  says: the owner's account has sent transactions
  for:
  - notes
- id: valid
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x920c80c8df95c07d1ce9e54c2becf42ab336d9fa2dcd65aee36ae54d070a8f3d623feb374a51d23826672924439da852bddbdb13be24e173bbdf614594308ca01c'
  from: '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  override:
    '0x2bf5f2453df5e442db47adfa8268375f60551690':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000006370ef2f4db3611d657b90667de398a2cc2a370c'
  says: a signature by the key stored as owner is accepted when asked by Permit2
  is: '0x1626ba7e'
  for:
  - evidence-1
  - justification
  - what
- id: wrongowner
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x920c80c8df95c07d1ce9e54c2becf42ab336d9fa2dcd65aee36ae54d070a8f3d623feb374a51d23826672924439da852bddbdb13be24e173bbdf614594308ca01c'
  from: '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  override:
    '0x2bf5f2453df5e442db47adfa8268375f60551690':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000001111111111111111111111111111111111111111'
  says: the same signature is refused when another key is stored as owner
  is: '0xffffffff'
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab'
  from: '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  override:
    '0x2bf5f2453df5e442db47adfa8268375f60551690':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000006370ef2f4db3611d657b90667de398a2cc2a370c'
    '0x6370ef2f4db3611d657b90667de398a2cc2a370c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner whose code answers the ERC-1271 magic value does not make an invalid signature pass
  is: '0xffffffff'
  for:
  - what
- id: gate
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  reverts_with: 'eip1271: only permit2'
  says: 'any other caller is refused with the reason ''eip1271: only permit2'''
  for:
  - what
- id: setter
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  from: '0x9e222bb6e6c586e9950ecba7cda956c26b987a88'
  says: the owner can start a hand-over of ownership
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  for:
  - action
  - justification
  - what
- id: setterguard
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller is refused
  for:
  - notes
- id: accept
  call: '0x2bf5f2453df5e442db47adfa8268375f60551690'
  fn: acceptOwnership()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: not pending owner
  says: only the address named as pending owner can accept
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
- who: r-0x2bf5f245, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter agreed,
    no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid/wrongowner/stub read the stored owner gating isValidSignature for Permit2; setter/setterguard/accept read the two-step handover; ownercode shows no code at the owner"
  claims: "e8fd451a271dcf9d8da5ac597adf9b3be9e253e38ab9e4aa6ab471ca78f5b701"
related: []
---

## What happens

This contract accepts an ECDSA signature by its stored owner when Permit2 asks. An owner whose code answers ERC-1271 does not make an invalid signature pass. The owner can hand ownership over in two steps; the owner's account has no code.

## Evidence

- [The contract's code page](https://etherscan.io/address/0x2bf5f2453df5e442db47adfa8268375f60551690#code) is unverified; calls with a replaced owner show the signature is checked against it.

## Reviewer notes

### Mechanism

valid and wrongowner: the same signature passes only when its signer is the stored owner. stub: ERC-1271 code at the owner changes nothing. setter, setterguard and accept: ownership moves in two steps.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an owner with code: stub shows an invalid signature still fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
