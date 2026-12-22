---
id: plasmasale-4d058e28-rotate-signer-before-migrating
format: 2
title: Purchase permits rely on a signer account that has no real code yet
status: candidate
severity: INFORMATIONAL
justification: The permit signer has no code now; the stage reads 3 while the signed path needs Commitment.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  name: PlasmaSale
  code: verified
  code_url: https://etherscan.io/address/0x4d058e2849a7bab450b8eb3c9941064e5abec551#code
  copies: 2
  family: 99e748b1d7873c5171ef2ffa55be7a38
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 102
  has: contract PlasmaSale is AccessControlEnumerable {
  says: the contract is named PlasmaSale
  for:
  - name
- id: validate-fn
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 430
  has: function _validatePurchasePermit(
  says: the purchase permit validation function header
  for:
  - notes
- id: recover
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 446
  has: address recoveredSigner = PurchasePermitWithAllocationLib.recoverSigner(permit, signature);
  says: the signer is recovered from the permit and signature
  for:
  - evidence-1
  - what
- id: role-check
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 447
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered signer must hold the permit-signer role
  for:
  - evidence-1
  - what
- id: role-const
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 112
  has: bytes32 public constant PURCHASE_PERMIT_SIGNER_ROLE = keccak256("PURCHASE_PERMIT_SIGNER_ROLE");
  says: the role id is the hash of its name
  for:
  - what
- id: lib-recover
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: ../../../contracts/src/sales/permits/PermitAllocation.sol
  lines:
  - 45
  - 51
  has: return ECDSA.recover(digest(permit), signature);
  says: the library recovers with ECDSA.recover
  for:
  - notes
- id: commit-fn
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  lines:
  - 394
  - 402
  has: _validatePurchasePermit(purchasePermit, purchasePermitSignature);
  says: the commit helper validates the permit
  for:
  - notes
- id: stage-guard
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 399
  has: ) internal onlyStage(Stage.Commitment) onlyIf(commitmentEnabled) {
  says: the commit helper requires the Commitment stage
  for:
  - evidence-2
  - justification
  - what
- id: stage-mod
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  lines:
  - 878
  - 883
  has: if (stage != want) {
  says: onlyStage reverts unless the stage equals the wanted one
  for:
  - what
- id: stage-enum
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  lines:
  - 173
  - 178
  has: Done
  says: the Stage enum has a Done value, listed fourth
  for:
  - what
- id: stage-read
  call: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  fn: stage()(uint8)
  is: '3'
  says: the stage reads 3
  for:
  - evidence-2
  - justification
  - what
- id: setstage
  source: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  file: src/PlasmaSale.sol
  line: 744
  has: function setStage(Stage stage_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setStage is guarded by the default admin role
  for:
  - what
- id: role-count
  call: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: '1'
  says: the permit-signer role has one member
  for:
  - what
- id: signer-member
  call: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - '0'
  is: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  says: member 0 of the permit-signer role
  for:
  - what
- id: signer-has
  call: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: 'true'
  says: that member holds the role
  for:
  - what
- id: signer-code
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: admin-member
  call: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x4bba0f3f59f42070306904563a9a8d62be374de0'
  says: member 0 of the default admin role
  for:
  - notes
- id: admin-code
  code: '0x4bba0f3f59f42070306904563a9a8d62be374de0'
  is: contract
  says: the admin role member is an account with contract code
  for:
  - notes
- id: no-1271
  bytecode: '0x4d058e2849a7bab450b8eb3c9941064e5abec551'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e bytes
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
- who: r-0x4d058e28, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The permit signer has no code now; the stage reads 3 while the signed path
    needs Commitment. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a check: recovery and role check at lines 446-447, role count 1 and member read with no code and nonce 0, stage 3 = Done (enum), onlyStage(Commitment) on the one helper all three commit entries call, setStage admin-guarded; the admin holder's path is a stated open question."
  claims: "11cfff2ff847e55455c76236f90f0f4db471db3de1a72f917de4ecfd435b8e42"
related: []
---

## What happens

A purchase needs a permit whose recovered signer holds the permit-signer role. The role's one member read has no code and has sent no transaction. The stage reads 3, Done; the signed path needs Commitment, and setStage is guarded by the admin role.

## Evidence

- [Line 447](https://etherscan.io/address/0x4d058e2849a7bab450b8eb3c9941064e5abec551#code) requires the recovered signer to hold the permit-signer role.
- [The stage](https://etherscan.io/address/0x4d058e2849a7bab450b8eb3c9941064e5abec551#readContract) reads 3, while the signed path requires Commitment.

## Reviewer notes

### Mechanism

validate-fn checks the permit's signer is recovered by the library (lib-recover, recover) and then hasRole (role-check). commit-fn runs it under the stage guard (stage-guard, stage-mod). setstage is guarded by the admin role; admin-member and admin-code read that holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271: the runtime code has no 1626ba7e bytes (no-1271); lib-recover shows ECDSA.recover in the library.

### Questions

- The admin role member read is an account with contract code (admin-code); how it reaches setStage is not read here.
- The permit's expiry and entity fields come from the caller's permit and are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
