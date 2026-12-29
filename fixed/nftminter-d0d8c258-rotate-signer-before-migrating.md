---
id: nftminter-d0d8c258-rotate-signer-before-migrating
format: 2
title: Name minter stops accepting an admin's signature after it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an admin moves to real code; the collection owner can approve another admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  name: NFTMinter
  code: verified
  code_url: https://etherscan.io/address/0xd0d8c258e173c40647bea8d36d670a46cad58830#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new admin key with approveAdmin before any admin or the owner moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  file: NFTMinter.sol
  line: 1345
  has: address signer = ECDSA.recover(digest, signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isadmin-req
  source: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  file: NFTMinter.sol
  line: 1348
  has: require(IAdminControl(collection).isAdmin(signer), "Not admin");
  says: the recovered address must be an admin of the collection
  for:
  - evidence-1
  - justification
  - what
- id: ens-calls
  source: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  file: NFTMinter.sol
  lines:
  - 1352
  - 1354
  has: IENS(ens).setSubnodeRecord(ensNameStruct.rootNode, ensNameStruct.label, address(this), publicResolver, 10);
  says: the signed call creates the ENS subname
  for:
  - what
- id: mint
  source: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  file: NFTMinter.sol
  line: 1356
  has: IERC721CreatorCore(collection).mintExtension(ensNameStruct.owner, ensNameStruct.uri);
  says: the signed call mints an NFT of the collection
  for:
  - what
- id: collection
  storage: '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  slot: '0x0'
  is: '0x000000000000000000000000ea33a18755b93a5b598a01a70685e26c4484da19'
  says: the minter's collection is 0xea33...da19
  for:
  - what
- id: name
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: name()(string)
  is: Eth.id
  says: the collection is named Eth.id
  for:
  - what
- id: extension
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: getExtensions()(address[])
  is:
  - '0x2ec569b81bd8f6372c1690060b8d45437fc81388'
  - '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  says: the minter is a registered extension of the collection
  for:
  - what
- id: owner
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: owner()(address)
  is: '0xc80fdc84D1A2565EbCA1e1B978e38A2777616e76'
  says: the collection's owner
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admins
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: getAdmins()(address[])
  is:
  - '0x208e4302d41cabeecd8e7774ff22bb6e1339d0a5'
  says: the admin set holds one address
  for:
  - evidence-2
- id: isadmin-def
  source: '0xe4e4003afe3765aca8149a82fc064c0b125b9e5a'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControlUpgradeable.sol'
  line: 69
  has: return (owner() == admin || _admins.contains(admin));
  says: isAdmin accepts the owner and every member of the admin set
  for:
  - action
  - evidence-2
- id: approve
  source: '0xe4e4003afe3765aca8149a82fc064c0b125b9e5a'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControlUpgradeable.sol'
  lines:
  - 48
  - 51
  has: function approveAdmin(address admin) external override onlyOwner {
  says: the owner adds an admin
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0xe4e4003afe3765aca8149a82fc064c0b125b9e5a'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControlUpgradeable.sol'
  lines:
  - 58
  - 61
  has: function revokeAdmin(address admin) external override onlyOwner {
  says: the owner removes an admin
  for:
  - evidence-3
- id: impl
  storage: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e4e4003afe3765aca8149a82fc064c0b125b9e5a'
  says: the collection runs the implementation 0xe4e4...9e5a
  for:
  - evidence-3
- id: code-owner
  code: '0xc80fdc84d1a2565ebca1e1b978e38a2777616e76'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: code-admin
  code: '0x208e4302d41cabeecd8e7774ff22bb6e1339d0a5'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xc80fdc84d1a2565ebca1e1b978e38a2777616e76'
  is: 5069
  says: the owner's key has sent transactions
  for:
  - justification
- id: ethid-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x1c3e10a98bfd278e78836ff281f24d906f29f640eaa5a676d66b7bc117cb6325'
  is: '0xc80fdc84D1A2565EbCA1e1B978e38A2777616e76'
  says: eth.id belongs to the collection owner
  for:
  - what
- id: no-operator
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xc80fdc84d1a2565ebca1e1b978e38a2777616e76'
  - '0xd0d8c258e173c40647bea8d36d670a46cad58830'
  is: 'false'
  says: the minter is not an ENS operator of the collection owner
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
- who: r-d0d8c258, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (which ENS node it serves not established): Eth.id NFTMinter accepts
    a collection admin''s ECDSA signature; the live collection owner can approveAdmin. Dormant. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bb6a4ca17cc8376b787ba0edf4cd4b0b56c956f996b1e1e5bb381d249c5d3b51"
related: []
---

## What happens

It registers an ENS subname and mints an Eth.id NFT when a collection admin signs the request with ECDSA. An admin whose account takes real code stops counting; an EIP-7702 delegation still works. Today eth.id belongs to the collection owner, not to this minter.

## Evidence

- [registerENSNameOnChain](https://etherscan.io/address/0xd0d8c258e173c40647bea8d36d670a46cad58830#code) recovers the signer with ECDSA and requires the collection's isAdmin to accept it.
- [The collection](https://etherscan.io/address/0xea33a18755b93a5b598a01a70685e26c4484da19#readProxyContract) has one admin besides its owner; both are accounts without code at the block.
- Its owner adds and removes admins with [approveAdmin and revokeAdmin](https://etherscan.io/address/0xe4e4003afe3765aca8149a82fc064c0b125b9e5a#code).

## Reviewer notes

### Mechanism

registerENSNameOnChain (NFTMinter, lines 1343-1359) hashes the ENSName struct with EIP-712, recovers the signer with OpenZeppelin ECDSA (line 1345), requires the name not yet migrated and IAdminControl(collection).isAdmin(signer) (line 1348). It then sets the subnode record and address in the ENS registry and mints through the collection's mintExtension. The collection (storage slot 0) is a Manifold ERC721Creator proxy named Eth.id whose implementation defines isAdmin as owner or a member of the admin set (lines 68-70); the owner changes the set with approveAdmin and revokeAdmin (onlyOwner, lines 48-63). At the block the minter is a registered extension, the owner and the single listed admin are accounts without code and have sent transactions. The ENS registry's setSubnodeOwner needs the caller to own the parent node or be its operator; eth.id is owned by the collection owner and the minter is not its operator, so a registration under eth.id needs that owner to hand over control first. Nothing else gates the signed path: no pause, no deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: the minter only recovers with ECDSA and passes the recovered address to isAdmin (lines 1345-1348).
- Ruled out: a direct path through this minter: reallowENSNameMigration and returnENSNameToAdmin take a direct admin call, but registering and minting through the minter needs the signature; admins can still mint with mintBase on the collection outside this minter.
- Ruled out: a rated issue: the signed request is checked in the same call that uses it, and ecrecover is called through Solidity, which forwards the available gas.
- Ruled out: a closed path: the collection owner's key is live (nonce 5069) and can give the minter control of a node, and the minter is still a registered extension.
- Ruled out: funds at stake: the minter holds no ETH or priced tokens at the block, and the study counted no call to it in the 90 days to the block.

### Questions

- Which ENS parent node does this minter serve, and does it own or operate any node at the block? eth.id belongs to the collection owner without an approval for the minter; other nodes need the ENS registry's logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: approveAdmin/revokeAdmin (onlyOwner) are the replacing setter, already fully documented here; the mechanical pass's probed call (registerENSNameOnChain) is the signed business function, not a setter. Holds.
