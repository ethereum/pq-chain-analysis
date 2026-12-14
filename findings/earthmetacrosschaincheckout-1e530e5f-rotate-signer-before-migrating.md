---
id: earthmetacrosschaincheckout-1e530e5f-rotate-signer-before-migrating
format: 2
title: Earthmeta checkout merchants must rotate their keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a merchant takes real code; the vouchers it signs then revert here until the role moves
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  name: EarthmetaCrossChainCheckout
  project: earthmeta
  label: 'deployed by Earthmeta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x1e530e5fd5c2419f2059151303cb0bc01841cf9d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Grant the merchant role to a fresh key and revoke the old one before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  lines:
  - 456
  - 459
  has: (address signer, , ) = ECDSA.tryRecover(IPrimarySaleViews(PS).saleVoucherHash(v), merchantSig); if (signer
    == address(0) || !IPrimarySaleViews(PS).hasRole(Roles.MERCHANT_ROLE, signer)) { revert BadMerchantSig(signer);
    }
  says: the voucher's signature is recovered with ECDSA and must hold the sale contract's merchant role, else the
    buy reverts
  for:
  - evidence-1
  - justification
  - what
- id: oz-ecrecover
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: a recovery that yields no address becomes address(0), which the voucher check refuses
  for:
  - what
- id: role-id
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/lib/Roles.sol
  line: 39
  has: bytes32 internal constant MERCHANT_ROLE = keccak256("EM_MERCHANT");
  says: the role the checkout asks about is the sale contract's merchant role
  for:
  - evidence-1
  - what
- id: role-comment
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/lib/Roles.sol
  line: 38
  has: May sign primary-sale mint vouchers (operational key, not an owner).
  says: the merchant role is an operational signing key, not an owner
  for:
  - action
- id: role-live
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x30e6fc300d0102d23ab89c0a2ed9eaf7d57da9d8519827239fcb86dd76b8484b'
  - '0x97967a35d2a9737f1ad128e7d5cdc2b864e22cae'
  is: true
  says: a merchant key holds the role at the block, so the voucher path is live
  for:
  - evidence-2
  - justification
  - what
- id: merchant-code
  code: '0x97967a35d2a9737f1ad128e7d5cdc2b864e22cae'
  is: empty
  says: that merchant key's account holds no code at the block, so it can still sign
  for:
  - evidence-2
  - what
- id: stopped
  call: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: stopped()(bool)
  is: false
  says: the checkout is not stopped at the block
  for:
  - what
- id: ps-paused
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: paused()(bool)
  is: false
  says: the sale contract is not paused at the block
  for:
  - what
- id: ps
  call: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: PS()(address)
  is: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  says: the checkout asks the merchant role of the sale contract at 0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0
  for:
  - evidence-2
- id: voucher-hash
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: saleVoucherHash((address,uint8,uint256,uint256,string,uint256,uint256,address,uint8,address,bytes32,address,bytes32,uint256,uint256))(bytes32)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - ''
    - 0
    - 0
    - '0x0000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - 0
  is: '0x59ec06d85d8617d90e50f9fe5a93fb5a91c66d51417df44ad5bf6ad5ed8fc9fd'
  says: the sale contract's saleVoucherHash answers at the block, so the checkout's hash step is live
  for:
  - notes
- id: role-admin
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x30e6fc300d0102d23ab89c0a2ed9eaf7d57da9d8519827239fcb86dd76b8484b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the merchant role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
- id: admin-live
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3f0447a6d6691c6f1cface729befd2827c5819d7'
  is: true
  says: an account holds DEFAULT_ADMIN_ROLE at the block, so the merchant key can be replaced
  for:
  - action
  - evidence-3
- id: admin-code
  code: '0x3f0447a6d6691c6f1cface729befd2827c5819d7'
  is: empty
  says: the admin account holds no code, so it can send the grant
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x3f0447a6d6691c6f1cface729befd2827c5819d7'
  min: 1
  says: the admin account has sent transactions, so it is a live account
  for:
  - evidence-3
- id: rotate
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: access/AccessControlUpgradeable.sol
  lines:
  - 141
  - 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole adds a key to the merchant set
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: access/AccessControlUpgradeable.sol
  lines:
  - 156
  - 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole removes a key from the merchant set
  for:
  - action
  - evidence-3
- id: erc1271-absent
  selector: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the checkout has no final ERC-1271 entry point, so a contract merchant cannot answer for its key
  for:
  - notes
