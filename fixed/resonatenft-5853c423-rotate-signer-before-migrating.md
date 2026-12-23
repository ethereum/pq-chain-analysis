---
id: resonatenft-5853c423-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored signing address is matched against an ECDSA-recovered address; the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  name: ResonateNFT
  code: verified
  code_url: https://etherscan.io/address/0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26#code
  copies: 1
  upgradeable: 'no'
  admin: '0x485a9003fbf5916e27a77f30aaa802b7fed9b2c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing address with setSigningAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 20
  has: contract ResonateNFT is
  says: the contract declaration
  for:
  - name
- id: mint-hdr
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 235
  has: function mintResonate(
  says: mintResonate is declared here
  for:
  - what
- id: mint-call
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 254
  has: if (_mintSingleResonate(human, words[i], signatures[i])) {
  says: mintResonate calls _mintSingleResonate with each signature
  for:
  - what
- id: single-hdr
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 192
  has: function _mintSingleResonate(
  says: _mintSingleResonate is declared here
  for:
  - what
- id: sig-call
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 201
  has: if (!_isValidSignature(mintHash(human, word), signature)) {
  says: _mintSingleResonate calls _isValidSignature on the signature
  for:
  - what
- id: recover-hdr
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 74
  has: function _isValidSignature(
  says: _isValidSignature is declared here
  for:
  - evidence-1
  - what
- id: recover-fn
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  lines:
  - 74
  - 80
  has: return ECDSA.recover(hash, signature) == _signingAddress;
  says: the whole function returns whether the ECDSA-recovered address equals the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: setter-hdr
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 125
  has: function setSigningAddress(address signingAddress_) public onlyOwner {
  says: setSigningAddress is declared with the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  file: contracts/ResonateNFT.sol
  line: 126
  has: _signingAddress = signingAddress_;
  says: it assigns the stored signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  fn: owner()(address)
  is: '0x485a9003fbf5916E27a77f30aAA802b7fEd9B2C7'
  says: owner() at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x485a9003fbf5916e27a77f30aaa802b7fed9b2c7'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - what
- id: signer-slot
  storage: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000012'
  is: '0x000000000000000000000000fab16c84d20fa7441106c952b26a9529c4db111b'
  says: storage slot 0x12 reads the signing address
  for:
  - what
- id: diff-plain
  call: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413a7cacca557de65a2af05336a6e421c5a012d0b06dfb8017d01f5cf6aa74a0ef0cae9ac3a7deac8e39d2666c381ec690a48224476fffcd1b4aaa4da795b425871b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature of a signature by a throwaway key returns 0xffffffff with the stored value as it is
  for:
  - what
- id: diff-slot
  call: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413a7cacca557de65a2af05336a6e421c5a012d0b06dfb8017d01f5cf6aa74a0ef0cae9ac3a7deac8e39d2666c381ec690a48224476fffcd1b4aaa4da795b425871b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x000000000000000000000000889edb24289c60b15c45bc7154a4bc18efbb3469'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'the same call returns 0x1626ba7e when slot 0x12 holds the throwaway key''s address: slot 0x12 is the signing
    address'
  for:
  - what
- id: diff-stub
  call: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413a7cacca557de65a2af05336a6e421c5a012d0b06dfb8017d01f5cf6aa74a0ef0cae9ac3a7deac8e39d2666c381ec690a48224476fffcd1b4aaa4da795b425871b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: with slot 0x12 holding an address whose code returns 0x1626ba7e, the same call (signature by the other key)
    still returns 0xffffffff
  for:
  - notes
- id: signer-code
  code: '0xfab16c84d20fa7441106c952b26a9529c4db111b'
  is: empty
  says: the signing address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xfab16c84d20fa7441106c952b26a9529c4db111b'
  is: 0
  says: the signing address has sent no transaction
  for:
  - what
- id: supply
  call: '0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26'
  fn: totalSupply()(uint256)
  is: 100
  says: total supply reads 100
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
- who: r-0x5853c423, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signing address is matched against an ECDSA-recovered address;
    the owner can replace it. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover-fn (lines 74-80) compares ECDSA.recover with _signingAddress, setSigningAddress is onlyOwner, signer has no code or nonce, and live/dormant is stated as an open question."
  claims: "b3a8e73e0411bba211ad99e7cbc3e6f7bfcbd9c40c9d7813dc314d9c333c215c"
related: []
---

## What happens

mintResonate checks each mint signature by comparing the ECDSA-recovered address with a stored signing address. That address has no code and has sent no transaction. The owner can replace it with setSigningAddress. Total supply reads 100.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26#code) compares the recovered address with the stored signing address.
- [setSigningAddress](https://etherscan.io/address/0x5853c423b9dfaa3c7e37f6d8b733b7aec1fe9d26#code) is declared onlyOwner and assigns the stored signing address.

## Reviewer notes

### Mechanism

mint-hdr, mint-call, single-hdr and sig-call show the path from mintResonate to _isValidSignature; recover-fn shows the comparison with the stored signing address; diff-slot shows which slot holds it; setter-hdr and setter-body show the setter and its onlyOwner guard; owner and owner-code read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fallback that asks an address with code: recover-fn is the whole function and diff-stub shows a signing address whose code returns the magic value does not make a signature by another key pass.

### Questions

- Whether public minting is on is a private flag no getter reads, and a buyer's presale count, the price paid and the word count are caller inputs, so whether mintResonate can run for a given buyer is not established here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
