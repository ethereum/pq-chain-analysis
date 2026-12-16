---
id: rbac-3abc57fc-signed-shortcut-lost
format: 2
title: Supervisors lose signed role grants once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a supervisor with real code still grants roles by direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  name: RBAC
  code: verified
  code_url: https://etherscan.io/address/0x3abc57fc335ac519a5250c48cd7139485a928a96#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant roles with grantRoles instead of signed claims once a supervisor's account takes real code.
evidence_level: source
checks:
- id: claim
  source: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  file: contracts/RBAC.sol
  lines:
  - 30
  - 44
  has: function claimRoles(GrantingRoleMessage memory message, bytes calldata signature) external {
  says: claimRoles lets the message's target claim the roles it names, after _processMessage checks the signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  file: contracts/RBAC.sol
  line: 84
  has: require(hasRole(SUPERVISOR_ROLE, ECDSA.recover(hash, signature)), "Not allowed");
  says: the signature is recovered with ECDSA and the signer must hold the supervisor role
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  file: contracts/RBAC.sol
  lines:
  - 51
  - 53
  has: function grantRoles(bytes32[] memory roles, address account) external onlyRole(SUPERVISOR_ROLE) {
  says: a supervisor grants roles by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyrole
  source: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  file: contracts/Roles.sol
  line: 34
  has: bool isAllowed = rbac.hasRole(role, msg.sender);
  says: onlyRole checks the caller's role, not a signature, so an account with real code can call it
  for:
  - action
  - evidence-2
  - justification
- id: sup-eoa
  call: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x060c8eced3c6b422fe5573c862b67b9f6e25a3fc7d9543b14f7aee77b138e70d'
  - '0x9d311917dbc38d667a28780263c5c8649575f1e3'
  is: true
  says: the account 0x9d31... holds the supervisor role at the block
  for:
  - what
- id: sup-eoa-code
  code: '0x9d311917dbc38d667a28780263c5c8649575f1e3'
  is: empty
  says: that supervisor has no code at the block, so its signatures count today
  for:
  - what
- id: factory-sup
  call: '0x3abc57fc335ac519a5250c48cd7139485a928a96'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x060c8eced3c6b422fe5573c862b67b9f6e25a3fc7d9543b14f7aee77b138e70d'
  - '0x64d409594a282cedfa277ee3305869eef54b8309'
  is: true
  says: the sale factory contract 0x64d4... holds the supervisor role
  for:
  - notes
- id: factory-sale
  bytecode: '0x64d409594a282cedfa277ee3305869eef54b8309'
  has: 53616c6520697320616c72656164792063726561746564
  says: the factory's code holds the revert text 'Sale is already created'
  for:
  - what
- id: factory-hasrole
  bytecode: '0x64d409594a282cedfa277ee3305869eef54b8309'
  has: 7f91d14854
  says: the factory's code calls hasRole(bytes32,address)
  for:
  - what
- id: factory
  storage: '0x64d409594a282cedfa277ee3305869eef54b8309'
  slot: '0x0'
  is: '0x0000000000000000000000003abc57fc335ac519a5250c48cd7139485a928a96'
  says: the sale factory stores this contract as the role registry it checks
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
- who: r-3abc57fc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RBAC, used alone: claimRoles accepts a supervisor''s ECDSA signature (no ERC-1271 path) to grant
    roles, which any supervisor can also do by direct call (grantRoles, same _grantRoles). Moved from rotate-signer
    to signed-shortcut-lost (PQ-19, INFORMATIONAL, re-rated from LOW). Four supervisors (two keys without code,
    two contracts that already call grantRole directly). The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: claimRoles recovers a supervisor by ECDSA; grantRoles does the same grant by direct call. PQ-19 INFORMATIONAL liveness fits."
  claims: "929203f8396857792a8b60fa07fbcd4a5c3a7db02d6d8058f0534c7c32620383"
related: []
---

## What happens

This contract keeps the roles a sale factory checks. An account claims roles with a message a supervisor signed with ECDSA, or a supervisor grants them directly. A supervisor whose account takes real code stops counting as a signer; direct grants and EIP-7702 delegations still work.

## Evidence

- [claimRoles](https://etherscan.io/address/0x3abc57fc335ac519a5250c48cd7139485a928a96#code) accepts a message only if ECDSA recovers an account with the supervisor role.
- [grantRoles](https://etherscan.io/address/0x3abc57fc335ac519a5250c48cd7139485a928a96#code) lets a supervisor grant the same roles by a direct call, with no signature.

## Reviewer notes

### Mechanism

claimRoles (RBAC.sol lines 30-44) requires msg.sender to be the message's target, builds an EIP-712 hash of target, roles and salt, and calls _processMessage (lines 82-86), which requires that ECDSA.recover(hash, signature) holds SUPERVISOR_ROLE and marks the hash used, then grants the roles. The recovered address is compared with the stored role map, which supervisors change with grantRole, grantRoles and revokeRole (lines 46-58), each gated by onlyRole, which asks this contract's hasRole for msg.sender (Roles.sol line 34, rbac set to address(this) in the constructor). Under EIP-8151 a supervisor whose account has real code recovers nothing, so its signed messages fail; it can still call grantRoles itself. At the block the EOA 0x9d311917dbc38d667a28780263c5c8649575f1e3 (no code) and the sale factory contract 0x64d409594a282cedfa277ee3305869eef54b8309 hold SUPERVISOR_ROLE; the factory stores this address in slot 0 and calls its hasRole and grantRole. Nothing pauses claimRoles, so the signed path is live while a supervisor key without real code exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a supervisor with code: _processMessage uses ECDSA.recover only (line 84); the source has no isValidSignature.
- Ruled out: a proxy or copies: the address is not a proxy and review/data/runs.tsv.gz lists no proxies, delegates or copies running this code.
- Ruled out: a rated signature-rechecked finding: an investor holding an unredeemed signed grant loses nothing a supervisor cannot give back by grantRoles, and supervisors can revoke any granted role (lines 55-58).
- Ruled out: a failure with nobody migrating: claimRoles forwards all gas to the recovery through OpenZeppelin ECDSA; no fixed gas amount.
- Ruled out: the factory supervisor 0x64d4... is a contract and cannot sign; it grants roles by direct call, which the change does not affect.
- Ruled out: the full list of supervisors: only the RoleGranted logs of the first 2,000 blocks after deployment (block 20,847,662) were read; other supervisors may exist, which does not change the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
