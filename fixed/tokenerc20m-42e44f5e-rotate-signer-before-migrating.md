---
id: tokenerc20m-42e44f5e-rotate-signer-before-migrating
format: 2
title: Token's signed mints stop if its minter account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter account moves to real code, and the admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  name: TokenERC20M
  code: verified
  code_url: https://etherscan.io/address/0x5ff0c79ef873071d9f9b0bd03d5c532a4be0b77f#code
  proxy_of: '0x5ff0c79ef873071d9f9b0bd03d5c532a4be0b77f'
  copies: 3
  family: 7eba1deefdabecad4afa40ad82f8f2c2
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new plain key and revoke the old one before moving the minter account to real
  code.
evidence_level: source
checks:
- id: mintsig
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: contracts/prebuilts-migration/token/TokenERC20M.sol
  line: 195
  has: function mintWithSignature(MintRequest calldata _req, bytes calldata _signature) external payable nonReentrant
    {
  says: mintWithSignature is the external entry of the signed mint
  for:
  - evidence-1
  - what
- id: recover
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: contracts/prebuilts-migration/token/TokenERC20M.sol
  line: 278
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the mint request's signer is recovered with ECDSA from its EIP-712 hash
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers through the ecrecover precompile
  for:
  - justification
  - what
- id: minterrole
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: contracts/prebuilts-migration/token/TokenERC20M.sol
  line: 191
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered signer must hold MINTER_ROLE and the request uid must be unused
  for:
  - evidence-1
  - justification
  - what
- id: initroles
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: contracts/prebuilts-migration/token/TokenERC20M.sol
  lines:
  - 114
  - 115
  has: _setupRole(MINTER_ROLE, _defaultAdmin);
  says: initialize gives the default admin both the admin role and the minter role
  for:
  - evidence-2
- id: grant
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes a role by a direct call
  for:
  - action
  - evidence-2
- id: clone
  bytecode: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  has: 363d3d373d3d3d363d735ff0c79ef873071d9f9b0bd03d5c532a4be0b77f5af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone that delegates to 0x5ff0c79e…b77f
  for:
  - what
- id: minters
  call: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds MINTER_ROLE at the block
  for:
  - what
- id: minter0
  call: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  says: the account that holds MINTER_ROLE
  for:
  - what
- id: mintercode
  code: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  is: empty
  says: 'the account that holds the minter and admin roles is a plain key with no code: it can sign and rotate today'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin0
  call: '0x42e44f5e718d15927d10df3ffb2f6a119d274e76'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  says: the same account holds DEFAULT_ADMIN_ROLE, which can grant and revoke MINTER_ROLE
  for:
  - action
  - evidence-2
  - justification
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
- who: r-42e44f5e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (confirmed): an EIP-1167 clone of TokenERC20M whose
    signed mint accepts only a signer holding the minter role, recovered by ECDSA with no ERC-1271 path. Live: one
    plain key holds the minter and admin roles and can rotate the minter with grantRole and revokeRole. The refuter
    agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature recovers via ECDSA and needs MINTER_ROLE (TokenERC20M.sol 191-198, 278); node shows one codeless key holding minter and admin roles; grantRole/revokeRole rotate it"
  claims: "d1136024640f1652bda2f19ce1217ef196d03bc7dc7c54893178c6a5e522336e"
related: []
---

## What happens

This token mints to a buyer who presents a request signed with ECDSA by an account with its minter role. At the block one plain key holds both the minter and admin roles, so the signed path is live. If that account moves to real code its requests stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x42e44f5e718d15927d10df3ffb2f6a119d274e76#code) recovers the request's signer with ECDSA and requires that it holds the minter role.
- [grantRole](https://etherscan.io/address/0x42e44f5e718d15927d10df3ffb2f6a119d274e76#code) lets the admin give the minter role to a new key and revokeRole removes the old one.

## Reviewer notes

### Mechanism

The address is a minimal (EIP-1167) clone whose code delegates every call to 0x5ff0c79e…b77f, which runs TokenERC20M. mintWithSignature (TokenERC20M.sol 195-204) calls verifyRequest (260-274), which calls verify (189-192): recoverAddress (277-279) hashes the request with EIP-712 and recovers it with OpenZeppelin's ECDSAUpgradeable (ecrecover, line 139); verify requires the uid unused and hasRole(MINTER_ROLE, signer). verifyRequest then requires the request's own validity window, a non-zero recipient and quantity, and marks the uid. collectPrice (231-251) takes the price from the caller; _mintTo mints; ERC20Votes._mint caps supply at 2^224-1 (line 204). No pause exists in the contract. initialize (92-121) gives DEFAULT_ADMIN_ROLE and MINTER_ROLE to the default admin; MINTER_ROLE's admin is DEFAULT_ADMIN_ROLE, so grantRole/revokeRole (AccessControlUpgradeable 151, 166) by the admin replace the signer. The admin acts by a direct call, so an admin account that moved to real code can still rotate.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: no isValidSignature or 0x1626ba7e anywhere in the verified source; recovery is ECDSA only.
- Ruled out: a direct twin for buyers: mintTo (line 184) lets the minter mint for free by a direct call, but it is not the buyer's paid mint, so the signed service is lost (not a signed shortcut).
- Ruled out: permit and delegateBySig (OpenZeppelin ERC20Permit/ERC20Votes) recover the holder's own signature and keep approve and delegate as direct calls: a separate signed-shortcut issue, not this card.
- Ruled out: the implementation 0x5ff0c79e…b77f is a separate address; this card covers the clone users call, which the clone check ties to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
