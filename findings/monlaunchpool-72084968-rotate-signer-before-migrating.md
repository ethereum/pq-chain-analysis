---
id: monlaunchpool-72084968-rotate-signer-before-migrating
format: 2
title: Launchpool claims stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the team's Safe can grant the role that replaces
  the signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  name: MonLaunchpool
  code: verified
  code_url: https://etherscan.io/address/0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7#code
  proxy_of: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6c1efb47c26481ec3564e55268b1e418dc968765'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeDefaultSigner or changeLaunchpoolSigner before the signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 194
  has: if (getLaunchpoolSigner(_pool.id) != ECDSA.recover(_hashTypedData(_pool, _totalClaimAmount), _signature))
    {
  says: withdrawClaim reverts unless the recovered address equals the pool's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 262
  has: if (getLaunchpoolSigner(pool.id) != ECDSA.recover(_hashTypedData(pool, _totalClaimAmount), _signatures[index]))
    {
  says: withdrawClaims checks each pool's signature the same way
  for:
  - what
- id: recover3
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 354
  has: if (getLaunchpoolSigner(pool.id) != ECDSA.recover(_hashTypedData(pool, _totalClaimAmount), _signatures[index]))
    {
  says: withdrawClaimsAndLock checks each pool's signature the same way
  for:
  - what
- id: ecdsa
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly, with all gas
  for:
  - evidence-1
  - what
- id: zero
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a zero recovered address is an error, not a match
  for:
  - justification
  - what
- id: revert
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: the ECDSA library reverts when recovery returns no address
  for:
  - justification
  - what
- id: signer
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  lines:
  - 178
  - 183
  has: function getLaunchpoolSigner(uint256 _poolId) public view returns (address _signer) { _signer = launchpoolSigner[_poolId];
    if (_signer == address(0)) { _signer = defaultSigner; } }
  says: the signer checked is the pool's stored signer, or defaultSigner when unset
  for:
  - evidence-1
  - what
- id: payout
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 231
  has: IERC20(_pool.token).safeTransferFrom(_pool.treasury, msg.sender, releasableAmount);
  says: the claim pays the caller tokens from the pool's treasury
  for:
  - what
- id: vesting
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  lines:
  - 451
  - 453
  has: else if (currentTime >= _pool.start + _pool.duration) { return _totalClaimAmount - _amountReleased; }
  says: the claim releases the vested part of the pool's schedule
  for:
  - what
- id: hash
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  lines:
  - 412
  - 430
  has: msg.sender
  says: the signed claim hash includes the caller as the user
  for:
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouches in that transaction;
    a delegation still recovers
  for:
  - justification
  - what
- id: defaultsigner
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: defaultSigner()(address)
  is: '0xD72B10F5ea60Ded1b0ead84310684B3cc46eEbA4'
  says: the default signer at the block is 0xD72B10F5…EbA4
  for:
  - evidence-3
- id: signercode
  code: '0xd72b10f5ea60ded1b0ead84310684b3cc46eeba4'
  is: empty
  says: the default signer has no code at the block
  for:
  - evidence-3
- id: signernonce
  nonce: '0xd72b10f5ea60ded1b0ead84310684b3cc46eeba4'
  is: 0
  says: the default signer has never sent a transaction
  for:
  - evidence-3
- id: paused
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: setter
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 473
  has: function changeDefaultSigner(address _signer) external onlyRole(DEVELOPER_ROLE) {
  says: a developer-role holder can replace the default signer
  for:
  - action
  - evidence-2
  - what
- id: setter2
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: src/MonLaunchpool.sol
  line: 489
  has: function changeLaunchpoolSigner(uint256 _poolId, address _signer) external onlyRole(DEVELOPER_ROLE) {
  says: a developer-role holder can replace a pool's signer
  for:
  - action
  - evidence-2
  - what
- id: roleadmin
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2714cbbaddbb71bcae9366d8bf7770636ec7ae63227b573986d2f54fffacb39d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the developer role
  for:
  - action
  - evidence-2
- id: adminrole
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xC8Cbf6DA545bF01A7E35f0FA5506983493229a15'
  is: true
  says: the default admin holds the default admin role at the block
  for:
  - action
  - evidence-2
- id: admin
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: defaultAdmin()(address)
  is: '0xC8Cbf6DA545bF01A7E35f0FA5506983493229a15'
  says: the default admin at the block is 0xC8Cbf6DA…9a15
  for:
  - action
  - evidence-2
- id: grant
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole is open to the role's admin role
  for:
  - action
  - evidence-2
- id: grant2
  source: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  file: '@openzeppelin/contracts-upgradeable/access/extensions/AccessControlDefaultAdminRulesUpgradeable.sol'
  lines:
  - 102
  - 107
  has: function grantRole(bytes32 role, address account) public virtual override(AccessControlUpgradeable, IAccessControl)
    { if (role == DEFAULT_ADMIN_ROLE) { revert AccessControlEnforcedDefaultAdminRules(); } super.grantRole(role,
    account); }
  says: grantRole rejects only the default admin role itself, not the developer role
  for:
  - action
  - evidence-2
- id: grantcall
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: grantRole(bytes32,address)()
  args:
  - '0x2714cbbaddbb71bcae9366d8bf7770636ec7ae63227b573986d2f54fffacb39d'
  - '0x1111111111111111111111111111111111111111'
  from: '0xC8Cbf6DA545bF01A7E35f0FA5506983493229a15'
  is: 0x
  says: the default admin Safe can grant the developer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grantdenied
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: grantRole(bytes32,address)()
  args:
  - '0x2714cbbaddbb71bcae9366d8bf7770636ec7ae63227b573986d2f54fffacb39d'
  - '0x1111111111111111111111111111111111111111'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xe2517d3f'
  says: a caller without the admin role cannot grant the developer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: implslot
  storage: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  says: the proxy's implementation slot holds 0xee2ee9be…d3e7
  for:
  - evidence-1
- id: adminslot
  storage: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x6c1efb47c26481ec3564e55268b1e418dc968765'
  says: the proxy's admin slot holds 0x6c1efb47…8765
  for:
  - evidence-2
- id: implcode
  code: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  is: contract
  bytes: 14120
  says: the implementation has 14,120 bytes of code
  for:
  - evidence-1
- id: proxycode
  code: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  is: contract
  bytes: 1159
  says: the address has 1,159 bytes of proxy code
  for:
  - evidence-1
- id: erc1271
  bytecode: '0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: proxyadmin
  call: '0x6c1efb47c26481ec3564e55268b1e418dc968765'
  fn: owner()(address)
  is: '0xC8Cbf6DA545bF01A7E35f0FA5506983493229a15'
  says: the proxy admin's owner is the default admin
  for:
  - evidence-2
- id: upgrade
  selector: '0x6c1efb47c26481ec3564e55268b1e418dc968765'
  fn: upgradeAndCall(address,address,bytes)
  says: the proxy admin has upgradeAndCall
  for:
  - evidence-2
- id: pool0
  call: '0x7208496805fbc7b3179ed633db7eb8d237438dd6'
  fn: getLaunchpoolSigner(uint256)(address)
  args:
  - 0
  is: '0xD72B10F5ea60Ded1b0ead84310684B3cc46eEbA4'
  says: pool 0 has no specific signer and falls back to the default signer
  for:
  - notes
- id: safeversion
  call: '0xc8cbf6da545bf01a7e35f0fa5506983493229a15'
  fn: VERSION()(string)
  is: 1.3.0
  says: the default admin is a Safe 1.3.0
  for:
  - notes
- id: safethreshold
  call: '0xc8cbf6da545bf01a7e35f0fa5506983493229a15'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - notes
- id: safeowners
  call: '0xc8cbf6da545bf01a7e35f0fa5506983493229a15'
  fn: getOwners()(address[])
  is:
  - '0x5e2F1d8935bfF0Ed5782149B421313a22268Cf70'
  - '0xf2d87d8562F6B5866E863ed8e55b9244C2cD7347'
  - '0x9516E20E2B985A98FA5219B37614e8d09C1e9D8b'
  - '0x1500375f5f08878fae7B45A2e7F375Bea70E6155'
  - '0x0870abb81e820E683Ba486C19D1034bd94Bf91dD'
  says: the Safe has 5 owners
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72084968, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MonLaunchpool EIP-1967 proxy (implementation 0xee2ee9be verified, upgradeable, admin ProxyAdmin
    0x6c1efb47 owned by Safe 0xC8Cb...9a15 3/5): withdrawClaim, withdrawClaims and withdrawClaimsAndLock require
    ECDSA.recover of the typed-data hash (which includes msg.sender) to equal getLaunchpoolSigner(poolId), the stored
    launchpoolSigner or defaultSigner. defaultSigner 0xD72B...EbA4 has no code and nonce 0; the contract is not
    paused. If the signer takes real code, ECDSA.recover reverts and users'' claims fail; users send the claim and
    cannot make the signer vouch (unfixed: third-party). changeDefaultSigner and changeLaunchpoolSigner are onlyRole(DEVELOPER_ROLE),
    whose admin DEFAULT_ADMIN_ROLE is held by the Safe, and the Safe owns the ProxyAdmin that can upgrade. Moved
    from signer-upgrade-only to rotate-signer-before-migrating, PQ-17 INFORMATIONAL, impact liveness, confirmed
    (source). Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawClaim(s) require ECDSA.recover equal to getLaunchpoolSigner(poolId) or defaultSigner; if that signer has real code, users' claims revert; users send and cannot make the signer vouch; developer role or admin Safe can replace it (third-party)."
  claims: "20f6fb85b5f76ca1307364a138495db5e3063a4655bf8754ee2f9ac91321066a"
- who: "reader-179, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: claim signatures recover to the pool's signer, and the default admin Safe can grant the developer role that replaces it."
  claims: "11ae323df90bf27e0fa0f181f0392033223fd1b9b17d2748bd0a9d62a8a81767"
related: []
---

## What happens

A vested claim is paid when the signer stored for its pool, or the default signer, signs it with ECDSA. If that signer's account takes real code, users' claims revert until the signer is replaced; the team's Safe can grant the developer role that replaces it. An EIP-7702 delegation still works.

## Evidence

- The [verified implementation](https://etherscan.io/address/0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7#code) recovers each claim signature with ECDSA and requires it to equal the signer stored for the pool, or the default signer.
- [changeDefaultSigner](https://etherscan.io/address/0xee2ee9be5c797434b2cb47ea0f8a7529f347d3e7#code) and changeLaunchpoolSigner let a developer replace the signer; the [default admin](https://etherscan.io/address/0xc8cbf6da545bf01a7e35f0fa5506983493229a15), a 3-of-5 Safe, can grant that role and owns the proxy admin.
- The default signer [0xD72B…EbA4](https://etherscan.io/address/0xd72b10f5ea60ded1b0ead84310684b3cc46eeba4) has no code at the block, and the contract is not paused.

## Reviewer notes

### Mechanism

withdrawClaim (MonLaunchpool.sol 189-234), withdrawClaims (238-319) and withdrawClaimsAndLock (326-406) each require getLaunchpoolSigner(pool.id) == ECDSA.recover(_hashTypedData(pool, totalClaimAmount), signature); _hashTypedData (412-430) puts msg.sender in the signed struct as the user. getLaunchpoolSigner (178-183) returns launchpoolSigner[poolId], or defaultSigner when that is zero. ECDSA.recover (ECDSA.sol 89-169) calls ecrecover at line 142 and treats address(0) as InvalidSignature (line 143), reverting ECDSAInvalidSignature (line 167). Under EIP-8151 ecrecover returns empty for an account with real code unless its own code vouched in the same transaction, so such a signer makes every claim revert until replaced by the team's Safe. defaultSigner is 0xD72B10F5…EbA4 (no code, nonce 0); getLaunchpoolSigner(0) returns it. defaultSigner is written in initialize (153) and by changeDefaultSigner (473-479); launchpoolSigner by changeLaunchpoolSigner (489-492); both onlyRole(DEVELOPER_ROLE). DEVELOPER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by defaultAdmin 0xC8Cbf6DA…9a15 (Safe, 3/5), which can grant it (AccessControlUpgradeable 143; AccessControlDefaultAdminRulesUpgradeable 102-107). The EIP-1967 admin 0x6c1efb…8765 is a ProxyAdmin owned by the same Safe, with upgradeAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no 1626ba7e selector in the implementation and the source calls only ECDSA.recover.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 142); warming does not change the code check.
- Ruled out: a signature another party holds and relies on (PQ-15): the claim is submitted in the same call that checks it.
- Ruled out: a direct payout without the signature: the only token transfers are the safeTransferFrom calls in the three claim functions, behind the signer check (lines 194, 262, 354).
- Ruled out: an unset or dead signer: defaultSigner is 0xD72B…EbA4, nonzero, with no code and nonce 0 at the block; getLaunchpoolSigner(0) returns it.
- Ruled out: a paused or closed path: paused() is false at the block; pause is onlyRole(DEVELOPER_ROLE).
- Ruled out: a key lost for good: the setters are onlyRole(DEVELOPER_ROLE); its admin DEFAULT_ADMIN_ROLE is the Safe 0xC8Cbf6DA…9a15 (3/5), which can grant it (grantcall) and owns the ProxyAdmin.
- Ruled out: this address being an unused implementation: it is the proxy holding the state (defaultSigner, defaultAdmin, unpaused), running 0xee2ee9be…d3e7.
- Ruled out: the row's old note: it described mint() in ERC721V1.sol; the code the proxy runs is MonLaunchpool (0xee2ee9be…), with claim functions and setters.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed removed; the team's Safe can grant the developer role.
