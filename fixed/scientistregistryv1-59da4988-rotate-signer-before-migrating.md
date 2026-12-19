---
id: scientistregistryv1-59da4988-rotate-signer-before-migrating
format: 2
title: SynthaxAI registry attestor must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attestor's account takes real code, and the admin can grant the attestor
  role to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59da498837516d59658bc863d74b3f241e1b1833'
  name: ScientistRegistryV1
  project: synthaxai
  code: verified
  code_url: https://etherscan.io/address/0x59da498837516d59658bc863d74b3f241e1b1833#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the attestor role to a new key and revoke the old one before moving the attestor account to real code.
evidence_level: source
checks:
- id: register
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: src/identity/ScientistRegistryV1.sol
  lines:
  - 79
  - 87
  has: ) external whenNotPaused {
  says: register is open while the contract is not paused, before the deadline, once per wallet
  for:
  - what
- id: recover
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: src/identity/ScientistRegistryV1.sol
  line: 100
  has: address signer = ECDSA.recover(digest, signature);
  says: the attestation signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: src/identity/ScientistRegistryV1.sol
  line: 101
  has: if (!hasRole(SafeRoles.ATTESTOR_ROLE, signer)) revert Errors.InvalidAttestor();
  says: registration reverts unless the recovered signer holds ATTESTOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: write
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: src/identity/ScientistRegistryV1.sol
  lines:
  - 103
  - 111
  has: _scientists[msg.sender] = Scientist({
  says: only after the check does register record msg.sender's registration
  for:
  - what
- id: zero-recovery
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: zero-revert
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 91
  - 94
  has: _throwError(error, errorArg);
  says: ECDSA.recover reverts on any reported error, a zero recovery included
  for:
  - what
- id: grant
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant that role to any account
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke that role from any account
  for:
  - action
- id: role-admin
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: ATTESTOR_ROLE's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: dep-admin
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 'true'
  says: the deployer holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
  - whose
- id: dep-attestor
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  - '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 'true'
  says: the deployer holds ATTESTOR_ROLE (keccak256 of ATTESTOR_ROLE)
  for:
  - evidence-2
  - what
  - whose
- id: paused
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: paused()(bool)
  is: 'false'
  says: the registry is not paused
  for:
  - what
- id: dep-code
  code: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: empty
  says: the deployer's account has no code at the block
  for:
  - notes
- id: dep-nonce-before
  nonce: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 73
  at: 26151697
  says: the deployer had sent 73 transactions by block 26,151,697
  for:
  - notes
- id: dep-nonce-at
  nonce: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 74
  at: 26151698
  says: the deployer sent a transaction at block 26,151,698
  for:
  - notes
- id: dep-nonce
  nonce: '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 74
  says: the deployer has sent nothing more by the block
  for:
  - notes
- id: dep-registered
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: isVerified(address)(bool)
  args:
  - '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  is: 'true'
  says: the deployer's wallet is registered and not banned
  for:
  - evidence-2
  - whose
- id: reg-tx
  tx: '0xdf646ab5dfd0d9f8dad837958ea3c6684d25be1cb4d6eafbbe5c0692b48426c2'
  to: '0x59da498837516d59658bc863d74b3f241e1b1833'
  ok: true
  says: the deployer's register call at block 25,030,391 succeeded
  for:
  - evidence-2
- id: reg-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7e234d79fb2c6906c3caf64f667b05847f70f79a0625c1df0edda05d844f4cec000000000000000000000000000000000000000000000000000000000000001b4af1e1b73c07b95bf05c4db9873d2fbcbeea089ee1179005aec3193fe00e0e3e74194735c4a74d87e99482ef9f3c81ea271c31baeffc109bac1b516a4765ef7d'
  is: '0x00000000000000000000000026d7dfb6285f1291405593bac002c4e03dd683b5'
  says: the attestation in that registration recovers to the deployer
  for:
  - notes
- id: reg-digest
  call: '0x59da498837516d59658bc863d74b3f241e1b1833'
  fn: hashAttestation(address,bytes32,bytes32,uint8,uint256)(bytes32)
  args:
  - '0x26d7dfb6285f1291405593bac002c4e03dd683b5'
  - '0x79bebfc5afb9d44d6069bb8164c2226e71725bd86fe0fd1051396a404cd59a3c'
  - '0xbb5db2b1d0ec23e534deb21c2722d06b893cefbf0faa8fca0045770281a1e05a'
  - '0'
  - '1778006795'
  is: '0x7e234d79fb2c6906c3caf64f667b05847f70f79a0625c1df0edda05d844f4cec'
  says: the digest of the deployer's attestation, from that transaction's arguments
  for:
  - notes
- id: team
  source: '0x59da498837516d59658bc863d74b3f241e1b1833'
  file: src/identity/ScientistRegistryV1.sol
  line: 3
  has: https://synthaxai.xyz/
  says: the verified source names SynthaxAI's website
  for:
  - project
- id: consumer
  call: '0x416b124712c214d1c8c1e05ab4aa62b1ff8e670d'
  fn: registry()(address)
  is: '0x59da498837516d59658bc863d74b3f241e1b1833'
  says: the SynthaxAI suite contract 0x416b reads this registry
  for:
  - notes
- id: consumer-token
  call: '0x416b124712c214d1c8c1e05ab4aa62b1ff8e670d'
  fn: token()(address)
  is: '0x6d99676d000e8c9814fd98cf46753844da8588c2'
  says: that contract is wired to the SynthaxAI token
  for:
  - notes
- id: consumer-sel
  selector: '0x416b124712c214d1c8c1e05ab4aa62b1ff8e670d'
  fn: isVerified(address)
  says: its code holds the isVerified selector
  for:
  - notes
- id: copy-a
  code: '0xed5322c9aa843204c8b07322bf2ee1c326cdc3d8'
  is: contract
  bytes: 4903
  says: an earlier copy, 4,903 bytes
  for:
  - notes
- id: copy-b
  code: '0x2d10661f4142e9d648aa39b3a250eec8463531bc'
  is: contract
  bytes: 4903
  says: an earlier copy, 4,903 bytes
  for:
  - notes
- id: copy-c
  code: '0x2b150ee294e8bff39aa686ceb04ffc0b791963d7'
  is: contract
  bytes: 4903
  says: an earlier copy, 4,903 bytes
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
- who: r-59da4988, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SynthaxAI ScientistRegistryV1 0x59da (added in review; the copy in use: 0x416b''s registry()
    names it): register needs an ECDSA attestation from an ATTESTOR_ROLE key, no ERC-1271; only register writes
    scientists (PQ-17, no admin path). Live: not paused; the deployer (no code, recent tx) holds admin, attestor
    and pauser roles and can grant the role to another key. whose = operator. INFORMATIONAL, liveness. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only attestor registration and role rotation; pinned checks establish an unpaused path and live admin/attestor, with no alternate registration path or duplicate."
  claims: "211efc27ffd24798ff61bb7c6bf6f42339be8fe2bb3052e1456fb13a94e9510d"
related: []
---

## What happens

SynthaxAI's open researcher registry admits a wallet only with an attestation signed by a key with the attestor role; the deployer's key holds it. If that account takes real code, its attestations fail until the admin grants the role to another key; an EIP-7702 delegation still works.

## Evidence

- [register](https://etherscan.io/address/0x59da498837516d59658bc863d74b3f241e1b1833#code) recovers the attestation signer with ECDSA and requires the attestor role, with no ERC-1271 path.
- The deployer [registered its own wallet](https://etherscan.io/tx/0xdf646ab5dfd0d9f8dad837958ea3c6684d25be1cb4d6eafbbe5c0692b48426c2) at block 25,030,391 with an attestation signed by its own key.

## Reviewer notes

### Mechanism

register (ScientistRegistryV1 lines 79-114) is guarded by whenNotPaused, a deadline and one registration per wallet. It hashes an EIP-712 attestation bound to msg.sender, recovers the signer with OpenZeppelin ECDSA.recover (line 100) and reverts unless the signer holds ATTESTOR_ROLE (line 101); then it writes the wallet's record (line 104). No other function sets a registration: ban and unban only flip the banned flag, and the admin cannot register a wallet directly. Under EIP-8151 a key whose account has real code recovers nothing; ECDSA.recover reverts with ECDSAInvalidSignature on a zero recovery (ECDSA lines 149-150, 172-173), so attestations by that key fail. ATTESTOR_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin), so grantRole and revokeRole (AccessControl lines 120, 135) let the admin replace the attestor. At block 26,438,999 the contract is not paused and the deployer 0x26d7dfb6285f1291405593bac002c4e03dd683b5, an account without code that last sent a transaction at block 26,151,698, holds DEFAULT_ADMIN_ROLE and ATTESTOR_ROLE. The signature in the deployer's own registration at block 25,030,391 recovers to the deployer. The unverified contract 0x416b124712c214d1c8c1e05ab4aa62b1ff8e670d, wired to the SynthaxAI token, names this address as registry() and its code holds the isVerified selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: register calls only ECDSA.recover and hasRole (lines 100-101).
- Ruled out: the attestor acting directly instead of signing: register binds the attestation to msg.sender, and no role-gated function records a registration, so this is not a signed shortcut.
- Ruled out: registrants whose accounts take real code: register and isVerified read msg.sender and storage only, so a registered wallet with real code stays registered and can still register itself.
- Ruled out: the admin moving to real code: grantRole and revokeRole check msg.sender, so the admin can still replace the attestor after its own account takes real code.
- Ruled out: other copies of this code by the same deployer: 0xed5322c9aa843204c8b07322bf2ee1c326cdc3d8, 0x2d10661f4142e9d648aa39b3a250eec8463531bc and 0x2b150ee294e8bff39aa686ceb04ffc0b791963d7 run the same 4,903 bytes and are rows of their own.
- Ruled out: value: the address holds no ETH or priced tokens at the block (the tool's read); a registry keeps no balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
