---
id: arttacaerc721upgradeable-763a7b0c-signed-shortcut-lost
format: 2
title: Arttaca collection loses relayed mints if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the owner's signed mint shortcut; direct minting stays open and an operator, not the
  owner, sends it.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  name: ArttacaERC721Upgradeable
  project: arttaca
  code: verified
  code_url: https://etherscan.io/address/0x5f555106b2a48998024b3f8961495f398465ca74#code
  proxy_of: '0x5f555106b2a48998024b3f8961495f398465ca74'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7339f4a9db6e475b6c3b1bb4362886594132f5ac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell the owner to mint with mintAndTransferByOwner before its account takes real code; the beacon owner
  can upgrade to accept ERC-1271.
evidence_level: source
checks:
- id: proxy
  code: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  is: contract
  bytes: 859
  says: this address is a contract, the 859-byte beacon proxy
  for:
  - notes
- id: beacon
  storage: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0c77f04f80455c158b6ab11944b34648b239b9e8'
  says: the EIP-1967 beacon slot holds the Arttaca beacon
  for:
  - evidence-3
- id: impl
  call: '0x0c77f04f80455c158b6ab11944b34648b239b9e8'
  fn: implementation()(address)
  is: '0x5f555106b2a48998024b3f8961495f398465ca74'
  says: the beacon points at the implementation that runs
  for:
  - evidence-3
- id: beacon-owner
  call: '0x0c77f04f80455c158b6ab11944b34648b239b9e8'
  fn: owner()(address)
  is: '0x7339f4A9DB6E475b6c3b1bB4362886594132f5aC'
  says: the beacon owner who can upgrade
  for:
  - action
- id: upgrade
  selector: '0x0c77f04f80455c158b6ab11944b34648b239b9e8'
  fn: upgradeTo(address)
  says: the beacon has upgradeTo, so its owner can change the implementation
  for:
  - action
- id: owner
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: owner()(address)
  is: '0x0Bf5018ABA3F27C615d627B7b8f9A4a48599298D'
  says: the collection's owner
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0x0bf5018aba3f27c615d627b7b8f9a4a48599298d'
  is: empty
  says: the owner is a plain account with no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x0bf5018aba3f27c615d627b7b8f9a4a48599298d'
  is: 128
  says: the owner key is live, 128 transactions sent
  for:
  - notes
- id: gallery
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: galleryId()(uint256)
  is: 0
  says: galleryId is 0, so the gallery-admin branches are off
  for:
  - evidence-1
  - what
- id: collection-id
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: collectionId()(uint256)
  is: 0
  says: collectionId is 0
  for:
  - notes
- id: factory
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: factoryAddress()(address)
  is: '0xEBA710aEA240991cb2bA04Dc59fA3C5eFA2967db'
  says: the factory whose operators are checked
  for:
  - what
- id: not-operator
  call: '0xeba710aea240991cb2ba04dc59fa3c5efa2967db'
  fn: isOperator(address)(bool)
  args:
  - '0x0bf5018aba3f27c615d627b7b8f9a4a48599298d'
  is: false
  says: the owner is not a factory operator
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: totalSupply()(uint256)
  is: 24
  says: 24 tokens have been minted
  for:
  - evidence-2
- id: paused
  call: '0x763a7b0c8d21dafb4e17162980af6b57c9d165be'
  fn: paused()(bool)
  is: false
  says: the collection is not paused
  for:
  - evidence-2
  - what
- id: recover
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 122
  has: address recoveredSigner = ECDSAUpgradeable.recover(_hashTypedDataV4(LazyMint721.hashMint(address(this), collectionId,
    _tokenData, _mintData)), _mintData.signature);
  says: mintAndTransfer recovers the EIP-712 typed mint hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: factory-signer
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 123
  has: address recoveredFactorySigner = Operatable(factoryAddress).getSigner(collectionId, _tokenData, _mintData);
  says: a second signer address comes from the factory's getSigner
  for:
  - notes
- id: compare
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  lines:
  - 125
  - 133
  has: recoveredSigner == owner() || recoveredFactorySigner == owner() ||
  says: a recovered signer must equal the collection's owner
  for:
  - evidence-1
  - justification
  - what
