---
id: fungibledea-2dcb0de3-rotate-signer-before-migrating
format: 2
title: Signed mints of this token stop if its minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter moves its account to real code; the admin can grant the minter role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  name: FungibleDEA
  code: verified
  code_url: https://etherscan.io/address/0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091#code
  proxy_of: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  copies: 8
  family: 5d88e0cbc2f914430594c212b0ae0d3b
  upgradeable: 'yes'
  admin: '0x83378eb64704e73a2e32152041c1b5717b1971bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before moving a minter's account to real code.
evidence_level: source
checks:
- id: mws
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: src/FungibleDEA.sol
  line: 118
  has: signer = _processRequest(_req, _signature);
  says: mintWithSignature verifies the signed request before minting
  for:
  - evidence-1
  - what
- id: proc
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC20Upgradeable.sol
  line: 46
  has: require(success, "Invalid request");
  says: the request is refused unless verify succeeds
  for:
  - evidence-1
  - what
- id: rec
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC20Upgradeable.sol
  line: 59
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the signer is recovered from the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recover calls the ecrecover builtin
  for:
  - what
- id: auth
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: node_modules/@thirdweb-dev/contracts/extension/SignatureMintERC20Upgradeable.sol
  line: 35
  has: success = !minted[_req.uid] && _isAuthorizedSigner(signer);
  says: the recovered signer must be authorized
  for:
  - evidence-1
  - justification
  - what
- id: minterrole
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: src/FungibleDEA.sol
  line: 187
  has: return hasRole(MINTER_ROLE, _signer);
  says: an authorized signer is a holder of MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: src/Permissions.sol
  lines:
  - 115
  - 121
  has: _setupRole(role, account);
  says: grantRole gives a role to an account
  for:
  - action
  - evidence-2
  - justification
- id: grantcheck
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: src/Permissions.sol
  line: 116
  has: _checkRole(_permissionsStorage()._getRoleAdmin[role], _msgSender());
  says: grantRole requires the caller to hold the role's admin role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xfdf30249fc29edf7cc93b14ebc18acfeb79d4091'
  file: src/Permissions.sol
  lines:
  - 131
  - 134
  has: _revokeRole(role, account);
  says: revokeRole, called by the role's admin, removes a role
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of MINTER_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  fn: owner()(address)
  is: '0x83378eb64704e73a2e32152041c1b5717b1971bd'
  says: owner() returns 0x83378eb64704e73a2e32152041c1b5717b1971bd
  for:
  - what
- id: admin-owner
  call: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x83378eb64704e73a2e32152041c1b5717b1971bd'
  is: 'true'
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-owner
  call: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x83378eb64704e73a2e32152041c1b5717b1971bd'
  is: 'true'
  says: the owner holds MINTER_ROLE
  for:
  - action
  - what
- id: supply
  call: '0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply() returns 0
  for:
  - what
- id: ownercode
  code: '0x83378eb64704e73a2e32152041c1b5717b1971bd'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x83378eb64704e73a2e32152041c1b5717b1971bd'
  is: 259
  says: the owner account has sent 259 transactions
  for:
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
- who: r-2dcb0de3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: FungibleDEA signed mint accepts only a minter-role signer; admin can
    grantRole/revokeRole to rotate. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b81059d187cea9c579246da094277bbe5b4d472ac501706fa2c2822ae334a814"
related: []
---

## What happens

This token mints to a buyer when a holder of the minter role signs the mint request with ECDSA. A minter whose account takes real code no longer signs; an EIP-7702 delegation keeps working. Its token supply is zero. Its owner, an account with no real code, holds the minter and admin roles.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9#code) recovers the request's signer and requires it to hold the minter role.
- [grantRole and revokeRole](https://etherscan.io/address/0x2dcb0de322e466be7cfa99c1bbc77a9505d6b9b9#code) let the role's admin replace a minter.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy to FungibleDEA. mintWithSignature (FungibleDEA.sol 106-133, nonReentrant) requires quantity > 0 and within maxSupply, then _processRequest (SignatureMintERC20Upgradeable.sol 42-55) calls verify, which recovers the EIP-712 signer with OpenZeppelin ECDSA (line 59; ecrecover builtin at ECDSAUpgradeable.sol 139) and requires the uid unused and _isAuthorizedSigner, which is hasRole(MINTER_ROLE, signer) (FungibleDEA.sol 184-188). It then checks the validity window, a non-zero recipient, collects the price and mints. At the block maxSupply is the uint256 maximum and totalSupply is 0, so no supply guard blocks a mint. The admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0); grantRole and revokeRole (Permissions.sol 115-134) require the caller to hold the role's admin role. The owner 0x83378eb64704e73a2e32152041c1b5717b1971bd holds DEFAULT_ADMIN_ROLE and MINTER_ROLE; it is an account with no code and nonce 259. A minter can also mint directly with mintTo (ERC20BaseUpgradeable.sol 65-74, _canMint = MINTER_ROLE), which needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for minters with code: verify uses only ECDSA recover (SignatureMintERC20Upgradeable.sol 59), with no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a path closed for good: the owner key is a live account (nonce 259) that holds the minter role, and the supply cap is not reached.
- Ruled out: other holders of the minter role: roles are not enumerable without logs; the card names only the owner, read with hasRole.
- Ruled out: the token's own permit (ERC20Permit) is a separate signed shortcut and is not part of this card.
- Ruled out: unused implementation: this address is the initialized proxy (owner and name set), not the bare implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