- id: erc1271-legacy-absent
  selector: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: author
  source: '0x1e530e5fd5c2419f2059151303cb0bc01841cf9d'
  file: project/contracts/payments/EarthmetaCrossChainCheckout.sol
  line: 36
  has: '@author EarthMeta 2026.'
  says: the verified source names EarthMeta as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e530e5f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The EarthMeta checkout''s merchant-voucher leg (buyPrimaryFor) recovers the merchant''s ECDSA signature
    and requires the stored MERCHANT_ROLE on PrimarySale; grantRole from the live admin can put the role on a fresh
    key, and revokeRole exists. INFORMATIONAL, PQ-17: nothing fails unless a merchant''s account takes real code,
    and the role can be moved first. The maker-signed listing leg already has its own confirmed card and is not
    folded in; the same merchant key is carded at PrimarySale and this checkout''s own pre-check is named in the
    notes. The study''s replay is not cited because its only recovery is the listing''s maker. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPrimaryFor recovers the voucher's signature with ECDSA and reverts unless the signer holds the sale contract's merchant role; the role is held by a codeless account, and grantRole and revokeRole from the live admin move it. PQ-17 and INFORMATIONAL fit. The maker-signed listing leg has its own card and is not folded in."
  claims: "4560024fe7d9bb640c7d6c1d8df21f33b20cfe8308c435889789398a2aa665e9"
related: []
---

## What happens

This checkout buys a primary-sale asset on a voucher signed by a holder of the sale contract's merchant role, recovered with ECDSA. A merchant key whose account takes real code stops recovering, so its vouchers revert here. A merchant key holds the role and the checkout is not stopped.

## Evidence

- [buyPrimaryFor](https://etherscan.io/address/0x1e530e5fd5c2419f2059151303cb0bc01841cf9d#code) recovers the voucher's signature with ECDSA and reverts unless the signer holds the sale contract's merchant role.
- [The sale contract](https://etherscan.io/address/0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0#readContract) answers that a merchant key holds the role at block 26,438,999, and that key's account holds no code.
- [grantRole and revokeRole](https://repo.sourcify.dev/contracts/full_match/1/0x0b7a1408fceb951b8e4e5b427c8367f7376204ba) move the role, and an account still holds the role's admin, so the merchant key can be replaced.

## Reviewer notes

### Mechanism

buyPrimaryFor (EarthmetaCrossChainCheckout.sol 327-345) runs _checkPrimary (439-460) before any value moves. It recovers merchantSig over PS.saleVoucherHash(v) with ECDSA.tryRecover (456); it reverts BadMerchantSig unless the recovered address is non-zero and PS.hasRole(Roles.MERCHANT_ROLE, signer) (457-459). MERCHANT_ROLE is keccak256("EM_MERCHANT"), an operational key, not an owner (Roles.sol 38-39). ECDSA.tryRecover turns an empty precompile answer into address(0) (ECDSA.sol 190-193), so a merchant account with real code recovers to nothing and its vouchers revert at 457. The set is AccessControl storage on PrimarySale: grantRole (AccessControlUpgradeable 141-143) and revokeRole (156-158) are gated on getRoleAdmin(MERCHANT_ROLE) = DEFAULT_ADMIN_ROLE, held by 0x3f0447a6d6691c6f1cface729befd2827c5819d7 (nonce 659). Live at block 26,438,999: stopped() false, PrimarySale paused() false, merchant 0x97967a35d2a9737f1ad128e7d5cdc2b864e22cae holds the role and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the merchant: _checkPrimary reads only tryRecover and hasRole (456-459), and both ERC-1271 selectors are absent from the code (erc1271-absent, erc1271-legacy-absent).
- Ruled out: a closed or dormant path: stopped() is false, PrimarySale is not paused, a merchant key holds the role, and that key's account has no code (stopped, ps-paused, role-live, merchant-code, voucher-hash).
- Ruled out: a key nobody can replace: the role's admin is DEFAULT_ADMIN_ROLE, held by a live account (role-admin, admin-live, admin-code, admin-nonce); grantRole and revokeRole change the set (rotate, revoke).
- Ruled out: a signature another party holds and acts on: the voucher is checked in the call that uses it, and a refusal reverts the whole call, which the source says falls back to Relay's origin refund (73-78); nothing is decided later on chain.
- Ruled out: the same signature re-checked in PrimarySale.settle, which has its own card (primarysale-3aa07cd5-rotate-signer-before-migrating); this card is the checkout's own pre-check, which reverts first.
- Ruled out: the listing leg: buyListedFor (358-396) compares the recovery with order.maker from calldata, a party's own signature; it has its own card (earthmetacrosschaincheckout-1e530e5f-entry-by-own-signature-only).
- Ruled out: the study's replay of the one real transaction: its only recovery is the listing's maker in buyListedFor, so it says nothing about the merchant path; not cited.
- Ruled out: a fixed gas amount for the recovery: the checkout hands the sale call all it has left but a 200,000 reserve (498-503), so no constant sits below the new price.
- Ruled out: an EIP-7702 delegation still recovers, so only real code at the merchant's account breaks its signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
