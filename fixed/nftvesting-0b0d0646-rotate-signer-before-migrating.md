---
id: nftvesting-0b0d0646-rotate-signer-before-migrating
format: 2
title: Operator signatures for mints and deposits need key rotation before migration
status: candidate
severity: INFORMATIONAL
justification: Works while the recovered address is an operator; the owner can add another operator with setOperator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b0d06464879f48046ec005f078e124828cfa56c'
  name: NftVesting
  code: verified
  code_url: https://etherscan.io/address/0xfa98d89fb9ff1f55c443f030e56a9da4946098f3#code
  proxy_of: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  copies: 3
  family: 35756a88fcf546fc8691e5f3e5313081
  upgradeable: 'yes'
  admin: '0x5b91252310ba565ac03fcdd2625ed6705919de09'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement operator with setOperator before an operator account moves to real code.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0x0b0d06464879f48046ec005f078e124828cfa56c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fa98d89fb9ff1f55c443f030e56a9da4946098f3'
  says: this address holds the implementation address in its EIP-1967 implementation slot
  for:
  - notes
- id: mint-hdr
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 259
  has: function mintNft(
  says: the declaration of the mintNft that takes v, r and s
  for:
  - what
- id: dep-hdr
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 310
  has: function depositNft(uint256 tokenId, uint256 signatureExpiration, uint8 v, bytes32 r, bytes32 s) external
    {
  says: the declaration of depositNft, which takes a signature
  for:
  - what
- id: deps-hdr
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 323
  has: function depositNfts(
  says: the declaration of depositNfts, which takes a signature
  for:
  - what
- id: mint-call
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 270
  has: _checkSignature(
  says: the signed mintNft calls _checkSignature
  for:
  - what
- id: dep-call
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 311
  has: _checkSignature(
  says: depositNft calls _checkSignature
  for:
  - what
- id: deps-call
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 332
  has: _checkSignature(
  says: depositNfts calls _checkSignature
  for:
  - what
- id: checksig-fn
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  lines:
  - 406
  - 425
  has: function _checkSignature(
  says: 'the whole function _checkSignature: expiry check, then the recovered address looked up in the operator
    mapping'
  for:
  - evidence-1
  - what
- id: recover-line
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 421
  has: if (!_isOperator[digest.toEthSignedMessageHash().recover(v, r, s)]) {
  says: the address recovered from the signature must be marked in the operator mapping
  for:
  - evidence-1
  - justification
  - what
- id: setop-hdr
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 181
  has: function setOperator(address account) external onlyOwner {
  says: setOperator carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop-write
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/NftVesting.sol
  line: 182
  has: _isOperator[account] = true;
  says: setOperator marks the account in the operator mapping
  for:
  - action
  - evidence-2
  - what
- id: owner-modifier
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/ownable/Ownable.sol
  lines:
  - 30
  - 33
  has: _checkOwner();
  says: the onlyOwner modifier calls _checkOwner
  for:
  - action
  - what
- id: check-owner
  source: '0xfa98d89fb9ff1f55c443f030e56a9da4946098f3'
  file: contracts/ownable/Ownable.sol
  line: 62
  has: if (_owner != msg.sender) {
  says: _checkOwner reverts unless the caller is the stored owner
  for:
  - action
  - what
- id: owner-call
  call: '0x0b0d06464879f48046ec005f078e124828cfa56c'
  fn: owner()(address)
  is: '0x5B91252310ba565Ac03fCdd2625Ed6705919DE09'
  says: the owner reads this address at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x5b91252310ba565ac03fcdd2625ed6705919de09'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x5b91252310ba565ac03fcdd2625ed6705919de09'
  is: 74
  says: the owner address has sent 74 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0b0d0646, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works while the recovered address is an operator; the owner can add another
    operator with setOperator. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a check: the three signed functions call _checkSignature, which requires the recovered address to be an operator. setOperator is onlyOwner. The owner is read, has no code and has 74 transactions. Which operators exist and whether a valid signature exists now are stated as open questions, and the card stays a candidate."
  claims: "b0a4e65a2a2e1db86f32db999cba3353db4687f72ecd2a0445a16c4ebabb2f10"
related: []
---

## What happens

mintNft, depositNft and depositNfts check a signature: the recovered address must be marked as an operator. The owner adds operators with setOperator. The owner address has no code and has sent 74 transactions.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xfa98d89fb9ff1f55c443f030e56a9da4946098f3#code) requires the address recovered from the signature to be marked as an operator.
- [setOperator](https://etherscan.io/address/0xfa98d89fb9ff1f55c443f030e56a9da4946098f3#code) marks an account as an operator and carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

proxy-slot shows the implementation behind this address. mint-hdr, dep-hdr and deps-hdr are the signed functions; mint-call, dep-call and deps-call show each calls _checkSignature; checksig-fn and recover-line show the recovered address is looked up in the operator mapping; setop-hdr and setop-write show setOperator marks an account, owner-call, owner-modifier and check-owner show who may call it, owner-code and owner-nonce read the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: no-erc1271: checksig-fn is the whole function that checks the signature (recover-line is its recovery line).

### Questions

- Which accounts the operator mapping marks true is not readable here: setOperator is a plain write, so no operator account, its code or its transaction count is read.
- The signed calls take their expiry and signature as caller arguments, so whether a valid operator signature exists now is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
