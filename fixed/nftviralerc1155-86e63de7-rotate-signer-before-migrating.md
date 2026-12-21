---
id: nftviralerc1155-86e63de7-rotate-signer-before-migrating
format: 2
title: 'NFTViralERC1155: vouchers stop redeeming if the minter takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Works until the minter's account takes real code; the admin can replace the minter key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  name: NFTViralERC1155
  code: verified
  code_url: https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to a new key and revoke the old minter key before that account takes real code.
evidence_level: source
checks:
- id: redeem-recover
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: srcsol/NFTViralERC1155.sol
  line: 88
  has: address signer = ECDSA.recover(_hashVoucher(v), sig);
  says: redeem recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: redeem-role
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: srcsol/NFTViralERC1155.sol
  line: 88
  has: require(hasRole(MINTER_ROLE, signer), "invalid voucher signature");
  says: the recovered address must hold the stored minter role
  for:
  - evidence-1
  - justification
  - what
- id: redeem-payee
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: srcsol/NFTViralERC1155.sol
  line: 88
  has: 'payable(v.payee).call{value: totalPrice}("");'
  says: redeem pays the voucher's price to its payee
  for:
  - what
- id: role-storage
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 76
  - 78
  has: return _roles[role].hasRole[account];
  says: hasRole reads the role membership from storage
  for:
  - evidence-1
  - what
- id: grant-role
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 120
  - 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _grantRole(role,
    account); }
  says: grantRole lets the role's admin give the minter role to an account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-role
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 135
  - 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _revokeRole(role,
    account); }
  says: revokeRole lets the role's admin take the minter role from an account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-role-admin
  call: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployer-minter
  call: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x332d95451626910bac3d21a1df84fa6e0e5d06ac'
  is: true
  says: the deployer account holds the minter role at the block
  for:
  - evidence-3
- id: deployer-admin
  call: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x332d95451626910bac3d21a1df84fa6e0e5d06ac'
  is: true
  says: the deployer account holds the default admin role at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: deployer-code
  code: '0x332d95451626910bac3d21a1df84fa6e0e5d06ac'
  is: empty
  says: the minter and admin account has no code at the block
  for:
  - evidence-3
- id: deployer-nonce
  nonce: '0x332d95451626910bac3d21a1df84fa6e0e5d06ac'
  is: 11
  says: the minter and admin account has nonce 11, so it is a live key
  for:
  - notes
- id: no-1271
  bytecode: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
  says: the invalid signature error reverts the call
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty for a recovered account with real code, except an EIP-7702 delegation
  for:
  - what
- id: mint-direct
  source: '0x86e63de7695d28c57dd52a832cd1fa7206ff1033'
  file: srcsol/NFTViralERC1155.sol
  line: 68
  has: function mint(address to, uint256 id, uint256 amount, bytes memory data) external onlyRole(MINTER_ROLE)
  says: mint is a direct call available only to the minter role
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
- who: r-86e63de7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTViralERC1155 0x86e63de7: redeem (NFTViralERC1155.sol line 88) recovers the voucher signer with
    ECDSA.recover and requires hasRole(MINTER_ROLE, signer); MINTER_ROLE is a stored AccessControl role whose admin
    is DEFAULT_ADMIN_ROLE, so grantRole/revokeRole can replace the key; the deployer 0x332d9545 holds MINTER_ROLE
    and DEFAULT_ADMIN_ROLE and has no code (nonce 11). PQ-17 INFORMATIONAL migration notice (candidate, source):
    the signature is checked in the same redeem call, no ERC-1271 path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: redeem recovers the voucher signer with ECDSA and requires MINTER_ROLE; AccessControl grantRole/revokeRole let the role admin replace the minter; the deployer holds MINTER_ROLE and DEFAULT_ADMIN_ROLE with no code; no ERC-1271 selectors; checks all re-ran green at block 26,438,999."
  claims: "c84bdd80aa4732fa0e10acc9075d06001e9272f99c0fb67d92aba46a2e9149cd"
related: []
---

## What happens

A buyer redeems a mint voucher whose ECDSA-recovered signer must hold the minter role, paying the price to its payee. If the minter's account takes real code, vouchers stop redeeming; the admin can replace the key first. An EIP-7702 delegation keeps working.

## Evidence

- [Verified source](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) recovers the voucher signer with ECDSA and requires the address to hold the stored minter role; no ERC-1271 check is present.
- [AccessControl](https://etherscan.io/address/0x86e63de7695d28c57dd52a832cd1fa7206ff1033#code) lets the minter role's admin grant and revoke the role, so the key can be replaced.
- [0x332d95451626910bac3d21a1df84fa6e0e5d06ac](https://etherscan.io/address/0x332d95451626910bac3d21a1df84fa6e0e5d06ac#code) holds the minter and admin roles at the block and has no code.

## Reviewer notes

### Mechanism

redeem (srcsol/NFTViralERC1155.sol, line 88) builds the EIP-712 MintVoucher digest, recovers the signer with ECDSA.recover and requires hasRole(MINTER_ROLE, signer). MINTER_ROLE is a stored AccessControl role (AccessControl.sol lines 76-78); the constructor grants MINTER_ROLE and DEFAULT_ADMIN_ROLE to msg.sender (lines 62-63). getRoleAdmin(MINTER_ROLE) is DEFAULT_ADMIN_ROLE, and grantRole/revokeRole (lines 120-122, 135-137) let that admin give the role to a new key and revoke the old one. At block 26,438,999 the deployer 0x332d95451626910bac3d21a1df84fa6e0e5d06ac (creation transaction 0x964015d0a4da08a0ec20b7083dc72235c6cc24fd6cef5e15e76e3854bba1576a, block 25,819,730) holds both roles; it has no code and nonce 11. Under EIP-8151, ecrecover returns empty output for a recovered account whose raw code is neither empty nor an EIP-7702 delegation; ECDSA.tryRecover turns the zero address into InvalidSignature (ECDSA.sol lines 190-193) and recover reverts (lines 126, 276-277), so vouchers signed by a minter whose account takes real code revert until the role is moved to another key. Neither ERC-1271 selector is in the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another path for a signer with real code: neither isValidSignature selector is in the bytecode, and redeem only calls ECDSA.recover and hasRole (line 88).
- Ruled out: A direct call for the same act: mint and mintBatch (lines 68-79) are MINTER_ROLE-only calls that take no payment and do not redeem a buyer's voucher; redeem is the only function that checks a voucher signature.
- Ruled out: A voucher another party relied on before redemption: redeem checks the signature in the same call that takes the buyer's payment and mints the tokens (line 88), so no prior on-chain step depends on it.
- Ruled out: The key unset or dead: at the block an account with no code (the deployer, nonce 11) holds MINTER_ROLE and DEFAULT_ADMIN_ROLE; getRoleAdmin(MINTER_ROLE) is DEFAULT_ADMIN_ROLE, so the key can be rotated.
- Ruled out: A fixed gas amount on the way to ecrecover: redeem calls ECDSA.recover directly (line 88); no low-level call with a constant gas appears in the source, and the dossier has no replay or gas finding.
- Ruled out: Other copies or a proxy: the dossier lists no other copy of this code and the tool reads no proxy at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
