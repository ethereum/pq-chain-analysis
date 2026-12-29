---
id: nayms-39e2f550-rotate-signer-before-migrating
format: 2
title: Nayms approvers and policy signers must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Approvals and policy signatures stop counting once a signer's account takes real code; managers can
  assign another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'
  name: Nayms
  code: verified
  code_url: https://etherscan.io/address/0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5#code
  copies: 1
  admin: '0xd5c10a9a09b072506c7f062e4f313af29add9904'
value:
  usd: 7
  basis: held
activity: {}
impact: liveness
action: Assign a new onboarding approver or entity signer key before an existing one moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x389c7a9d8deb7e5516487e9237f6ec4db6d7c838'
  file: src/libs/LibAdmin.sol
  line: 325
  has: ECDSA.tryRecover(MessageHashUtils.toEthSignedMessageHash(signingHash), v, r, s)
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: onboard
  source: '0x389c7a9d8deb7e5516487e9237f6ec4db6d7c838'
  file: src/libs/LibAdmin.sol
  lines:
  - 261
  - 263
  has: GROUP_ONBOARDING_APPROVERS
  says: the recovered signer must be in the Onboarding Approvers group
  for:
  - evidence-1
  - justification
  - what
- id: policy
  source: '0x787ec175614500fdecf5d22178abccafe0355e4d'
  file: src/libs/LibSimplePolicy.sol
  lines:
  - 69
  - 71
  has: LibObject._getParentFromAddress(signer) != _stakeholders.entityIds[i]
  says: each stakeholder signer must belong to its entity
  for:
  - evidence-2
  - justification
  - what
- id: onboardsel
  call: '0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xa6bde90e'
  is: '0x389C7A9d8DEB7E5516487e9237F6eC4db6D7C838'
  says: the diamond runs onboardViaSignature on the admin facet
  for:
  - what
- id: policysel
  call: '0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x04e2e500'
  is: '0x787Ec175614500fDeCf5D22178aBccaFE0355e4D'
  says: the diamond runs createSimplePolicy on the policy facet
  for:
  - what
- id: assign
  source: '0x3568712e440955485b737e3d5b79c5c93ce3ffd6'
  file: src/facets/ACLFacet.sol
  lines:
  - 25
  - 27
  has: function assignRole(bytes32 _objectId, bytes32 _contextId, string memory _role) external
  says: a role's assigner group can assign it to another key
  for:
  - action
- id: assignmgr
  call: '0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'
  fn: canGroupAssignRole(string,string)(bool)
  args:
  - Onboarding Approver
  - System Managers
  is: 'true'
  says: System Managers can assign the Onboarding Approver role
  for:
  - action
  - justification
- id: setentity
  source: '0xef03f8ecae6ddb5d63e6dd4354ea2ce5cc3c4c5f'
  file: src/facets/UserFacet.sol
  line: 45
  has: function setEntity(bytes32 _userId, bytes32 _entityId) external assertPrivilege(LibAdmin._getSystemId(),
    LC.GROUP_SYSTEM_MANAGERS)
  says: System Managers can put another user under an entity
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-39e2f550, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Nayms diamond (EIP-2535): two installed facets recover ECDSA signatures with all gas and no ERC-1271
    path: onboardViaSignature (facet 0x389c7a9d) needs a signer in the Onboarding Approvers group, createSimplePolicy
    (facet 0x787ec175) a signer belonging to the stakeholder entity. System Managers can reassign those roles and
    entities (assignRole, setEntity), so the keys can be rotated. Moved from wallets-fixed-signers to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17. The retired facets 0xa7874c75 and 0xc3f59206 are not installed at the block. Stays a candidate:
    who holds the System Manager and Onboarding Approver roles needs logs. Holds about $7. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LibAdmin.sol:261-263 and LibSimplePolicy.sol:69-71 recover ECDSA signers with no ERC-1271; canGroupAssignRole and setEntity let managers assign a new key"
  claims: "6a8a2fc4ee0fb416ecb0ae36c085c2eecc6e74696f381971f97567df07f73305"
related: []
---

## What happens

Nayms onboards users with an ECDSA approval from an onboarding approver, and creates policies with ECDSA signatures of each stakeholder entity's users. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_onboardUserViaSignature](https://etherscan.io/address/0x389c7a9d8deb7e5516487e9237f6ec4db6d7c838#code) recovers the approval's signer and requires it in the Onboarding Approvers group.
- [_createSimplePolicy](https://etherscan.io/address/0x787ec175614500fdecf5d22178abccafe0355e4d#code) recovers each stakeholder signature and requires the signer's parent to be that stakeholder entity.

## Reviewer notes

### Mechanism

The diamond routes onboardViaSignature (0xa6bde90e) to the admin facet 0x389c7a9d and createSimplePolicy (0x04e2e500) to the policy facet 0x787ec175. Both call LibAdmin._getSigner, which recovers with OpenZeppelin ECDSA.tryRecover over an eth-signed hash. Onboarding requires the recovered id in the system Onboarding Approvers group; policy creation (System Underwriters only) requires each recovered signer's parent object to be the named stakeholder entity. System Managers can assign the Onboarding Approver role (ACL assignRole, canGroupAssignRole true) and set a user's entity (UserFacet.setEntity), so another key can take a migrating signer's place. Neither function is locked at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: _getSigner only recovers (LibAdmin lines 297-330).
- Ruled out: no constant gas: tryRecover forwards all gas to the precompile.
- Ruled out: the diamond owner 0xd5c10a9a is not in System Admins at the block; who holds System Managers needs logs.
- Ruled out: the retired facets 0xa7874c75 and 0xc3f59206 are not among facetAddresses at the block.

### Questions

- Which accounts hold the System Managers and Onboarding Approver roles at the block (RoleUpdated logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132: checked for a role-enumeration getter on ACLFacet (none; only
  single-address queries), so the role-holder question still needs a wide log scan. Holds.
