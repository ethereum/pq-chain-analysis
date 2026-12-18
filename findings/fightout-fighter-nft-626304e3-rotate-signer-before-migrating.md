---
id: fightout-fighter-nft-626304e3-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code; a role grant or a beacon upgrade can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  name: Fightout_Fighter_NFT
  code: verified
  code_url: https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code
  proxy_of: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer key moves its account to code.
evidence_level: source
checks:
- id: gate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: a claim reverts unless its signature verifies
  for:
  - evidence-1
  - what
- id: sender
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 396
  has: if (from != msg.sender) revert InvalidUser();
  says: the claimer must send the claim itself
  for:
  - what
- id: role
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered signer must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can revoke it from the old key
  for:
  - action
  - evidence-2
- id: batch
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 564
  - 571
  has: _grantRole(_roles[i], _addresses[i]);
  says: the default admin can also grant roles in batch
  for:
  - evidence-2
- id: roleadmin
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: paused
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: counter
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: tokenIdCounter()(uint256)
  is: 2
  says: one token id has been issued
  for:
  - notes
- id: owner1
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa4ab8b8b53d2bbc32a8344e9097d303bee64df20'
  says: token 1 belongs to 0xa4ab8b8b
  for:
  - notes
- id: minter
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x68c4ff5b48418011db2466bae7238d86483be1fb'
  is: true
  says: the purchase contract holds MINTER_ROLE
  for:
  - notes
- id: beacon-impl
  call: '0xfc71ada98afda0f95682b8b328ec688c8fed90f5'
  fn: implementation()(address)
  is: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  says: the beacon points at Fightout_Fighter_NFT
  for:
  - notes
- id: beacon-owner
  call: '0xfc71ada98afda0f95682b8b328ec688c8fed90f5'
  fn: owner()(address)
  is: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
  says: the beacon owner can upgrade the code
  for:
  - justification
- id: other-signer
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x93f7feed90176499a916835a81d558b060de859e'
  is: false
  says: the purchase store's signer does not hold SIGNER_ROLE here
  for:
  - notes
- id: other-admin
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x34f18b5e2b726e8c9473594cfe74ee7a5ba7508f'
  is: false
  says: the purchase store's admin does not hold DEFAULT_ADMIN_ROLE here
  for:
  - notes
- id: granted-log
  logs: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809204
  to: 19809204
  count: 5
  says: five roles were granted at setup, SIGNER_ROLE to 0x42a362ff and DEFAULT_ADMIN_ROLE to 0xe9fe8f50 among them
  for:
  - notes
- id: signer-holds
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer key has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: admin-holds
  call: '0x626304e31e126337bdff3ecbb66fd03ea32be0ae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE, the admin of SIGNER_ROLE, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: empty
  says: the default admin has no code at the block
  for:
  - action
- id: admin-nonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the default admin has sent two transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-626304e3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: SIGNER_ROLE holder signs claims with ECDSA; the default admin can rotate it
    first. Refuter agrees after the action was filled.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer (line 400) needs an ECDSA-recovered SIGNER_ROLE holder (lines 616, 651); not paused, 0x42a362ff holds the role and DEFAULT_ADMIN 0xe9fe8f50 can regrant it"
  claims: "42162ad29e46b8d546b38a25ce04ef23ea4a25753ece96a8c7127871cb0e8b5c"
related: []
---

## What happens

This fighter NFT lets a user claim a new token only with a claim signed by a key holding the signer role, recovered with ECDSA. It is not paused. If that key's account takes real code, claims fail until a new key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) reverts unless the ECDSA signer of the claim holds SIGNER_ROLE.
- The [verified source](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) lets the role admin grant and revoke roles, so the signer key can be replaced.

## Reviewer notes

### Mechanism

The address is a beacon proxy; beacon 0xfc71ada9 returns implementation 0x9e17cc70 (Fightout_Fighter_NFT) and is owned by 0x7ccf47509cdb15fa2290528ec71128b18b0e8792 (no code, 36 transactions sent), which can point the beacon at new code. claimAndTransfer requires from == msg.sender, increments the caller's nonce, then _verifySignature: an EIP-712 digest of ClaimDetails(from,to,userNonce,nftDbId) over this proxy's domain, ECDSAUpgradeable.recover (no ERC-1271 branch) and hasRole(SIGNER_ROLE, signer). On success it mints the next token id to `to` and calls the purchase contract's fighterNFTClaim. Under EIP-8151 a SIGNER_ROLE holder whose account has real code recovers nothing, so claims revert with InvalidSignature. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE (getRoleAdmin), which can grantRole/revokeRole or grantRolesInBatch/revokeRolesInBatch. At the block the contract is not paused, tokenIdCounter is 2 and token 1 belongs to 0xa4ab8b8b, whose claim nonce is 0. The setup transaction (block 19,809,204) granted SIGNER_ROLE to 0x42a362ff522225a173e2c9a82c390a76cb0d60dd and DEFAULT_ADMIN_ROLE to 0xe9fe8f50b348a630fc4bfdcc72c8cec412635960; both still hold them at the block. Neither has code; the signer has sent no transaction, so it is presumed live, and the admin has sent two.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (lines 610-617) and _getSigner (line 651) use ECDSA recover only.
- Ruled out: a claimer with real code: the claimer is checked as msg.sender (line 396), not by a signature.
- Ruled out: a signature checked again later: each claim is used at once with a per-user nonce (line 397).
- Ruled out: a direct path for the same act: mint and batchMint need MINTER_ROLE, held by the purchase contract 0x68c4ff5b, not by users; a user's claim has no other path.
- Ruled out: the Fightout purchase store card (0x104a2940) and the implementation row 0x9e17cc70 (removed): this card covers this proxy and its own roles; the signer and admin of that store (0x93f7feed, 0x34f18b5e), the deployer 0x84cae16d and the beacon owner hold neither SIGNER_ROLE nor DEFAULT_ADMIN_ROLE here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
