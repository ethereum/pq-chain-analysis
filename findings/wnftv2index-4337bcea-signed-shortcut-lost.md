---
id: wnftv2index-4337bcea-signed-shortcut-lost
format: 2
title: Envelop wNFT V2 Index signed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed calls stop counting once a signer's account takes real code; the owner's direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  name: WNFTV2Index
  code: verified
  code_url: https://etherscan.io/address/0xae46573c559d2ef665102e86289685c2602d96e3#code
  proxy_of: '0xae46573c559d2ef665102e86289685c2602d96e3'
  copies: 9
  family: fb7614654ab0ce3a4a987491721d42fb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Make the calls directly from the owner account, and remove a signer with setSignerStatus before its account
  takes real code.
evidence_level: source
checks:
- id: name
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: name()(string)
  is: Envelop wNFT V2 Index
  says: the contract's own name
  for:
  - notes
- id: owner
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x5992Fe461F81C8E0aFFA95b831E50e9b3854BA0E'
  says: the owner of the one token
  for:
  - notes
- id: ecdsa
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  line: 413
  has: ECDSA.tryRecover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  line: 405
  has: $.trustedSigners[_signer] || _signer == ownerOf(TOKEN_ID)
  says: the recovered address is compared with the owner and with the added signers
  for:
  - evidence-1
  - what
- id: refuse
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  line: 415
  has: if (!_getSignerStatus(signer)) {
  says: any other recovered address is refused
  for:
  - evidence-1
- id: sigfn
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 252
  - 260
  has: _isValidSigner(_target, _value, _data, _signature);
  says: executeEncodedTxBySignature checks the signer, then runs the call
  for:
  - what
- id: directfn
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 222
  - 225
  has: onlyWnftOwner
  says: executeEncodedTx carries the onlyWnftOwner modifier
  for:
  - evidence-2
- id: setter
  source: '0xae46573c559d2ef665102e86289685c2602d96e3'
  file: src/impl/WNFTV2Envelop721.sol
  line: 268
  has: function setSignerStatus(address _address, bool _status) external onlyWnftOwner {
  says: setSignerStatus adds or removes a signer, for the owner
  for:
  - action
  - what
- id: no1271
  selector: '0xae46573c559d2ef665102e86289685c2602d96e3'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - justification
  - what
- id: live
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: executeEncodedTxBySignature(address,uint256,bytes,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - 0x
  - '0xa90768e1b0301192fda2b73cced3d98a72a24512f9274b02254d01eccabf151d7801761346e4c71c8011cfd60af49e9f97abefdf440d6d1bccdc3644b9c43e031b'
  from: '0x000000000000000000000000000000000000dEaD'
  says: a signature from an added signer runs the call at the block
  is: 0x
  override:
    '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4':
      stateDiff:
        '0x73da7ce17e9feafbae10c016e8e69f0ae2852ff317218cb207128b91cb69e95d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - what
- id: refused
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: executeEncodedTxBySignature(address,uint256,bytes,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - 0x
  - '0xa90768e1b0301192fda2b73cced3d98a72a24512f9274b02254d01eccabf151d7801761346e4c71c8011cfd60af49e9f97abefdf440d6d1bccdc3644b9c43e031b'
  from: '0x000000000000000000000000000000000000dEaD'
  says: the same signature from an address that is not added is refused with that address
  reverts_with: '0xa150e3da0000000000000000000000009fc5a56a5903a7bfed06f04bd04b2709666c3169'
  for:
  - notes
- id: stub
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: executeEncodedTxBySignature(address,uint256,bytes,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - 0x
  - '0xa90768e1b0301192fda2b73cced3d98a72a24512f9274b02254d01eccabf151d7801761346e4c71c8011cfd60af49e9f97abefdf440d6d1bccdc3644b9c43e031b'
  from: '0x000000000000000000000000000000000000dEaD'
  says: 'an added account that has code and answers ERC-1271 is not asked: a signature that recovers to another
    address is still refused'
  reverts_with: '0xa150e3da0000000000000000000000009fc5a56a5903a7bfed06f04bd04b2709666c3169'
  override:
    '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4':
      stateDiff:
        '0x08ef6980c0d7c4cd50b4694f82ef8993263c252f4cdca603560da03d31def3a4': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x752ee69f0ef7792eb97bd01a3123f483def5d581':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: direct
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: executeEncodedTx(address,uint256,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - 0x
  from: '0x5992Fe461F81C8E0aFFA95b831E50e9b3854BA0E'
  is: 0x
  says: the owner makes the same call directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x4337bceaffff69b98d8ae0afcc63fa39f5fcc8b4'
  fn: executeEncodedTx(address,uint256,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only for wNFT owner
  says: another account cannot make the direct call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4337bcea, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The row''s PQ-17 issue was wrong: the owner can make the same call directly, so the card is a
    PQ-19 notice (the signed path is ECDSA-only: source recovery and an absent isValidSignature selector, with a
    stub differential showing an account with code is not asked); the signers added at the block are not read and
    the card says nothing of them. INFORMATIONAL (was LOW). Reader corrections after two reviewer rejections (unproven):
    dropped ''or the approved account'' from the evidence text and from the setter check''s says (no check read
    the modifier''s body); the refuter agreed on the draft before those edits, with no objections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.tryRecover (WNFTV2Envelop721.sol:413) is the only signer check, no isValidSignature; live passes at the block, and owner-only executeEncodedTx (222-225) stays open."
  claims: "240e331db881b3e802022ef5567c8d29d531341be139efa0ffdeeb3a41008695"
related: []
---

## What happens

The wNFT runs a call for anyone who brings an ECDSA signature from its owner or from a signer the owner added; the path runs at the block. The owner can make the same call directly. A signer whose account takes real code stops counting under EIP-8151; the direct call stays.

## Evidence

- [executeEncodedTxBySignature](https://etherscan.io/address/0xae46573c559d2ef665102e86289685c2602d96e3#code) recovers the signer with ECDSA and accepts only the owner or an added signer.
- [executeEncodedTx](https://etherscan.io/address/0xae46573c559d2ef665102e86289685c2602d96e3#code) runs the same call for the owner, with no signature.

## Reviewer notes

### Mechanism

sigfn, ecdsa, compare and refuse show the signed path: ECDSA recovery, compared with the owner and the added signers. no1271 and stub show no ERC-1271 branch. setter shows who adds signers. live and refused show the path runs at the block. direct and direct-other show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: ERC-1271 for signers with code: no1271 and stub show none.
- Ruled out: an unused implementation: name and owner read from this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
