---
id: verifier-b76a8c2d-fixed-signer
format: 2
title: Metakit import vouchers stop if a collection owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Metakit passes a collection owner to this verifier; if it takes real code, ecrecover fails and player
  vouchers revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  name: Verifier
  code: verified
  code_url: https://etherscan.io/address/0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep collection owner accounts free of real code, or have Metakit deploy new collections, before a collection
  owner migrates.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: code
  code: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  is: contract
  bytes: 789
  says: the verifier is 789 bytes of code
  for:
  - notes
- id: is-signed-sel
  bytecode: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  has: 638677ebe814
  says: the verifier carries isSigned selector 0x8677ebe8
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  has: 6020604051602081039080840390855afa15
  says: isSigned calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: source-issigned
  source: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  file: contracts/MetakitVerifier.sol
  lines:
  - 16
  - 32
  has: if (ecrecover(msgHash, v, r, s) == _addr) {
  says: isSigned compares ecrecover with the caller-supplied address
  for:
  - evidence-1
  - justification
  - what
- id: is-signed-false
  call: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  fn: isSigned(address,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: false
  says: a mismatched signature returns false
  for:
  - notes
- id: no-setter
  selector: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  fn: setSigner(address)
  absent: true
  says: the verifier has no setSigner function
  for:
  - evidence-1
- id: no-1271
  selector: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the verifier has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  fn: upgradeTo(address)
  absent: true
  says: the verifier has no upgradeTo function
  for:
  - notes
- id: consumer-slot
  storage: '0x178e380cdb7383a8577db79e035744da6641e970'
  slot: '0xc9'
  is: '0x000000000000000000000000b76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  says: MetakitAdminProxy slot 0xc9 holds this verifier
  for:
  - evidence-2
- id: impl-slot
  storage: '0x178e380cdb7383a8577db79e035744da6641e970'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000268e1998003988e0937f7e72692b46a0da0fa5b3'
  says: the Metakit proxy implementation is 0x268e1998
  for:
  - evidence-2
- id: consumer-validate
  source: '0x268e1998003988e0937f7e72692b46a0da0fa5b3'
  file: contracts/MetakitAdminProxy.sol
  lines:
  - 103
  - 123
  has: verifier.isSigned(_ownerAddress, msgHash, v, r, s),
  says: validateMessage calls the verifier with the supplied owner address
  for:
  - evidence-2
  - justification
  - what
- id: consumer-import
  source: '0x268e1998003988e0937f7e72692b46a0da0fa5b3'
  file: contracts/MetakitAdminProxy.sol
  lines:
  - 148
  - 170
  has: address _ownerAddress = meta.owner();
  says: importNFT passes the collection owner to validateMessage
  for:
  - notes
- id: meta-owner-ctor
  source: '0x268e1998003988e0937f7e72692b46a0da0fa5b3'
  file: contracts/Tokens/MetakitERC721.sol
  lines:
  - 13
  - 20
  has: owner = msg.sender;
  says: MetaERC721 sets owner once in its constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: consumer-owner
  call: '0x178e380cdb7383a8577db79e035744da6641e970'
  fn: owner()(address)
  is: '0xf9ea6fa836d92cb2f4816adc96689f01f27f276a'
  says: the Metakit proxy owner is 0xf9ea6fa8
  for:
  - action
  - what
- id: consumer-owner-nonce
  nonce: '0xf9ea6fa836d92cb2f4816adc96689f01f27f276a'
  min: 1
  says: the Metakit owner account is live
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86'
  is: '0'
  says: the verifier holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b76a8c2d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified MetakitVerifier 0xb76a8c2d (789 bytes, source). isSigned 0x8677ebe8 compares ecrecover with
    the caller-supplied _addr and returns false on mismatch; no owner, setter, upgrade or ERC-1271 selector. MetakitAdminProxy
    0x178e380c (implementation 0x268e1998) stores this verifier in slot 0xc9; validateMessage calls isSigned(_ownerAddress,...),
    and importNFT/importTokens pass meta.owner() from MetaERC721, whose constructor sets owner once (line 18) with
    no owner setter. The proxy owner 0xf9eA6FA8 is a live EOA (nonce 7); the verifier holds 0 ETH. PQ-17 INFORMATIONAL
    migration notice, unfixed: third-party: players submit the collection owner''s voucher, the owner is set in
    the collection constructor, and players cannot make it vouch. Impact liveness: import/export vouchers fail.
    Refuter r-b76a8c2d agreed with no objection; no correction. Draft written by the reader session (subagent quota
    unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm Verifier.isSigned ecrecover, consumer slot 0xc9, MetaERC721 owner set once, no setter/ERC-1271; PQ-17 third-party fits."
  claims: "cf7f41b87bb6e6c899287df065d0bcece28fc1dbd5970eda118dc3eb978242d6"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The reader search names MetakitAdminProxy 0x178e380c, which stores this verifier, and only its own owner has called it, in October 2022."
  claims: "ed5d86b75a8ddfcc2666138728d6cfae7245df29daedf37bd5c4e3a498db1115"
related: []
---

## What happens

Verifier.isSigned compares ecrecover with the address its Metakit consumer passes, the collection owner set once in MetaERC721's constructor. If that owner takes real code, ecrecover returns nothing and isSigned returns false, so players' import/export vouchers fail; players cannot make it vouch.

## Evidence

- [MetakitVerifier.sol](https://etherscan.io/address/0xb76a8c2d471a4d9b82e3b2fd752665277f8d6e86#code) compares ecrecover with the caller-supplied address and returns false on a mismatch; no setter or ERC-1271 path exists.
- [MetakitAdminProxy](https://etherscan.io/address/0x178e380cdb7383a8577db79e035744da6641e970#code) stores this verifier in slot 0xc9 and calls isSigned with meta.owner() from MetaERC721, whose constructor sets owner once.

## Reviewer notes

### Mechanism

MetakitVerifier.sol is 789 bytes at this address: isSigned(address,bytes32,uint8,bytes32,bytes32) (0x8677ebe8) returns false when usedHash[msgHash] is set or ecrecover(msgHash,v,r,s) != _addr, and marks usedHash true on a match; recoverAddr (0xe5df669f) returns ecrecover directly. No owner, setter, upgrade or ERC-1271 selector exists. The Metakit ERC-1967 proxy 0x178e380c (implementation 0x268e1998, slot 0xc9) stores this verifier and its validateMessage calls verifier.isSigned(_ownerAddress, ...); importNFT and importTokens pass meta.owner(), the public owner set in MetaERC721's constructor (line 18) with no owner setter. The proxy owner 0xf9eA6FA8 is a live EOA (nonce 7); the verifier holds 0 ETH.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): MetakitAdminProxy 0x178e380c; only its own owner has called it, in October 2022. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the verifier has no isValidSignature selector and isSigned calls ecrecover directly.
- Ruled out: A verifier signer setter: the address checked is a caller-supplied parameter; the collection owner is set only in the MetaERC721 constructor and no owner setter exists in the source.
- Ruled out: A closed path: isSigned is callable and the consumer proxy stores this verifier in slot 0xc9 at the block.
- Ruled out: Locked funds: the verifier holds no ETH or priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
