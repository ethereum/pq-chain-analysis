---
id: thetrapnft-7febd8cd-rotate-signer-before-migrating
format: 2
title: Whitelist minting stops for users if the minter key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter key moves its account to real code; the admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  name: TheTrapNFT
  code: verified
  code_url: https://etherscan.io/address/0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e#code
  proxy_of: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x085e04cb96102a78928f6623276e1c8a297f39fe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new signer and revoke it from the old one before the minter account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: contracts/TheTrapNFT.sol
  lines:
  - 309
  - 316
  has: return ECDSAUpgradeable.recover(digest, lzdatas.signature);
  says: mint recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: contracts/TheTrapNFT.sol
  lines:
  - 220
  - 225
  has: hasRole(MINTER_ROLE, signer)
  says: mint requires the recovered address to hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 156
  - 160
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields no address is treated as an invalid signature
  for:
  - what
- id: revert-reason
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery makes the call revert
  for:
  - what
- id: minter
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947'
  is: true
  says: the minter role is held at the block by 0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947'
  is: true
  says: the same account holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the minter role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 150
  - 152
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role admin can grant the minter role to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 165
  - 167
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role admin can revoke the minter role from the old account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-enabled
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: whiteListMintEnable()(bool)
  is: true
  says: whitelist minting is enabled at the block
  for:
  - evidence-3
  - what
- id: unpaused
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: public-off
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: publicMintEnable()(bool)
  is: false
  says: public minting is disabled at the block
  for:
  - notes
- id: total-supply
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist at the block
  for:
  - notes
- id: no-1271
  selector: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - notes
- id: impl-slot
  storage: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  says: the EIP-1967 implementation slot holds the TheTrapNFT implementation
  for:
  - notes
- id: proxyadmin
  call: '0x085e04cb96102a78928f6623276e1c8a297f39fe'
  fn: owner()(address)
  is: '0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947'
  says: the EIP-1967 admin (ProxyAdmin) is owned by the same account
  for:
  - notes
- id: signer-code
  code: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: empty
  says: the minter account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: 61
  says: the minter account has sent 61 transactions at the block
  for:
  - notes
- id: minter-zero
  call: '0x7febd8cdfad5e5a13a822313b4aeb654d40580ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address(0) does not hold the minter role at the block
  for:
  - notes
- id: impl-total
  call: '0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation holds no tokens of its own at the block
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
- who: r-7febd8cd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the TheTrapNFT proxy 0x7febd8cdfad5e5a13a822313b4aeb654d40580ef''s mint
    recovers the voucher signer with ECDSA and requires MINTER_ROLE (TheTrapNFT.sol 220-225, 309-316); the minter
    0x42E7…E947 is a live EOA holding MINTER_ROLE and DEFAULT_ADMIN_ROLE (no code, nonce 61) that can grant or revoke
    the role first, and the signed path is active at the block. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the voucher signer with ECDSA and requires MINTER_ROLE (TheTrapNFT.sol:220,309); 0x42E7\u2026 holds that role and DEFAULT_ADMIN_ROLE, whitelist mint on, unpaused."
  claims: "8bf7e6571921326e7914e58ceca7eff42fac05b334cda0e9b6d70d8492d5fb15"
related: []
---

## What happens

Minting a voucher recovers the signer with ECDSA and requires the minter role. If the signer account takes real code, its signatures stop recovering and mint calls using them revert until another key holds the minter role. Whitelist minting is enabled at the block and the contract is not paused.

## Evidence

- The [verified source](https://etherscan.io/address/0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e#code) recovers the voucher signer with ECDSA in `mint` and requires the minter role.
- [Roles](https://etherscan.io/address/0x7febd8cdfad5e5a13a822313b4aeb654d40580ef): 0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947 holds the minter and default admin roles at the block and can grant and revoke them.
- At the block, [whitelist minting is enabled](https://etherscan.io/address/0x7febd8cdfad5e5a13a822313b4aeb654d40580ef) and the contract is not paused.

## Reviewer notes

### Mechanism

At block 26,438,999 the row address 0x7febd8cdfad5e5a13a822313b4aeb654d40580ef is an EIP-1967 proxy whose implementation slot holds 0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e, the verified TheTrapNFT contract. mint (TheTrapNFT.sol lines 214-225) hashes the voucher, calls _verify (lines 309-316), which calls ECDSAUpgradeable.recover(digest, lzdatas.signature), and requires hasRole(MINTER_ROLE, signer). ECDSAUpgradeable.recover treats address(0) from ecrecover as InvalidSignature and reverts "ECDSA: invalid signature" (ECDSAUpgradeable.sol lines 26-27, 156-160); under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a MINTER_ROLE holder whose account takes real code can no longer sign vouchers. The role is stored in AccessControl: grantRole and revokeRole (AccessControlUpgradeable.sol lines 150-152, 165-167) are callable by the role's admin; getRoleAdmin(MINTER_ROLE) is DEFAULT_ADMIN_ROLE, and 0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947 holds DEFAULT_ADMIN_ROLE and MINTER_ROLE at the block. The same account owns the proxy's ProxyAdmin 0x085e04cb96102a78928f6623276e1c8a297f39fe, so it can also upgrade the proxy. Whitelist minting is enabled and the contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation's runtime code contains neither isValidSignature selector and TheTrapNFT.sol has no other recover or signature check; a signer contract answering ERC-1271 does not count here.
- Ruled out: The implementation 0x784f00e6aa9f430e5c48cad5bdd9b248aa8acf2e is not used on its own; its proxy runs it: 0x7febd8cdfad5e5a13a822313b4aeb654d40580ef. This row is the proxy, not the implementation.
- Ruled out: The minter account 0x42E7f0BCA0bF3E0742Bb44949B762B2d8a19E947 has no code at the block and nonce 61, so its ECDSA signatures work today; only once its account takes real code does ecrecover return nothing for it. An EIP-7702 delegation still recovers.
- Ruled out: The role holder can still mint directly through safeMint (onlyRole(MINTER_ROLE)), so only the signed voucher path breaks when its account takes real code.
- Ruled out: Empty recovery cannot pass: ECDSAUpgradeable.recover reverts on address(0) and hasRole(MINTER_ROLE, address(0)) is false.
- Ruled out: State at the block: whitelist minting is enabled, public minting is disabled, and the contract is not paused; totalSupply is 2.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
