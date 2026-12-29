---
id: nftminter-092c317b-rotate-signer-before-migrating
format: 2
title: Name registration signer is a collection admin account
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the registration needs a recovered address that the collection lists as an admin.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x092c317bb9dca38a12178df83889e911e5994bec'
  name: NFTMinter
  code: verified
  code_url: https://etherscan.io/address/0x092c317bb9dca38a12178df83889e911e5994bec#code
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
- id: reg-header
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 1156
  has: function registerENSNameOnChain(
  says: the signed function is registerENSNameOnChain
  for:
  - what
- id: recover
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 1159
  has: address signer = ECDSA.recover(hash, signature);
  says: the signer is recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: isadmin-req
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 1161
  has: require(IAdminControl(collection).isAdmin(signer), "Not admin");
  says: the recovered address must be an admin of the collection
  for:
  - evidence-1
  - justification
  - what
- id: isadmin-hdr
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 358
  has: function isAdmin(address admin) external view returns (bool);
  says: isAdmin is declared on the admin interface
  for:
  - what
- id: getadmins-hdr
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 345
  has: function getAdmins() external view returns (address[] memory);
  says: getAdmins is declared on the admin interface
  for:
  - notes
- id: collection-slot
  storage: '0x092c317bb9dca38a12178df83889e911e5994bec'
  slot: '0x0'
  is: '0x000000000000000000000000ea33a18755b93a5b598a01a70685e26c4484da19'
  says: slot 0 holds the collection address
  for:
  - what
- id: admins
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000208e4302d41cabeecd8e7774ff22bb6e1339d0a5'
  says: the collection's admin list holds one address
  data: '0x31ae450b'
  for:
  - justification
  - what
- id: admin-code
  code: '0x208e4302d41cabeecd8e7774ff22bb6e1339d0a5'
  is: empty
  says: the admin account has no code
  for:
  - what
- id: admin-nonce
  nonce: '0x208e4302d41cabeecd8e7774ff22bb6e1339d0a5'
  is: 49
  says: the admin account has sent 49 transactions
  for:
  - what
- id: owner-read
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: owner()(address)
  is: '0xc80fdc84D1A2565EbCA1e1B978e38A2777616e76'
  says: the collection's owner
  for:
  - what
- id: owner-isadmin
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: isAdmin(address)(bool)
  args:
  - '0xc80fdc84D1A2565EbCA1e1B978e38A2777616e76'
  is: true
  says: the collection's owner passes isAdmin
  for:
  - what
- id: owner-code
  code: '0xc80fdc84d1a2565ebca1e1b978e38a2777616e76'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: mint-revert
  call: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  fn: mintExtension(address,string)(uint256)
  args:
  - '0x092c317bb9dca38a12178df83889e911e5994bec'
  - x
  from: '0x092c317bb9dca38a12178df83889e911e5994bec'
  reverts_with: Must be registered extension
  says: a mintExtension call from this contract reverts
  for:
  - what
- id: mintext-hdr
  source: '0x092c317bb9dca38a12178df83889e911e5994bec'
  file: NFTMinter.sol
  line: 307
  has: function mintExtension(address to, string calldata uri) external returns (uint256);
  says: mintExtension(address,string) is declared
  for:
  - what
- id: collection-impl
  storage: '0xea33a18755b93a5b598a01a70685e26c4484da19'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e4e4003afe3765aca8149a82fc064c0b125b9e5a'
  says: the collection runs the implementation 0xe4e4...9e5a
  for:
  - action
  - justification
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
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x092c317b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: the minter is not a registered extension now and a live admin could register it again; a
    state word needs an exact check'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the registration needs a recovered address that the collection lists
    as an admin. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: remark: the minter is not a registered extension now and a live admin could register it again; a state
    word needs an exact check.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: registerENSNameOnChain (NFTMinter.sol:1156,1159,1161) recovers a signer and requires collection isAdmin; one admin listed, owner passes, mintExtension reverts."
  claims: "386f9d943904c15828c4da73e58ecd36875c20ae87f1cd7ce031960176e1e82e"
related: []
---

## What happens

registerENSNameOnChain recovers a signer and requires the collection to list it as an admin. getAdmins lists one admin; the collection owner also passes isAdmin. A mintExtension call from this contract reverts with Must be registered extension.

## Evidence

- [registerENSNameOnChain](https://etherscan.io/address/0x092c317bb9dca38a12178df83889e911e5994bec#code) recovers the signer, then requires the collection to list it as an admin.

## Reviewer notes

### Mechanism

reg-header and recover: the signature is recovered with ECDSA.recover. isadmin-req: the recovered address is passed to the collection's isAdmin. admins, owner-read and owner-isadmin: the admin list and the owner both pass. mint-revert: mintExtension called from this contract reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The guard of the collection's admin-adding function is not read here, so who can replace the admin is left under questions.

### Questions

- Whether this contract holds the ENS root node is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: this card's collection (0xea33a187) is the same Eth.id collection the sibling card nftminter-d0d8c258 reads in full; its implementation 0xe4e4003a defines approveAdmin/revokeAdmin as onlyOwner (checks collection-impl, approve), and that owner (0xc80fdc84, nonce 5069) is the live account already named here. The replacing path is gated and reachable; the mechanical pass's probed call (registerENSNameOnChain) is the signed business function, not a setter. Holds.
