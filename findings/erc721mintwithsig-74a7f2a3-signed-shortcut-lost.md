---
id: erc721mintwithsig-74a7f2a3-signed-shortcut-lost
format: 2
title: NFT claims signed by the minter stop if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter's account takes real code; it can still mint by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  name: ERC721MintWithSig
  code: verified
  code_url: https://etherscan.io/address/0x74a7f2a3afa8b0cb577985663b5811901a860619#code
  copies: 3
  family: 20890222fdb8b6da6226d19744d3d873
  upgradeable: 'no'
  admin: '0xcd62cd8ea5ae7d866e1f9cf916288c8ba2c4e4c6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to another key with grantRole before the minter's account moves to real code, or mint
  with mintWithURI.
evidence_level: source
checks:
- id: name
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: name()(string)
  is: The Bridge
  says: the token's name is The Bridge
  for:
  - what
- id: claim
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  lines:
  - 1564
  - 1570
  has: require(_verify(_hash(account, tokenId, uri), signature), "Invalid signature");
  says: claim mints the token to account only when the signature verifies
  for:
  - evidence-1
  - what
- id: verify
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  line: 1619
  has: return hasRole(MINTER_ROLE, ECDSA.recover(digest, signature));
  says: the signature is recovered with ECDSA and the signer must hold the minter role; there is no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  lines:
  - 1622
  - 1626
  has: function mintWithURI(address to, uint256 tokenId, string memory uri) onlyRole(MINTER_ROLE) external {
  says: a minter can mint a token with its URI to any address by a direct call, with no deadline
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  line: 1527
  has: require(deadline == 0 || block.timestamp <= deadline, "Claim entrance is closed!");
  says: claims are refused after the deadline
  for:
  - what
- id: deadlineval
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: deadline()(uint256)
  is: '1672502399'
  says: the deadline is 2022-12-31 15:59:59 UTC, before the block
  for:
  - what
- id: setdeadline
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  lines:
  - 1556
  - 1558
  has: function setDeadline(uint256 _deadline) onlyRole(DEFAULT_ADMIN_ROLE) external {
  says: an admin can set a new deadline and reopen claims
  for:
  - what
- id: admin
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0de572963d910af0faafcde316320373dfe6469a'
  is: 'true'
  says: 0x0de57296... holds the admin role at the block
  for:
  - action
  - what
- id: admincode
  code: '0x0de572963d910af0faafcde316320373dfe6469a'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: ownernotadmin
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcd62cd8ea5ae7d866e1f9cf916288c8ba2c4e4c6'
  is: 'false'
  says: the address in owner() does not hold the admin role
  for:
  - notes
- id: ownercomment
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  line: 1513
  has: address public owner; // just for opensea
  says: owner is a display field, not an access control
  for:
  - notes
- id: grant
  source: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  file: ERC721MintWithSig.sol
  line: 1418
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role
  for:
  - action
- id: minteradmin
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role governs the minter role
  for:
  - notes
- id: minter
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xc55ee5a5f83b95f6da9d0fa5695f9d14d7c97cc7'
  is: 'true'
  says: 0xc55ee5a5..., the signer recovered from the claim of token 98, holds the minter role
  for:
  - what
- id: mintercode
  code: '0xc55ee5a5f83b95f6da9d0fa5695f9d14d7c97cc7'
  is: empty
  says: the minter has no code at the block
  for:
  - notes
- id: claimtx
  tx: '0x779ebb43f210468bc0e5627f211d971f92f2f5c3faf25ee9501b321ef7ae828b'
  to: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  ok: true
  says: a claim call to this contract succeeded
  for:
  - evidence-2
- id: token98
  call: '0x74a7f2a3afa8b0cb577985663b5811901a860619'
  fn: ownerOf(uint256)(address)
  args:
  - '98'
  is: '0xef86b2c8740518548ae449c4c3892b4be0475d8c'
  says: token 98 belongs to the account named in that claim
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-74a7f2a3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC721MintWithSig: claim mints only with an ECDSA signature from a MINTER_ROLE holder (no ERC-1271);
    the minter can also mint directly with mintWithURI, so the signed claim is a shortcut: moved from PQ-17 to PQ-19
    (signed-shortcut-lost), LOW to INFORMATIONAL. Claims closed on 2022-12-31 but the admin EOA (nonce 8) can reopen
    them with setDeadline. Header admin field reads owner(), a display-only field; the DEFAULT_ADMIN_ROLE holder
    is 0x0de57296… (listed on the task for an owner). Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "e6e355b2cca228129bb22e4d9f5677b6ad1424d9e1dd77ad7a33220c0eb206fd"
related: []
---

## What happens

The Bridge NFT mints a token to anyone holding a claim signed by an address with the minter role. Claims closed at the end of 2022; the admin can reopen them. If the minter's account takes real code, its claims stop counting; it can still mint by direct call.

## Evidence

- [claim](https://etherscan.io/address/0x74a7f2a3afa8b0cb577985663b5811901a860619#code) mints only when the ECDSA signer holds the minter role; mintWithURI lets the minter mint directly.
- [A claim](https://etherscan.io/tx/0x779ebb43f210468bc0e5627f211d971f92f2f5c3faf25ee9501b321ef7ae828b) of token 98 succeeded in December 2022.

## Reviewer notes

### Mechanism

claim (line 1564) requires _verify(_hash(account, tokenId, uri), signature) (line 1567); _verify (line 1619) recovers the signer of the eth-signed hash of tokenId, account and uri with OpenZeppelin ECDSA (ecrecover, line 78) and requires hasRole(MINTER_ROLE, signer). claimBatch loops over claim. withinDeadline (line 1527) blocks claims after deadline, which is 1672502399 (2022-12-31) at the block; setDeadline (line 1556) lets DEFAULT_ADMIN_ROLE change it. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), so an admin can grant and revoke minters with grantRole/revokeRole (line 1418). mintWithURI (line 1622) lets a minter mint any unused token id to any address by a direct call, with no deadline. The claim of token 98 (tx 0x779ebb43...) recovers 0xc55ee5a5f83b95f6da9d0fa5695f9d14d7c97cc7, which holds MINTER_ROLE at the block, has no code and nonce 0. 0x0de572963d910af0faafcde316320373dfe6469a (the deployer, nonce 8, no code) holds DEFAULT_ADMIN_ROLE. The owner() variable, 0xcd62cd8e..., is only a display field (comment 'just for opensea') and holds no role.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a key that only a stored-key rotation can fix (the old root issue): the minter can do the same act directly with mintWithURI (line 1622), so the claim signature is a shortcut beside a direct call.
- Ruled out: an ERC-1271 path for a minter with code: _verify has none (line 1619).
- Ruled out: a path closed for good: the deadline has passed, but the admin 0x0de57296... is an account without code holding DEFAULT_ADMIN_ROLE and can reopen claims with setDeadline.
- Ruled out: the header admin 0xcd62cd8e..., which the scaffold read from owner(): it holds neither DEFAULT_ADMIN_ROLE nor MINTER_ROLE and is a display field set by setOwner; the role admin is 0x0de57296..., which no getter returns as an address, so the header keeps the scaffold's value.
- Ruled out: a rated issue: no fixed gas amount (ECDSA.recover uses the ecrecover builtin with all gas), and a claim is checked in the same call that mints, so nobody holds a signature acted on earlier.
- Ruled out: other holders of DEFAULT_ADMIN_ROLE or MINTER_ROLE: the contract does not enumerate roles; only the two addresses above were checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
