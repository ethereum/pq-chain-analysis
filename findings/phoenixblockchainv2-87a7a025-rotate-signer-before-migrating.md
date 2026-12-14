---
id: phoenixblockchainv2-87a7a025-rotate-signer-before-migrating
format: 2
title: PA Blockchain NFT requests fail if an operator key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An operator-role key breaks only if its account takes real code; the admin Safe can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  name: PhoenixBlockchainV2
  code: verified
  code_url: https://etherscan.io/address/0xf5cd64f91429a718da89fa6431886930944f6076#code
  proxy_of: '0xf5cd64f91429a718da89fa6431886930944f6076'
  copies: 2
  family: 4433731a6abd74b0abdf8a939a53853d
  upgradeable: 'yes'
  admin: '0xdeae9aad051c930cd0969ddfb832d0e39d3df5fb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Rotate any granted operator key before its account takes real code: grant the operator role to a new key
  with grantRole.'
evidence_level: source
checks:
- id: ecdsa
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 448
  - 450
  has: address signer = ECDSA.recover(digest, signature);
  says: _verifySignature recovers the request's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 451
  has: return hasRole(PANINI_NFT_OPERATOR, signer);
  says: the signature counts only if its signer holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: unlock
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 371
  - 389
  has: _safeTransfer(address(this), _msgSender(), tokenIds[i]);
  says: after the signature check, batchMintOrUnlock mints new tokens or releases tokens the contract holds in escrow
    to the caller
  for:
  - evidence-1
  - what
- id: lock
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 429
  - 434
  has: _bridgeLockTransfer(_msgSender(), address(this), tokenIds[i]);
  says: after the signature check, batchLockNFT moves the caller's tokens into the contract's escrow
  for:
  - evidence-1
  - what
- id: zero
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover then reverts
  for:
  - justification
  - what
- id: zerosim
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  data: '0xe27716e500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a request whose signature recovers no address reverts with ECDSAInvalidSignature at the block
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xf5cd64f91429a718da89fa6431886930944f6076'
  says: the code never asks a signer through ERC-1271
  has: 1626ba7e
  absent: true
  for:
  - what
- id: grant
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin grants it
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin revokes it
  for:
  - notes
- id: roleadmin
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safeadmin
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: owner()(address)
  is: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  says: the Safe is the contract's owner
  for:
  - notes
- id: safe-version
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-2
  - what
- id: safe-threshold
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs 2 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  fn: getOwners()(address[])
  is:
  - '0x00a5551c896484134b517de433149524bfabe722'
  - '0x6688e8d1b7fc1f5afc08b6f4f7f64108e46a1c55'
  - '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  says: the Safe has 3 owners
  for:
  - evidence-2
- id: grant-ok
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  from: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  is: 0x
  says: grantRole of the operator role called by the Safe succeeds at the block
  data: '0x2f2ff15d5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-ok
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  from: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  is: 0x
  says: revokeRole of the operator role called by the Safe succeeds at the block
  data: '0xd547741f5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - notes
- id: opconst
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: PANINI_NFT_OPERATOR()(bytes32)
  is: '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  says: the operator role's id
  for:
  - notes
- id: supply
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero
  for:
  - what
- id: selfbal
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  is: '0'
  says: the contract holds none of its own tokens in escrow
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: paused
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: paused()(bool)
  is: false
  says: transfers are not paused
  for:
  - notes
- id: name
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: name()(string)
  is: PA Blockchain
  says: the token's name
  for:
  - what
- id: mintflag
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: isMintingEnabled()(bool)
  is: false
  says: direct minting by operators is switched off at the block
  for:
  - notes
- id: directmint
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 252
  - 257
  has: require(isMintingEnabled, "Minting NFT is not enabled");
  says: an operator's direct batchMint needs the minting flag and only mints new tokens
  for:
  - notes
- id: padmin-owner
  call: '0xdeae9aad051c930cd0969ddfb832d0e39d3df5fb'
  fn: owner()(address)
  is: '0x00a5551c896484134b517de433149524bfabe722'
  says: the proxy admin that can upgrade the code is owned by 0x00a5...e722
  for:
  - notes
- id: padmin-eoa
  code: '0x00a5551c896484134b517de433149524bfabe722'
  is: empty
  says: the proxy admin's owner is an account without code
  for:
  - notes