- id: gallery-branch
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  lines:
  - 128
  - 131
  has: (galleryId != 0 &&
  says: the gallery-admin branches run only when galleryId is not 0
  for:
  - notes
- id: operator-gate
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 120
  has: 'require(Operatable(factoryAddress).isOperator(msg.sender), "ArttacaERC721Upgradeable:mintAndTransfer:: Caller
    is not a valid factory operator.");'
  says: only a factory operator can submit mintAndTransfer
  for:
  - evidence-1
  - justification
  - what
- id: direct-sig
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 111
  has: function mintAndTransferByOwner(address _to, uint _tokenId, string calldata _tokenURI, Ownership.Royalties
    memory _royalties) override external {
  says: mintAndTransferByOwner is the direct mint function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-require
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 112
  has: require(owner() == _msgSender() || (galleryId != 0 && Operatable(factoryAddress).isGalleryAdmin(galleryId,
    msg.sender)), "Caller is not the owner or a gallery admin.");
  says: mintAndTransferByOwner accepts the owner's direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-to
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 141
  has: mint(_mintData.to, _tokenData.id, _tokenData.URI, _tokenData.royalties);
  says: a passing mint sends the token to the recipient named in the signed data
  for:
  - notes
- id: ecdsa-recover
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: ECDSAUpgradeable.sol
  lines:
  - 88
  - 92
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: recover throws when tryRecover reports an error
  for:
  - what
- id: ecdsa-null
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: ECDSAUpgradeable.sol
  lines:
  - 152
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns nothing is an invalid signature
  for:
  - what
- id: no-1271
  selector: '0x5f555106b2a48998024b3f8961495f398465ca74'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the implementation
  for:
  - notes
- id: no-1271-legacy
  selector: '0x5f555106b2a48998024b3f8961495f398465ca74'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - notes
- id: team
  source: '0x5f555106b2a48998024b3f8961495f398465ca74'
  file: contracts/collections/erc721/ArttacaERC721Upgradeable.sol
  line: 2
  has: // Arttaca Contracts (last updated v1.0.0)
  says: the verified source names Arttaca
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: nothing for real code, a 7702 delegation still recovers; a vouch needs the signer''s
    code to run first'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-763a7b0c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArttacaERC721Upgradeable BeaconProxy (859 bytes, beacon 0x0c77f04f, implementation 0x5f555106 verified,
    beacon owner 0x7339f4a9 can upgrade; project arttaca): mintAndTransfer (ArttacaERC721Upgradeable.sol 116-141)
    requires a factory operator sender, recovers the EIP-712 mint hash with ECDSAUpgradeable.recover and a second
    signer from the factory''s getSigner, and requires one to equal owner(); galleryId is 0 so the gallery-admin
    branches are off. mintAndTransferByOwner mints for the owner by a direct call. An operator, not the owner, sends
    mintAndTransfer and it calls only the factory before the check, so the owner''s account cannot vouch (unfixed:
    no-vouch); a migrated owner''s signature fails, a 7702 delegation still recovers. No ERC-1271 selector. PQ-19
    INFORMATIONAL, impact liveness, confirmed (source). 24 tokens minted, not paused; the owner has no code and
    is not a factory operator. Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: mintAndTransfer recovers the owner's ECDSA signature under a factory-operator gate, while mintAndTransferByOwner stays open and the owner is not an operator."
  claims: "c03e622345dca07575da6048a8d5f45d2041758940ebd97d590d1799ed561093"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An operator of the factory sends the call and is paid nothing by the mint, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "c17d138426c7aa83191a57a0dd87248d3158d7e5b1cc989470493d0e7743312c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: factory shows the mint signature is submitted by a factory operator, and nothing on the mint path pays it: a set party, no-vouch holds"
  claims: "c17d138426c7aa83191a57a0dd87248d3158d7e5b1cc989470493d0e7743312c"
related: []
---

## What happens

This collection lets its owner mint directly or sign a mint that a factory operator submits. If the owner's account takes real code, the signature recovers nothing and the mint reverts. The operator, not the owner, sends it and calls only the factory before the check, so no vouch; direct mint stays.

## Evidence

- [mintAndTransfer](https://etherscan.io/address/0x5f555106b2a48998024b3f8961495f398465ca74#code) recovers the signer with ECDSA and requires a recovered signer to equal the collection's owner; an EIP-7702 delegation still recovers.
- [mintAndTransferByOwner](https://etherscan.io/address/0x5f555106b2a48998024b3f8961495f398465ca74#code) mints for the owner directly with no signature; the collection has 24 tokens minted and is not paused.
- The [collection](https://etherscan.io/address/0x763a7b0c8d21dafb4e17162980af6b57c9d165be) runs this implementation behind a beacon, and its owner is a plain account that is not a factory operator.

## Reviewer notes

### Mechanism

This address is a BeaconProxy (beacon 0x0c77…b9e8, implementation 0x5f55…ca74) running ArttacaERC721Upgradeable. mintAndTransfer (ArttacaERC721Upgradeable.sol 116-135) requires msg.sender to be an operator on factory 0xEBA7…67db (120), recovers the EIP-712 mint hash with ECDSAUpgradeable.recover (122) and a second signer address from the factory's getSigner (123), and requires one of them to equal owner() (125-127). galleryId is 0, so the gallery-admin branches (128-131) are off. A passing call mints _mintData.to (141). mintAndTransferByOwner (111-114) mints for a direct call from owner(). ECDSAUpgradeable.recover reverts when ecrecover returns address(0) (ECDSAUpgradeable.sol 88-92, 152-155). EIP-8151 returns nothing for real code, so a migrated owner's signature fails and the signed mint reverts; a 7702 delegation still recovers. Only a factory operator can send mintAndTransfer, and it is paid nothing by the mint, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. No ERC-1271 selector exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation, and mintAndTransfer only compares the recovered address.
- Ruled out: Stored-key notice (PQ-17): the compared value is owner(), and the owner keeps the same act by a direct call to mintAndTransferByOwner, so this is a lost shortcut, not a key to rotate.
- Ruled out: Own-signature-only exit (PQ-16): mintAndTransfer mints a token to _mintData.to (141); it moves none of the signer's funds, and the tool reads $0 held.
- Ruled out: Rechecked later (PQ-15): the signature is recovered and used in the same call; nothing is stored.
- Ruled out: Path closed: paused() is false, the owner is live (nonce 128), and the beacon owner 0x7339… can upgrade (upgradeTo is in the beacon's code).
- Ruled out: Unused address: the proxy is initialized (owner, name), has 24 tokens minted, and is not paused.
- Ruled out: Gallery-admin branches: galleryId is 0, so lines 128-131 never admit a gallery admin.
- Ruled out: Factory getSigner branch: the factory's verified source at 0xef0ce9… recovers the same signature with ECDSAUpgradeable.recover, so it fails the same way once the owner's account has real code.
- Ruled out: Operators: the isOperator mapping has no listing function and its events were not read; the census recorded an operator call, not re-read here.
- Ruled out: Nothing fails with nobody migrating: no replay and no gas amount pinned; the fault needs the owner's account to take real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: an operator of the factory sends the call and is paid nothing by the mint, so it stays no-vouch.
