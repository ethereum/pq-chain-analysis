---
id: cyanprivatesales-6e2f875f-rotate-signer-before-migrating
format: 2
title: 'Dormant Cyan private sales: rotate the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed path not active at the block; initialize sets an admin who can replace a signer before real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  name: CyanPrivateSales
  project: cyan
  code: verified
  code_url: https://etherscan.io/address/0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Initialize the contract with a signer the team controls, then replace it with updateCyanSigner before its
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 292
  has: if (collectionSignedHash.recover(item.collectionSignature) != cyanSigner) {
  says: the collection signature is recovered with ECDSA and must equal the stored cyanSigner
  for:
  - evidence-1
  - what
- id: buy-gate
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 122
  has: verifySellerSignature(item, signature);
  says: buy checks the signatures before moving the item
  for:
  - evidence-1
  - what
- id: cancel-gate
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 190
  has: verifySellerSignature(item, signature);
  says: cancelSignature also calls the same signature check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  lines:
  - 216
  - 220
  has: function updateCyanSigner(address signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: updateCyanSigner is restricted to the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-writes
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 218
  has: cyanSigner = signer;
  says: updateCyanSigner writes the new signer into storage
  for:
  - action
  - justification
  - what
- id: init-signer
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 76
  has: cyanSigner = _cyanSigner;
  says: initialize stores the signer it is given
  for:
  - action
  - evidence-3
  - what
- id: init-admin
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 78
  has: _setupRole(DEFAULT_ADMIN_ROLE, msg.sender);
  says: initialize gives the caller the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-mod
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 71
  has: ) external initializer {
  says: guarded by the initializer modifier
  for:
  - evidence-3
- id: setter-reverts
  call: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  fn: updateCyanSigner(address)()
  args:
  - '0x000000000000000000000000000000000000cafe'
  from: '0x0000000000000000000000000000000000001111'
  reverts_with: missing role
  says: updateCyanSigner reverts for a caller without the admin role
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover precompile call
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 153
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: recover-throws
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 90
  has: _throwError(error);
  says: recover reverts when the recovery returns an error
  for:
  - what
- id: no-1271
  selector: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: eip-7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 still returns an address for an EIP-7702 delegation indicator
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  is: 0
  says: the address holds no ETH at the block
  for:
  - evidence-3
- id: team
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 27
  has: /// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>
  says: the author line names the Cyan team's own domain, usecyan.com
  for:
  - project
- id: not-proxy
  storage: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: code
  code: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  is: contract
  bytes: 10297
  says: the address holds the 10,297-byte verified CyanPrivateSales code
  for:
  - notes
- id: seller-signature
  source: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  file: contracts/main/CyanPrivateSales.sol
  line: 284
  has: if (signedHash.recover(signature) != item.sellerAddress) {
  says: the seller's own signature is also recovered and compared with the seller named in the sale
  for:
  - notes
- id: path-inactive
  call: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  data: '0x82f5af9f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000022000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041299b2e1819be9311221612b3f242b9dc80837833e9c4905d268cee7fc0ac1d781773ce9e23cff0c65f0ef4eb80b868fdbb06d831d5445260db578ca8c28c03ca1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aea0ea9b5c74f1dd475cda8ead58317bf835ca79ad51bc5ec895edbf00af66072e50cff5deb6c1af727a979d8cb2cb9f8a73a86f3b8276d5fc2b7afdfd3973941c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0x8baa579f'
  says: cancelSignature reverts InvalidSignature at the block after the seller signature passes
  for:
  - evidence-2
  - justification
  - what
- id: init-call
  call: '0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a'
  data: '0xc0c53b8b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000cafe'
  from: '0x0000000000000000000000000000000000001111'
  is: 0x
  says: initialize succeeds when called at the block
  for:
  - action
  - justification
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
- who: r-6e2f875f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, evidence-3, action and justification: the contract was never initialized at block 26,438,999
    (Initializable word at slot 0 is zero; initialize succeeds from any caller), so no account holds DEFAULT_ADMIN_ROLE
    and cyanSigner is unset; ''the admin can set a signer with updateCyanSigner'' is false.; action: there is no
    admin to have; the card should say to initialize the contract with a signer the team controls first (anyone
    can initialize it), then replace that signer with updateCyanSigner b (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: CyanPrivateSales checks an ECDSA collection signature against cyanSigner
    in buy (line 122) and cancelSignature (line 190) through verifySellerSignature (292); updateCyanSigner is onlyRole(DEFAULT_ADMIN_ROLE)
    (216). The signed path is not active at the block and initialize still runs at the block: initialize sets the
    signer and grants the caller DEFAULT_ADMIN_ROLE (67-85, 76, 78). Resolved the refuter''s objection: what-2,
    evidence-3, justification and action now say initialize sets an admin who can replace the signer with updateCyanSigner,
    and a new init-call check backs that initialize succeeds at the block; the claim that an admin exists at the
    block was removed. Refuter objected that no admin exists and the card claimed one; corrected as above.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifySellerSignature (CyanPrivateSales.sol:292) recovers the collection signature against stored cyanSigner, updateCyanSigner (:216) is admin-only, initialize (:71) sets it."
  claims: "a40e87dee81b5c90b095db746418275b0029c60c97d87d092dea19398ef5e3e2"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifySellerSignature (CyanPrivateSales.sol:292) recovers the collection signature against stored cyanSigner, updateCyanSigner (:216) is admin-only, initialize (:71) sets it."
  claims: "a40e87dee81b5c90b095db746418275b0029c60c97d87d092dea19398ef5e3e2"
related: []
---

## What happens

buy and cancelSignature need an ECDSA collection signature matching the stored signer; only an admin can replace it. The signed path is not active at the block; initialize can still run and sets an admin who can call updateCyanSigner. A signer with real code is refused; an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a#code) recovers the collection signature with ECDSA against the stored signer; no ERC-1271 check.
- [The contract](https://etherscan.io/address/0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a#readContract) reverts in its signed entry points at the block; updateCyanSigner is admin-only.
- [The contract](https://etherscan.io/address/0x6e2f875f2a7c2d386317e7fc1af289ea70ac530a#readContract) holds no ETH at the block; initialize sets the signer and gives the caller the default admin role.

## Reviewer notes

### Mechanism

CyanPrivateSales runs directly (no proxy; EIP-1967 slot empty, no DELEGATECALL). buy (line 122) and cancelSignature (line 190) call verifySellerSignature (266-295): it hashes the collection address and collectionVersion, recovers item.collectionSignature with ECDSAUpgradeable (line 292) and reverts unless the result equals cyanSigner. updateCyanSigner (216-220, onlyRole(DEFAULT_ADMIN_ROLE)) writes cyanSigner (line 218); from 0x…1111 it reverts 'missing role'. initialize (CyanPrivateSales.sol 67-85) requires three nonzero addresses, sets walletFactory and cyanSigner (lines 75-76), and grants DEFAULT_ADMIN_ROLE to _cyanSuperAdmin and msg.sender (lines 77-78). At the block the signed path is not active: cancelSignature with a valid seller signature reverts InvalidSignature at the collection signer check (eth_call), updateCyanSigner reverts for a caller without the admin role, and initialize succeeds when called at the block. Once initialized, the caller holds DEFAULT_ADMIN_ROLE and can set the signer with updateCyanSigner. ECDSAUpgradeable.recover calls ecrecover (ECDSAUpgradeable.sol line 152), treats address(0) as InvalidSignature (lines 153-154) and reverts. Under EIP-8151 ecrecover returns no address for an account with real code, so the collection signature stops recovering once the signer's account takes real code; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Closed for good: no; initialize (lines 67-85) sets the signer and grants DEFAULT_ADMIN_ROLE, and that admin can set a signer with updateCyanSigner.
- Ruled out: A live signer today: cancelSignature reverts InvalidSignature at the collection signer check, updateCyanSigner from an arbitrary caller reverts with missing role, and initialize still runs at the block.
- Ruled out: An ERC-1271 path for a signer with real code: both isValidSignature selectors are absent from the runtime code and verifySellerSignature compares the ECDSA result only.
- Ruled out: A fixed gas amount: ECDSAUpgradeable calls ecrecover with the gas left (line 152), so nothing breaks with nobody migrating.
- Ruled out: The seller's own signature on each sale (line 284, compared with item.sellerAddress) is a separate signed-order notice, not this collection-signer card.
- Ruled out: An implementation behind a proxy: the EIP-1967 implementation slot is empty, the runtime code has no DELEGATECALL, and the dossier lists no copies or dependents.
- Ruled out: ETH held: Multicall3 reports 0 at the block.
- Ruled out: An EIP-7702 delegation: it still recovers under EIP-8151; an account with real code stops recovering.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