- id: renounce
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 178
  has: function renounceRole(bytes32 role, address callerConfirmation) public virtual
  says: a holder can renounce its own role
  for:
  - notes
- id: builtin
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover builtin
  for:
  - notes
- id: init
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 124
  - 126
  has: _grantRole(PANINI_NFT_MANAGER, nftManager);
  says: initialize grants the admin and manager roles, not the operator role
  for:
  - notes
- id: xfer
  source: '0xf5cd64f91429a718da89fa6431886930944f6076'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 556
  - 566
  has: _grantRole(PANINI_NFT_MANAGER, newOwner);
  says: an ownership change revokes the admin and manager roles from the old owner and grants them to the new one,
    nothing else
  for:
  - notes
- id: deploy-before
  code: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  at: 23982019
  is: empty
  says: the proxy had no code at block 23,982,019
  for:
  - notes
- id: deploy
  code: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  at: 23982020
  is: contract
  says: the proxy was deployed at block 23,982,020
  for:
  - notes
- id: op-grants
  logs: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  from: 23982020
  to: 23984019
  count: 0
  says: from deployment to block 23,984,019 the proxy logged no RoleGranted of the operator role
  for:
  - notes
- id: admin-grants-e
  logs: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 23982020
  to: 23984019
  count: 2
  has: 00a5551c896484134b517de433149524bfabe722
  says: in that range two RoleGranted of DEFAULT_ADMIN_ROLE were logged, one naming 0x00a5...e722
  for:
  - notes
- id: admin-grants-safe
  logs: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 23982020
  to: 23984019
  count: 2
  has: 31a4661a9883d0a5f2bd6d9356d2ee0f08078458
  says: one of those two RoleGranted of DEFAULT_ADMIN_ROLE names the Safe
  for:
  - notes
- id: e-admin-then
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  at: 23984019
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00a5551c896484134b517de433149524bfabe722'
  is: false
  says: 0x00a5...e722 lacks DEFAULT_ADMIN_ROLE at block 23,984,019
  for:
  - notes
- id: e-admin-now
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00a5551c896484134b517de433149524bfabe722'
  is: false
  says: 0x00a5...e722 lacks DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
- id: safeadmin-then
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  at: 23984019
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE at block 23,984,019
  for:
  - notes
- id: pending-then
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  at: 23984019
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership change is pending at block 23,984,019
  for:
  - notes
- id: pending-now
  call: '0x87a7a025230c2b98475da45cf44bc2fd613683a9'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership change is pending at the block
  for:
  - notes
- id: safe-nonce-then
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  at: 23984019
  fn: nonce()(uint256)
  is: '1'
  says: the Safe's nonce is 1 at block 23,984,019
  for:
  - notes
- id: safe-nonce-now
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  fn: nonce()(uint256)
  is: '1'
  says: the Safe's nonce is still 1 at the block
  for:
  - notes
- id: safe-mods-then
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  at: 23984019
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no modules at block 23,984,019 (getModulesPaginated returns an empty list)
  for:
  - notes
- id: safe-mods-now
  call: '0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no modules at the block
  for:
  - notes
- id: e-nonce-then
  nonce: '0x00a5551c896484134b517de433149524bfabe722'
  at: 23984019
  is: 6
  says: 0x00a5...e722 has nonce 6 at block 23,984,019
  for:
  - notes
- id: e-nonce-now
  nonce: '0x00a5551c896484134b517de433149524bfabe722'
  is: 6
  says: 0x00a5...e722 still has nonce 6 at the block
  for:
  - notes
- id: e-code-then
  code: '0x00a5551c896484134b517de433149524bfabe722'
  at: 23984019
  is: empty
  says: 0x00a5...e722 has no code at block 23,984,019
  for:
  - notes
- id: padmin-owner-then
  call: '0xdeae9aad051c930cd0969ddfb832d0e39d3df5fb'
  at: 23984019
  fn: owner()(address)
  is: '0x00a5551c896484134b517de433149524bfabe722'
  says: 0x00a5...e722 owns the proxy admin at block 23,984,019
  for:
  - notes
