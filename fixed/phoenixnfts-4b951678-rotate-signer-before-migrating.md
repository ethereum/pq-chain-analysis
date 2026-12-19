---
id: phoenixnfts-4b951678-rotate-signer-before-migrating
format: 2
title: NFT bridge refuses operator keys that move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  name: PhoenixNFTs
  code: verified
  code_url: https://etherscan.io/address/0x1022bf304c2c6825aa3d3afe525bf7b794ab2317#code
  proxy_of: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc6890774344f41a92788b6a8f8854b3d4f35a334'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant NFT_OPERATOR to a new signing key with grantRole before an operator key, such as the owner's, moves
  to real code.
evidence_level: source
checks:
- id: unlock
  source: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  file: contracts/nft.sol
  lines:
  - 198
  - 235
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchMintOrUnlock mints or transfers ids held by the contract to the caller after the signature check
  for:
  - what
- id: lock
  source: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  file: contracts/nft.sol
  lines:
  - 244
  - 268
  has: _bridgeLockTransfer(_msgSender(), address(this), tokenIds[i]);
  says: batchLockNFT moves the caller's ids into the contract after the signature check
  for:
  - what
- id: role
  source: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  file: contracts/nft.sol
  lines:
  - 276
  - 283
  has: return hasRole(NFT_OPERATOR , signer);
  says: the recovered signer must hold NFT_OPERATOR
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  file: contracts/openzeppelin/contracts/utils/VerifyByteSignature.sol
  line: 32
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x1022bf304c2c6825aa3d3afe525bf7b794ab2317'
  file: contracts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  lines:
  - 143
  - 160
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin grants and revokes it
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: NFT_OPERATOR is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: ownerhasadmin
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: ownerop
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: true
  says: the owner holds NFT_OPERATOR
  for:
  - evidence-2
- id: zeroop
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address does not hold NFT_OPERATOR
  for:
  - notes
- id: ownercode
  code: '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: owner()(address)
  is: '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  says: the contract's owner
  for:
  - notes
- id: paused
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: held
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  is: 1
  says: the contract holds one of its own NFTs, locked
  for:
  - what
- id: granted
  logs: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  from: 22508163
  to: 22508163
  count: 1
  says: NFT_OPERATOR was granted, to the owner, at block 22,508,163
  for:
  - action
- id: other1
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x1e0049783f008a0085193e00003d00cd54003c71'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
  for:
  - notes
- id: other2
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0xa094e566b61b3c2d88acf7cc15e3dd0fa83f32af'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
  for:
  - notes
- id: other3
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x4217a346c8b48731641327b65bb6f6d3243d64e2'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
  for:
  - notes
- id: other4
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0xb8e4526e0da700e9ef1f879af713d691f81507d8'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
  for:
  - notes
- id: other5
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
  for:
  - notes
- id: other6
  call: '0x4b95167877fd498d62153e6dac6a167bdb8f20f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc'
  - '0x6fa303e72bed54f515a513496f922bc331e2f27e'
  is: false
  says: a grantee of another role does not hold NFT_OPERATOR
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
- who: r-4b951678, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 and action: ''the one NFT_OPERATOR'' / ''the one operator key'' is not backed (roles
    are not enumerable, the grant-log check covers one block); say the owner holds NFT_OPERATOR, or back exclusivity
    with a full RoleGranted/RoleRevoked read for NFT_OPERATOR (the card was edited after this answer)'
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: PhoenixNFTs proxy. Signed unlock and lock recover with plain ecrecover and accept only
    an NFT_OPERATOR holder; no ERC-1271. Nothing breaks unless an operator key moves to code: PQ-17 INFORMATIONAL.
    The owner (no code, nonce 116) holds NFT_OPERATOR and the admin role and can grant the role to a new key. Correction
    after the refuter: the card said the owner is the one operator; roles cannot be enumerated, so evidence-2 and
    the action now say only that the owner holds the role.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "0396ec6fbf734009dcb085fcc7a6c23998363fe967bf7a4a87cc9d234ecf3b20"
related: []
---

## What happens

This NFT contract mints or unlocks, and locks, a user's NFTs for bridging when an NFT_OPERATOR key signs the request with ECDSA. An operator key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is not paused and holds one locked NFT.

## Evidence

- The [verified source](https://etherscan.io/address/0x1022bf304c2c6825aa3d3afe525bf7b794ab2317#code) recovers the signer with ecrecover and accepts it only if it holds NFT_OPERATOR.
- The [owner](https://etherscan.io/address/0x7fa859b1e10782ae660154f9e6b62df8e2561476), a key without code, holds NFT_OPERATOR and the admin role, so it can grant the operator role to another key.

## Reviewer notes

### Mechanism

batchMintOrUnlock (nft.sol 198-235) and batchLockNFT (244-268) check array length, an expiry, an unused nonce, then build a message over chain id, the caller, the token ids and the nonce, and call _verifySignature (276-283). It recovers the signer with plain ecrecover over the eth-signed hash (VerifyByteSignature.sol 23-33) and returns hasRole(NFT_OPERATOR, signer). There is no ERC-1271 branch. On success the unlock mints new ids or transfers ids the contract holds to the caller; the lock moves the caller's ids to the contract. NFT_OPERATOR's role admin is DEFAULT_ADMIN_ROLE, held by owner 0x7fa8...1476 (an account without code, nonce 116), which can grant and revoke the role with grantRole and revokeRole and itself holds NFT_OPERATOR (granted at block 22,508,163). The roles cannot be enumerated (no getRoleMemberCount), so other holders are not ruled out by a check; the six later grants in the logs were of another role. The same owner owns the ProxyAdmin, so the implementation can also be upgraded. At the block the contract is not paused (the pause would not block the lock into the contract anyway), paniniLock is on, total supply is 17 and the contract holds one token id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an operator with code: _verifySignature has none (nft.sol 276-283).
- Ruled out: the zero address holding NFT_OPERATOR (a failed recovery would then pass): hasRole(NFT_OPERATOR, 0x0) is false at the block.
- Ruled out: a direct operator function that releases a locked NFT without a signature: batchMint and safeMint only mint new ids; only batchMintOrUnlock transfers ids the contract holds. A direct mint path exists for new ids, but an admin upgrade or role grant is still the fix.
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery is a plain ecrecover forwarding all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
