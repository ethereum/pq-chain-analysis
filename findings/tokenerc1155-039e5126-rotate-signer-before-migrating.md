---
id: tokenerc1155-039e5126-rotate-signer-before-migrating
format: 2
title: Signed mints of this ERC-1155 fail if its minter key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter key moves its account to real code; the admin can grant the minter role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  name: TokenERC1155
  code: verified
  code_url: https://etherscan.io/address/0x039e5126addfe6d576df9b89ff7130fe6792e09b#code
  copies: 14
  family: ed757d4ead654e67b1d27d6922747be8
  admin: '0x3fae3634e4da5dc0086efd6cb7340ca174562588'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the minter account moves to real code, grant the minter role to a new key with grantRole and sign
  mint requests with it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 397
  - 398
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 202
  - 204
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered signer must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: verifyreq
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 245
  - 246
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature runs the signature check before minting
  for:
  - evidence-1
- id: zero
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, and recover reverts
  for:
  - what
- id: no1271
  bytecode: '0xbed3a39f346c42b67fee1c8916540d6d8fd86614'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0xbed3a39f346c42b67fee1c8916540d6d8fd86614'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: grant
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role grants it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role revokes it
  for:
  - evidence-2
- id: roleadmin
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin1
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin0
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x3fae3634e4da5dc0086efd6cb7340ca174562588'
  says: the admin is 0x3fae...2588
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter1
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: the minter role has one member
  for:
  - action
  - evidence-2
  - what
- id: minter0
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0x3fae3634e4da5dc0086efd6cb7340ca174562588'
  says: the minter is 0x3fae...2588
  for:
  - action
  - evidence-2
  - what
- id: ownerdeleg
  code: '0x3fae3634e4da5dc0086efd6cb7340ca174562588'
  is: delegation
  target: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  says: the admin and minter account holds an EIP-7702 delegation
  for:
  - what
- id: directmint
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 213
  - 218
  has: ) external nonReentrant onlyRole(MINTER_ROLE) {
  says: a minter can mint by a direct call, without a signed request
  for:
  - notes
- id: pay
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: contracts/prebuilts/token/TokenERC1155.sol
  line: 466
  has: CurrencyTransferLib.transferCurrency(_req.currency, _msgSender(), saleRecipient, totalPrice - platformFees);
  says: the caller of a signed mint pays the price to the sale recipient
  for:
  - notes
- id: clone
  bytecode: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  has: 73bed3a39f346c42b67fee1c8916540d6d8fd866145af4
  says: the clone delegates to 0xbed3...6614
  for:
  - notes
- id: clonesize
  code: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  is: contract
  bytes: 44
  says: the address holds a 44-byte minimal clone
  for:
  - notes
- id: implowner
  call: '0xbed3a39f346c42b67fee1c8916540d6d8fd86614'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no owner
  for:
  - notes
- id: implnoadmin
  call: '0xbed3a39f346c42b67fee1c8916540d6d8fd86614'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0'
  says: the implementation has no admin
  for:
  - notes
- id: supply0
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: totalSupply(uint256)(uint256)
  args:
  - '0'
  is: '403'
  says: 403 tokens of id 0 are minted
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: allgas
  source: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls ecrecover through Solidity with all remaining gas
  for:
  - notes
- id: owner
  call: '0x039e5126addfe6d576df9b89ff7130fe6792e09b'
  fn: owner()(address)
  is: '0x3fae3634e4da5dc0086efd6cb7340ca174562588'
  says: the clone owner is 0x3fae...2588, the same account as the admin and minter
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
- who: r-039e5126, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenERC1155 (thirdweb) at 0x039e5126 is a 44-byte clone that runs implementation 0xbed3...6614.
    mintWithSignature recovers the request signer with OZ ECDSA.recover and requires hasRole(MINTER_ROLE, signer).
    There is no ERC-1271 path, and a zero recovery reverts. At block 26438999 a single account, 0x3fae...2588, holds
    both the minter role and DEFAULT_ADMIN_ROLE, which is the minter role''s admin. That account has an EIP-7702
    delegation, so it still recovers, and it can call grantRole and revokeRole. The path is live: the clone is initialized
    and 403 tokens of id 0 are minted, with no pause on signed mints. The token holds no ETH. mintTo by the minter
    is a different act: there is no buyer request and no payment. Rated INFORMATIONAL, migration notice, PQ-17 rotate-signer-before-migrating.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live ECDSA-only signed mints; pinned reads confirm the delegated minter/admin and role rotation. No duplicate exists; minter-only mintTo does not replace buyer mints."
  claims: "4971eefea59cb0abbef5cf7c9ffd35496e42960932ad79aaee6e9c7ab093e0a0"
related: []
---

## What happens

This ERC-1155 mints to anyone who submits a request signed with ECDSA by a holder of its minter role, one account at the block, which also holds the admin role. If that account takes real code, its signed mints fail; its EIP-7702 delegation keeps working.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x039e5126addfe6d576df9b89ff7130fe6792e09b#code) recovers the request's signer with ECDSA and requires it to hold the minter role; the code never asks that account.
- The [admin](https://etherscan.io/address/0x3fae3634e4da5dc0086efd6cb7340ca174562588), the only minter at the block, can grant and revoke the minter role.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to 0xbed3...6614 (TokenERC1155). mintWithSignature calls verifyRequest, which calls verify: recoverAddress hashes the request as EIP-712 and recovers the signer with OpenZeppelin ECDSA.recover, which reverts with 'ECDSA: invalid signature' when ecrecover returns zero. verify then requires the uid unused and hasRole(MINTER_ROLE, signer); verifyRequest checks the validity window, recipient and quantity and marks the uid used. The function mints the requested token id and collects the signed price from the caller for the sale recipient. Under EIP-8151 a minter account with real code recovers zero, so its requests revert; an EIP-7702 delegated account still recovers. The minter role's admin role is DEFAULT_ADMIN_ROLE; its one member 0x3fae...2588, also the owner and the one minter, holds an EIP-7702 delegation at the block and can call grantRole and revokeRole directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: verify recovers with ECDSA only (lines 202-204), and neither isValidSignature selector is in the implementation's code.
- Ruled out: the same act by a direct call: the minter can call mintTo itself (lines 213-230), but that mints without the buyer's request, its validity window, uid and payment, so it is a different act.
- Ruled out: an unused implementation: this address is an initialized clone with its own owner, name and 403 tokens of id 0 minted; the implementation it runs has owner zero and no admin.
- Ruled out: a gas budget fixed in code: recover calls ecrecover through Solidity, which forwards all gas (ECDSA line 139).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