- id: padmin-only-owner
  call: '0xdeae9aad051c930cd0969ddfb832d0e39d3df5fb'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x9623609d00000000000000000000000087a7a025230c2b98475da45cf44bc2fd613683a9000000000000000000000000f5cd64f91429a718da89fa6431886930944f607600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: the proxy admin's upgradeAndCall reverts OwnableUnauthorizedAccount for a caller that is not its owner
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
- who: r-87a7a025, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhoenixBlockchainV2 (PA Blockchain NFT), proxy 0x87a7a025 running 0xf5cd...6076. batchMintOrUnlock
    and batchLockNFT recover the request signer with OZ ECDSA.recover and accept it only if hasRole(PANINI_NFT_OPERATOR,
    signer). A zero recovery reverts ECDSAInvalidSignature, confirmed by simulation; there is no ERC-1271 path.
    The role admin is DEFAULT_ADMIN_ROLE, held by Safe 1.4.1 0x31a4 (2 of 3), which can grant the role. At block
    26438999 hasRole(operator) is false for the Safe, its 3 owners, proxy admin 0xdeae, royalty receiver 0x3029,
    the proxy and the implementation. initialize grants only the admin and manager roles. The signed mint, unlock
    and lock paths are dormant until the Safe grants the role. Role holders were not listed from logs. Supply is
    0, with no ETH and no escrowed tokens. INFORMATIONAL PQ-17 migration notice. Action: rotate any granted operator
    key before its account takes real code. A refuter objected; the author corrected the card, and the refuter then
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms operator-only ECDSA requests; pinned checks establish dormant paths, Safe role rotation and stated balances. No duplicate is listed."
  claims: "1abd5871aa2d5a239e5ae766fa32225f664f84f4364fc475dac42601bb9d5c1a"
related: []
---

## What happens

This PA Blockchain NFT mints, unlocks and locks tokens on requests signed with ECDSA by an operator-role key, granted by its admin Safe. Supply is zero and the contract holds none of its own tokens. A key whose account takes real code fails; an EIP-7702 delegation works.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xf5cd64f91429a718da89fa6431886930944f6076#code) recovers the request's signer with ECDSA and accepts it only if that signer holds the operator role.
- The [admin Safe](https://etherscan.io/address/0x31a4661a9883d0a5f2bd6d9356d2ee0f08078458), 2 of 3 owners, grants the operator role.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PhoenixBlockchainV2 at 0xf5cd...6076. batchMintOrUnlock and batchLockNFT check expiry and a single-use nonce, hash the request (contract, chain id, caller, token ids, nonce, expiry) as an eth-signed message and call _verifySignature, which recovers the signer with OpenZeppelin 5.1 ECDSA.recover and returns hasRole(PANINI_NFT_OPERATOR, signer). A zero recovery makes recover revert ECDSAInvalidSignature, so the call reverts. On success, batchMintOrUnlock mints tokens that do not exist or releases escrowed tokens to the caller; batchLockNFT moves the caller's tokens into escrow. The operator role's admin is DEFAULT_ADMIN_ROLE, held by the owner, a Safe 1.4.1 with threshold 2 of 3; it can grant and revoke the operator role, and an operator can renounce its own. initialize grants only the admin and manager roles, and an ownership change moves only those two. The proxy admin 0xdeae...f5fb, usable only by its owner, a plain account, can also replace the code. No account holds the operator role at the block, so the signed paths are dormant until the Safe grants it. At the block the token's supply is zero, the contract holds no ETH and none of its own tokens, and transfers are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator key with code: _verifySignature recovers with ECDSA only and the code holds no ERC-1271 selector.
- Ruled out: the same act by a direct call: an operator can call batchMint or safeMint, but these need the minting flag, which is off at the block, and only mint new tokens; nothing else releases escrowed tokens or records a bridge lock.
- Ruled out: an unused implementation: this address is the initialized proxy, with its own name, owner and admin roles.
- Ruled out: a gas budget fixed in code: recover uses Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: an operator key in use today: from the proxy's deployment at block 23,982,020 to block 23,984,019 it logged no RoleGranted of the operator role and two of DEFAULT_ADMIN_ROLE, to 0x00a5...e722 and the Safe. At blocks 23,984,019 and 26,438,999 alike, 0x00a5...e722 lacks DEFAULT_ADMIN_ROLE, has no code and nonce 6 and owns the proxy admin, no ownership change is pending, and the Safe has nonce 1 and no modules, so neither sent a call in between and no account holds the operator role at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
