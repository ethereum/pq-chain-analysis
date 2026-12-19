---
id: faceart-ce701559-rotate-signer-before-migrating
format: 2
title: Signed mint vouchers stop if the minter account takes real code
status: candidate
severity: INFORMATIONAL
justification: The minter account has no code and nonce 0 at the block; moving it to real code stops its vouchers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  name: FaceArt
  code: verified
  code_url: https://etherscan.io/address/0xce701559597256f49a4fcd4489ca85db6172eb95#code
  copies: 2
  family: ce1dd124df4ce69e342bdc893c9934c8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  file: contracts/FaceArt.sol
  line: 21
  has: contract FaceArt is ERC721
  says: the contract is named FaceArt
  for:
  - name
- id: mint
  source: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  file: contracts/FaceArt.sol
  line: 228
  has: function mint(uint256 quantity, address to, MintVoucher calldata voucher)
  says: mint takes a signed voucher
  for:
  - evidence-1
  - what
- id: role
  source: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  file: contracts/FaceArt.sol
  line: 232
  has: require(hasRole(MINTER_ROLE, signer)
  says: the recovered signer must hold MINTER_ROLE
  for:
  - evidence-1
  - what
- id: verify
  source: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  file: contracts/FaceArt.sol
  line: 392
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signer is recovered with ECDSA
  for:
  - justification
  - what
- id: ecrec
  source: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: granted
  logs: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 17348832
  to: 17348832
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  has: 917d21076cc96a4ca870f8e76c7e7ad55a408304
  says: in block 17348832 the minter role was granted to the account ending 8304
  for:
  - what
- id: hasminter
  call: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x917d21076cc96a4ca870f8e76c7e7ad55a408304'
  is: true
  says: that account holds the role at the block
  for:
  - what
- id: holdercode
  code: '0x917d21076cc96a4ca870f8e76c7e7ad55a408304'
  is: empty
  says: the role holder has no code
  for:
  - justification
  - what
- id: holdernonce
  nonce: '0x917d21076cc96a4ca870f8e76c7e7ad55a408304'
  is: 0
  says: the role holder's nonce reads 0
  for:
  - justification
  - what
- id: paused
  call: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  fn: paused()(bool)
  args: []
  is: false
  says: paused() returns false
  for:
  - what
- id: supply
  call: '0xce701559597256f49a4fcd4489ca85db6172eb95'
  fn: totalSupply()(uint256)
  args: []
  is: '3'
  says: total supply reads 3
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
- who: r-0xce701559, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: ''holds it now'' means at the pinned block; later grants or revokes beyond block 17348832
    were not scanned, the card does not claim sole holder'
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The minter account has no code and nonce 0 at the block; moving it to real
    code stops its vouchers. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: wording: ''holds it now'' means at the pinned block; later grants or revokes beyond block
    17348832 were not scanned, the card does not claim sole holder.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint (FaceArt.sol:228) requires hasRole(MINTER_ROLE, signer) (:232) of an ECDSA signer; hasRole true, no code, nonce 0, paused false, supply 3 read."
  claims: "50e3f2418b89efe54a3636451a915e7539c6ab1c9d92f7325c7c7f8588eb9bdc"
related: []
---

## What happens

mint accepts a voucher whose ECDSA signer holds MINTER_ROLE. The account granted MINTER_ROLE in block 17348832 (read from the logs of that block) holds it now; it has no code and nonce 0. An account with real code is no longer recovered. paused() reads false and total supply reads 3.

## Evidence

- [mint](https://etherscan.io/address/0xce701559597256f49a4fcd4489ca85db6172eb95#code) requires hasRole(MINTER_ROLE, signer) of the recovered signer.

## Reviewer notes

### Mechanism

mint (check mint) recovers the signer with ECDSA (verify) and requires the role (role). The grant read in the logs of block 17348832 (granted) and the holder reads true (hasminter).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The role holder's own code and nonce: holdercode, holdernonce.

### Questions

- Who can replace the minter? grantRole and revokeRole need the role admin of MINTER_ROLE, which reads as the zero role; the deployer does not hold it, and who does is not read here (grants of the zero role not scanned).
- Later grants of MINTER_ROLE are not excluded: logs were read only in block 17348832, so other holders are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
