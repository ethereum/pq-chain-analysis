---
id: erc721minter-6ad85107-rotate-signer-before-migrating
format: 2
title: Alethea iNFT minter stops if its signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key moves to real code; only an access manager can give its role to a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  name: ERC721Minter
  project: alethea-ai
  code: verified
  code_url: https://etherscan.io/address/0x6ad85107af103150d3df2b3d8f7c9662d89eacc8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6565
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signing key's account moves to real code, have an access manager grant the authorization role
  to a new key with updateRole.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  file: contracts/inft/ERC721Minter.sol
  lines:
  - 193
  - 196
  has: address signer = __deriveSigner(abi.encode(MINT_WITH_AUTHORIZATION_TYPEHASH, _from, _to, _id, _validAfter,
    _validBefore, _nonce), v, r, s); // perform message integrity and security validations require(signer == _from,
    "invalid signature");
  says: the mint recovers the signer of the authorization and requires it to be _from
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  file: contracts/inft/ERC721Minter.sol
  line: 197
  has: require(isOperatorInRole(signer, ROLE_AUTHORIZATION_MANAGER), "invalid access");
  says: the signer must hold the authorization manager role
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  file: contracts/lib/ECDSA.sol
  lines:
  - 93
  - 94
  has: address signer = ecrecover(hash, v, r, s); require(signer != address(0), "invalid signature");
  says: recovery is plain ecrecover, and an empty result reverts
  for:
  - justification
  - what
- id: rotate
  source: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  file: contracts/utils/AccessControl.sol
  lines:
  - 140
  - 145
  has: function updateRole(address operator, uint256 role) public { // caller must have a permission to update user
    roles require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: updateRole, callable by an access manager, sets any account's roles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-role
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: userRoles(address)(uint256)
  args:
  - '0x04ccc701d3ecf3a3b596409bf2c5ddbbba7dae01'
  is: 65536
  says: the key that signed the mints holds the authorization manager role (0x10000)
  for:
  - action
  - what
- id: signer-code
  code: '0x04ccc701d3ecf3a3b596409bf2c5ddbbba7dae01'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: grant
  logs: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 14879542
  to: 14881541
  count: 1
  has: 04ccc701d3ecf3a3b596409bf2c5ddbbba7dae01
  says: after deployment, 0x1a3d...5047 granted the role to the signing key
  for:
  - notes
- id: granter-role
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: userRoles(address)(uint256)
  args:
  - '0x1a3d5fb6bcdf28327004f832c5ca30d16bf45047'
  is: 0
  says: the account that granted the role holds no role at the block
  for:
  - notes
- id: feature
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: features()(uint256)
  is: 1
  says: the redeem feature is enabled
  for:
  - what
- id: count
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: tokenMintCount()(uint256)
  is: 3330
  says: 3,330 tokens minted through this contract
  for:
  - what
- id: limit
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: maxTokenMintLimit()(uint256)
  is: 5000
  says: the mint limit is 5,000
  for:
  - what
- id: target
  call: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  fn: targetContract()(address)
  is: '0xce69a87c02baa8c5f17ed7eb8b1c2657afc2e1af'
  says: the NFT contract this minter mints on
  for:
  - project
- id: target-name
  call: '0xce69a87c02baa8c5f17ed7eb8b1c2657afc2e1af'
  fn: name()(string)
  is: iNFT Assets by Alethea AI
  says: the target names itself iNFT Assets by Alethea AI
  for:
  - project
  - what
- id: target-role
  call: '0xce69a87c02baa8c5f17ed7eb8b1c2657afc2e1af'
  fn: userRoles(address)(uint256)
  args:
  - '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  is: 65536
  says: the target still gives this minter role 0x10000
  for:
  - notes
- id: team
  source: '0x6ad85107af103150d3df2b3d8f7c9662d89eacc8'
  file: contracts/interfaces/AletheaERC721Spec.sol
  line: 5
  has: '@title Alethea Mintable ERC721'
  says: the verified source names the target interface as Alethea's
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate. The Alethea iNFT minter mints only
    with an ECDSA authorization from a key holding its authorization manager role (0x04cc...ae01); minting is open
    (3,330 of 5,000). The refuter answered unsure: no current holder of the access manager role is shown (the granter
    0x1a3d...5047 holds none now). The reader corrected the card so it no longer assumes a rotation: What happens,
    justification and action now say only an access manager can move the role and none is known. Finding the holder
    needs the RoleUpdated history over 11.5M blocks, beyond the gateway''s 10,000-block reads, so the question stays
    open; whether rotation or upgrade-only, the rating is the same INFORMATIONAL notice.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithAuthorization requires an ECDSA signer holding role 0x10000 (ERC721Minter.sol:193-197), signer holds it with no code, feature on, 3330/5000; updateRole needs access manager"
  claims: "0af978ba0a05f68bc5f5389435e9cde420cbf84c9f438465376a469c7a8b1d09"
related: []
---

## What happens

It mints Alethea iNFTs to callers with an ECDSA authorization from a key holding its authorization manager role. Its signing key holds that role, and 3,330 of 5,000 are minted. If that key takes real code, mints stop until an access manager moves the role to a new key; none is known now.

## Evidence

- [mintWithAuthorization](https://etherscan.io/address/0x6ad85107af103150d3df2b3d8f7c9662d89eacc8#code) recovers the signer with ECDSA and requires it to hold the authorization manager role.
- [updateRole](https://etherscan.io/address/0x6ad85107af103150d3df2b3d8f7c9662d89eacc8#code) lets a holder of the access manager role give a role to another key.

## Reviewer notes

### Mechanism

mintWithAuthorization and mintBatchWithAuthorization (ERC721Minter.sol, lines 176-264) check that the redeem feature is on and the mint limit is not reached, recover the EIP-712 signer with ECDSA.recover (ECDSA.sol, lines 71-97, which reverts when ecrecover returns zero), require it to equal _from and to hold ROLE_AUTHORIZATION_MANAGER (0x10000), require _to to be the caller, then mint on the immutable target, the iNFT contract. There is no ERC-1271 path and no mint without a signature. The role is stored in userRoles and changed by updateRole (AccessControl.sol, lines 140-149), which needs ROLE_ACCESS_MANAGER. At block 26,438,999 the recovered signer 0x04cc...ae01 has role 0x10000, no code and nonce 0; features() is 1; 3,330 of 5,000 are minted. The role was granted in transaction 0xa864741c...d50d at block 14,879,651 by 0x1a3d...5047, which holds no role at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: __deriveSigner and ECDSA.recover have none (ERC721Minter.sol lines 300-312, ECDSA.sol lines 71-97).
- Ruled out: a mint without a signature: the contract has no other function that calls mint or mintBatch on the target.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through a Solidity ecrecover call; the dossier lists no replay and no gas constant.
- Ruled out: a closed path: the redeem feature is enabled (features() = 1) and the mint limit (5,000) is not reached (3,330 minted); the target still gives this contract role 0x10000. No call to it in the 90 days before the block; its last known recovery is at block 24,146,761.

### Questions

- Who holds ROLE_ACCESS_MANAGER (bit 255) at block 26,438,999? The account that granted the signing role, 0x1a3d5fb6bcdf28327004f832c5ca30d16bf45047, has no role at the block. If nobody holds it, the key cannot be replaced and the root issue is signer-upgrade-only or fixed-signer, not rotation. Read the RoleUpdated logs (topic 0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f) of this address from block 14,879,542 to 26,438,999.
- Whose is the 6,567 USDC this address holds? The verified source has no function that moves tokens, and it plays no part in minting.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
