---
id: loyaltycard-5828af42-rotate-signer-before-migrating
format: 2
title: Loyalty card vouchers stop minting if the minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter moves its account to real code, and the admin can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  name: LoyaltyCard
  code: verified
  code_url: https://etherscan.io/address/0x5828af4270f29479c934e6d5eef2ee05b583f4cf#code
  copies: 3
  family: b9118bfd201c861f535f580e0544f77f
  upgradeable: 'no'
  admin: '0x825d3710368a441ff0a90260797911a080c102ef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant MINTER_ROLE to a new signing key and revoke the old one before the minter's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 81
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the signer of the mint request is recovered with ECDSA over its EIP-712 hash
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: verify
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  lines:
  - 48
  - 49
  has: success = !minted[_req.uid] && _isAuthorizedSigner(signer);
  says: verify accepts the request only when the recovered signer is authorized
  for:
  - evidence-1
  - what
- id: authorized
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: contracts/prebuilts/loyalty/LoyaltyCard.sol
  lines:
  - 306
  - 307
  has: return hasRole(MINTER_ROLE, _signer);
  says: an authorized signer is a holder of MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: contracts/prebuilts/loyalty/LoyaltyCard.sol
  lines:
  - 164
  - 168
  has: external onlyRole(MINTER_ROLE) nonReentrant returns (uint256 tokenIdMinted) {
  says: mintTo lets a MINTER_ROLE holder mint by a direct call, without a signature
  for:
  - what
- id: grant
  source: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  file: contracts/extension/Permissions.sol
  lines:
  - 90
  - 91
  has: _checkRole(_getRoleAdmin[role], msg.sender);
  says: grantRole lets the role's admin, as the direct caller, grant a role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x825d3710368a441ff0a90260797911a080c102ef'
  says: the DEFAULT_ADMIN_ROLE holder
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x825d3710368a441ff0a90260797911a080c102ef'
  is: empty
  says: the admin and minter has no code at the block
  for:
  - notes
- id: minter
  call: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x825d3710368a441ff0a90260797911a080c102ef'
  says: the same account holds MINTER_ROLE
  for:
  - evidence-2
- id: mintercount
  call: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds MINTER_ROLE
  for:
  - evidence-2
- id: clone
  bytecode: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  has: 73a25fa805b80af6fd8e2d570429e38aa61f8770df5af4
  says: the clone delegates every call to a constant implementation address
  for:
  - upgradeable
- id: size
  code: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  is: contract
  bytes: 44
  says: the clone is 44 bytes with no upgrade function
  for:
  - upgradeable
- id: adminnonce
  nonce: '0x825d3710368a441ff0a90260797911a080c102ef'
  is: 24
  says: the admin and minter has sent 24 transactions
  for:
  - notes
- id: minted
  call: '0x5828af4270f29479c934e6d5eef2ee05b583f4cf'
  fn: totalMinted()(uint256)
  is: '1'
  says: one card has been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5828af42, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LoyaltyCard, a clone: signed mints need a minter recovered by ECDSA; the live admin can give the
    role to a new key. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mints need an ECDSA signer with the minter role; the live admin grants that role to a new key by a direct call: PQ-17, covered."
  claims: "8fc93b5f56f566a3d1dffffd0240b5e74acba6b23b8a74a3e5a263f3d2c0126f"
related: []
---

## What happens

This loyalty card collection mints a card for a request signed with ECDSA by a holder of the minter role. If that holder's account takes real code, its signed requests stop minting; an EIP-7702 delegation keeps working. The minter can still mint directly with mintTo.

## Evidence

- [verify](https://etherscan.io/address/0x5828af4270f29479c934e6d5eef2ee05b583f4cf#code) recovers the request's signer with ECDSA and requires it to hold the minter role.
- [grantRole](https://etherscan.io/address/0x5828af4270f29479c934e6d5eef2ee05b583f4cf#code) lets the admin, one account that also holds the minter role, give the role to another key.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to the LoyaltyCard implementation 0xa25fa805…; the target is a constant in the clone, so it cannot be upgraded. mintWithSignature calls _processRequest, which calls verify (SignatureMintERC721Upgradeable lines 44-50): the EIP-712 hash of the request is recovered with OpenZeppelin ECDSA (line 81, ecrecover at ECDSAUpgradeable line 139) and the signer must hold MINTER_ROLE (LoyaltyCard line 306-307). There is no ERC-1271 branch. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin answers 0x00), and grantRole/revokeRole check msg.sender directly (Permissions lines 90-109), so the admin rotates the minter key by a direct call even after its own account takes code. At the block one account, 0x825d3710…, holds both the minter role and the admin role and is the owner; it has no code and has sent 24 transactions. One card has been minted. A minter can mint directly with mintTo (LoyaltyCard lines 164-170), but that path collects no price from the buyer, so the paid voucher flow is what is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a minter with code: verify and _recoverAddress (lines 44-50, 80-82) have none.
- Ruled out: Implementation code not in use: this address is an initialized clone with its own owner, admin and one minted card.
- Ruled out: A fixed or tight gas amount: the recovery goes through Solidity's ecrecover with all gas forwarded; nothing breaks with nobody migrating.
- Ruled out: A signature someone else already acted on: the request is checked in the same call that mints, so it is not a later re-check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
