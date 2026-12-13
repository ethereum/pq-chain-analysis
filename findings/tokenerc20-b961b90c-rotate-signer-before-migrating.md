---
id: tokenerc20-b961b90c-rotate-signer-before-migrating
format: 2
title: Signed mint requests stop if a minter's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter's account moves to real code; the admin can grant the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xb4196f787cc021ee1a481337eb5ecbc24dc936c4#code
  proxy_of: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  copies: 179
  family: 2324a018f31c7edb0f88fbda09bf6355
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a plain key for mint requests before any minter's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  file: contracts/token/TokenERC20.sol
  lines:
  - 162
  - 164
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a mint request counts only when its uid is unused and the recovered signer holds MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  file: contracts/token/TokenERC20.sol
  line: 257
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the signer is recovered with ECDSA from the EIP-712 hash of the request
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: mintsig
  source: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  file: contracts/token/TokenERC20.sol
  lines:
  - 168
  - 177
  has: collectPrice(saleRecipient, _req.currency, _req.price); _mintTo(receiver, _req.quantity);
  says: mintWithSignature verifies the request, collects its price and mints to the receiver
  for:
  - what
- id: grant
  source: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 136
  - 138
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a holder of the role's admin role grants it by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minters
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account holds MINTER_ROLE at the block
  for:
  - action
  - evidence-3
  - what
- id: minter0
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xa42e0eb9b0552064884aaea136c41aaf3f6e7043'
  says: the only holder of MINTER_ROLE at the block
  for:
  - action
  - evidence-3
  - what
- id: admins
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE, the minter role's admin, at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin0
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa42e0eb9b0552064884aaea136c41aaf3f6e7043'
  says: the only holder of DEFAULT_ADMIN_ROLE at the block, the same account as the minter
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: paused
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block, so signed mints run
  for:
  - evidence-3
- id: supply
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at the block, so the clone is initialized and in use
  for:
  - evidence-3
- id: holder-code
  code: '0xa42e0eb9b0552064884aaea136c41aaf3f6e7043'
  is: empty
  says: the one minter and admin is a plain account with no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b961b90c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The same TokenERC20 clone: paid mint requests count only when the ECDSA signer holds the minter
    role, and the admin can grant that role to another key; one account without code holds both roles; not paused.
    Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify accepts a request only if the ECDSA signer has the minter role (verify, recover); the admin can grantRole (grant); one plain account holds both roles (minter0, admin0); not paused (paused)"
  claims: "c32fcc464c6f2d9748f52b0318b10a63423091fc4a36adb4ff3c6650a73f71f2"
related: []
---

## What happens

This token mints to whoever brings a mint request signed with ECDSA by an account holding the minter role, and takes the request's price. If its one minter's account moves to real code, its requests stop counting until the admin, the same account, grants the role to another key.

## Evidence

- [verify](https://etherscan.io/address/0xb961b90c4e1f3717eecc04625efd2136f6c62adf#code) accepts a mint request only when the ECDSA signer holds the minter role.
- The [admin](https://etherscan.io/address/0xb961b90c4e1f3717eecc04625efd2136f6c62adf#code) can grant the minter role to another key with grantRole.
- At the block the token is not paused and has a supply; one [plain account](https://etherscan.io/address/0xa42e0eb9b0552064884aaea136c41aaf3f6e7043) holds both the minter and the admin role.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of TokenERC20 (thirdweb), with its own state. mintWithSignature calls verifyRequest, which calls verify: recoverAddress hashes the request with EIP-712 and recovers the signer with OpenZeppelin ECDSA (ecrecover), then requires that the request uid is unused and that hasRole(MINTER_ROLE, signer). verifyRequest then checks the request's validity window and marks the uid used. collectPrice takes the price (when it is not zero, it also asks the thirdweb fee contract for its share), and _mintTo mints; _beforeTokenTransfer requires the token not paused (ERC20Pausable). MINTER_ROLE is granted by initialize to the default admin, and its admin role is DEFAULT_ADMIN_ROLE (0x00), since TokenERC20 never calls _setRoleAdmin; grantRole and revokeRole are direct calls by a holder of that role, with no signature, so an admin whose account has real code can still rotate the minter. Under EIP-8151 a minter whose account takes real code recovers nothing, so its requests fail until another key holds the role. At the block one plain account (no code) holds both MINTER_ROLE and DEFAULT_ADMIN_ROLE, and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 179 addresses run this code.
- Ruled out: an ERC-1271 path for minters with code: verify uses ECDSA recover only (TokenERC20.sol lines 162-164, 256-258; ECDSAUpgradeable.sol line 169).
- Ruled out: a direct path for the same act: mintTo (lines 156-159) lets a minter mint directly, but it collects no price, so the paid sale by signed request has no direct equivalent; the notice stays a rotation notice, not a lost shortcut.
- Ruled out: permit and delegateBySig on this token are a separate signed-shortcut row of this address, left to it.
- Ruled out: relayed calls through the trusted forwarders (ERC-2771) are checked by the forwarder contract, not here.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: an upgrade path: the clone points at a fixed implementation that has no upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
