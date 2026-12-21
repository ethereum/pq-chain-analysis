---
id: phygital-v1-3-0143e02d-rotate-signer-before-migrating
format: 2
title: A stored signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed calls compare with the one signer address getSignVerifier() returns; it must not take
  real code first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0143e02da9984cf1072ee068f90a2874fb6ccf13'
  name: Phygital__v1_3
  code: verified
  code_url: https://etherscan.io/address/0xc0e62533d07765342e9d13a4796ad8f1b3108bef#code
  proxy_of: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  copies: 6
  family: 405013c86fe5889d1205a4cd6b365782
  upgradeable: 'yes'
  admin: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point setSignVerifierId at a registry id whose signer is another address before the current signer takes
  real code.
evidence_level: source
checks:
- id: claim-h
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 84
  has: function claimNFT(
  says: claimNFT header
  for:
  - evidence-1
  - what
- id: mint-h
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 97
  has: function mintNFT(
  says: mintNFT header
  for:
  - what
- id: batch-h
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 123
  has: function mintBatchWithSig(
  says: mintBatchWithSig header
  for:
  - what
- id: getsv-h
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 77
  has: function getSignVerifier()
  says: getSignVerifier header
  for:
  - what
- id: ecdsa-claim
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 86
  has: ECDSA.recover(message, sig) == getSignVerifier()
  says: claimNFT compares the recovered address with getSignVerifier()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-mint
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 99
  has: ECDSA.recover(message, sig) == getSignVerifier()
  says: mintNFT compares the recovered address with getSignVerifier()
  for:
  - what
- id: ecdsa-batch
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 134
  has: ECDSA.recover(message, sig) == getSignVerifier()
  says: mintBatchWithSig compares the recovered address with getSignVerifier()
  for:
  - what
- id: signer-read
  call: '0x0143e02da9984cf1072ee068f90a2874fb6ccf13'
  fn: getSignVerifier()(address)
  args: []
  is: '0xfC95c9Ffba80CB60f76C653EA8E5CE01253b6C6a'
  says: the proxy returns the current signer address
  for:
  - justification
  - what
- id: signer-code
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: empty
  says: the signer address has empty code
  for:
  - what
- id: signer-nonce
  nonce: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: 2976
  says: the signer address has sent 2976 transactions
  for:
  - what
- id: isvalid-absent
  selector: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the selector is absent from this code
  for:
  - notes
- id: getsv-body
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 78
  has: signVerifierRegistry.get(signVerifierId)
  says: getSignVerifier takes the signer from the registry by id
  for:
  - action
  - justification
  - what
- id: expiry-claim
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 87
  has: require(block.number < blockExpiry,
  says: the signed call compares the block number with blockExpiry
  for:
  - what
- id: expiry-mint
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 100
  has: require(block.number < blockExpiry,
  says: the signed call compares the block number with blockExpiry
  for:
  - what
- id: expiry-batch
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 135
  has: require(block.number < blockExpiry,
  says: the signed call compares the block number with blockExpiry
  for:
  - what
- id: setid-h
  source: '0xc0e62533d07765342e9d13a4796ad8f1b3108bef'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 65
  has: function setSignVerifierId(bytes32 _signVerifierId) public onlyOwner {
  says: setSignVerifierId is declared with the onlyOwner modifier
  for:
  - action
- id: owner-read
  call: '0x0143e02da9984cf1072ee068f90a2874fb6ccf13'
  fn: owner()(address)
  args: []
  is: '0x5FE770cf8ad1df5dde2c1447a898b087c275f6c1'
  says: the proxy reads this owner address
  for:
  - action
- id: owner-code
  code: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: empty
  says: the owner address has empty code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0143e02d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed calls compare with the one signer address getSignVerifier() returns;
    it must not take real code first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of What happens, Evidence, justification and action is backed by a source or read check (lines 86/99/134 recover==getSignVerifier(), registry get at 78, signer read/empty code/nonce 2976, blockExpiry guards at 87/100/135, onlyOwner at 65, owner EOA). Rule 6: the card states what it read and leaves registry guard/other ids and call liveness as stated open questions of a candidate. Empty whose with usd 0 is correct."
  claims: "b4e4af70b3d02eddeb65ebeaf554fe3e0a2f84212a0271308723beb3bf5802da"
related: []
---

## What happens

claimNFT, mintNFT and mintBatchWithSig each require the recovered address to equal the signer getSignVerifier() takes from the registry. That signer is an address with empty code that has sent 2976 transactions. Each signed call requires block.number below its blockExpiry argument, a caller input.

## Evidence

- [claimNFT](https://etherscan.io/address/0xc0e62533d07765342e9d13a4796ad8f1b3108bef#code) compares the recovered address with getSignVerifier() at line 86.

## Reviewer notes

### Mechanism

ecdsa-claim, ecdsa-mint and ecdsa-batch compare the recovered address with getSignVerifier() (getsv-h), whose body is read in getsv-body; signer-read gives the current address, signer-code and signer-nonce its state.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: whether a signed function asks ERC-1271 is not judged here; isvalid-absent reads only that the selector is absent from this code.

### Questions

- Whether another registry id already holds a different signer, and the registry's update guard and admin, are not read here.
- The block.number < blockExpiry guard (lines 87, 100, 135) depends on a caller input, so whether a given call can run is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
