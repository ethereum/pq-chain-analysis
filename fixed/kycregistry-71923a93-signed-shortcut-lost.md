---
id: kycregistry-71923a93-signed-shortcut-lost
format: 2
title: Ondo KYC signed approvals are dormant and stop for signers with real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a role holder moves to real code, and it can still add users by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  name: KYCRegistry
  project: ondo-finance
  code: verified
  code_url: https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code
  copies: 3
  family: 003e6b3cbe244cde4181ff6f8ebfeab4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If the Safe grants a group role to an ECDSA key, rotate it or use addKYCAddresses before that key's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  file: contracts/kyc/KYCRegistry.sol
  line: 100
  has: address signer = ECDSA.recover(expectedMessage, v, r, s);
  says: the signed path recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  file: contracts/kyc/KYCRegistry.sol
  line: 101
  has: _checkRole(kycGroupRoles[kycRequirementGroup], signer);
  says: the recovered signer must hold the group's role
  for:
  - evidence-1
  - what
- id: direct
  source: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  file: contracts/kyc/KYCRegistry.sol
  lines:
  - 158
  - 165
  has: external onlyRole(kycGroupRoles[kycRequirementGroup])
  says: a holder of the group's role adds users by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  file: contracts/external/openzeppelin/contracts/access/AccessControl.sol
  lines:
  - 150
  - 154
  has: onlyRole(getRoleAdmin(role))
  says: the role's admin grants a role to a new key
  for:
  - action
- id: g0
  call: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  fn: kycGroupRoles(uint256)(bytes32)
  args:
  - '0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: group 0 is gated by the admin role
  for:
  - evidence-3
- id: g1
  call: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  fn: kycGroupRoles(uint256)(bytes32)
  args:
  - '1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: group 1 is gated by the admin role
  for:
  - evidence-3
- id: admincount
  call: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one member
  for:
  - evidence-3
  - what
- id: admin0
  call: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x7EBa8a9cAcb4bFbf7e1258b402A8e7aA004ED9FD'
  says: the admin role's member is the Safe 0x7eba8a9c
  for:
  - action
  - evidence-3
  - what
- id: safecode
  code: '0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd'
  is: contract
  says: the admin is a contract (a Safe proxy)
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271oz
  bytecode: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - what
- id: team
  source: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  file: contracts/kyc/KYCRegistry.sol
  line: 26
  has: '@author Ondo Finance'
  says: the verified source names Ondo Finance as its author
  for:
  - project
- id: regadmin
  call: '0x71923a93a1f4837e931d888c90a10de4e3678336'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xbece676c514da111c8b3698f9a0424811c5c874fd0667943c7e3c04054274a3e'
  - '0'
  is: '0x7EBa8a9cAcb4bFbf7e1258b402A8e7aA004ED9FD'
  says: REGISTRY_ADMIN is held by the Safe
  for:
  - notes
- id: safethreshold
  call: '0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe is live with threshold 3
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-71923a93, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: the only holder of the role that gates every group read (0x00) is a Safe contract,
    so the signed path is dormant today; no ECDSA signer exists to lose it; action: should tell the Safe to rotate
    or use addKYCAddresses if it ever gives a group role to an ECDSA key for signing; the card must state the dormancy
    (the card was edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ondo KYCRegistry (verified): adds a user to a group on an ECDSA signature from the group''s role
    holder (lines 100-101), or by the holder''s direct addKYCAddresses (158-165); no ERC-1271 selector in either
    form. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL (from the study''s LOW under rotate-signer). The refuter
    objected that every group read (0-20, 50, 100, 1000) is gated by role 0x00, held only by a Safe (threshold 3),
    so the signed path is dormant; I rewrote the title, what-2 and the action to say so and narrowed the question
    to groups not read. Stays a candidate for that question. project ondo-finance from the verified @author line.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addKYCAddressViaSignature recovers via ECDSA and checks the group role (KYCRegistry.sol:100-101); addKYCAddresses does the same act directly (158-165); no 1271 selector either form"
  claims: "067328a4bb18e9a0da799b7098389b2419d078b97b1a8e6427e322a4c6ff1e3d"
related: []
---

## What happens

Ondo's KYC registry adds a user to a group on an ECDSA signature from that group's role holder, or by the holder's direct call. Every group read is gated by the admin role, held only by a Safe, so no key signs today; a key granted later loses only the signed path on real code.

## Evidence

- [addKYCAddressViaSignature](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code) recovers the signer with ECDSA and requires the group's role.
- [addKYCAddresses](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code) lets a holder of the same role add users directly, with no signature.
- Groups 0 and 1 are gated by the [admin role](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#readContract), held only by a Safe multisig contract.

## Reviewer notes

### Mechanism

addKYCAddressViaSignature (KYCRegistry.sol lines 79-112) hashes an EIP-712 KYCApproval, recovers the signer with ECDSA.recover (line 100) and calls _checkRole(kycGroupRoles[group], signer) (line 101), then sets kycState. There is no ERC-1271 branch. addKYCAddresses (lines 158-167) sets the same state for msg.sender holding kycGroupRoles[group], so a role holder with real code still acts directly. assignRoletoKYCGroup (REGISTRY_ADMIN) sets the role of a group; grantRole/revokeRole need the role's admin, DEFAULT_ADMIN_ROLE (getRoleAdmin reads 0x00). At the block DEFAULT_ADMIN_ROLE and REGISTRY_ADMIN each have one member, the Safe 0x7eba8a9c... (Safe 1.2.0 proxy). kycGroupRoles for groups 0-20 and 100 read 0x00, the admin role, whose only member is a contract that cannot produce an ECDSA signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor the shifted 0b135d3f is in the runtime code.
- Ruled out: PQ-17 (the row's old root issue): the same act stays open by a direct call from the role holder (addKYCAddresses), so the signed path is a shortcut.
- Ruled out: a proxy or upgrade: the tool reads no proxy slots and no DELEGATECALL; nothing to replace.
- Ruled out: a closed path: the admin Safe can assign a role to a group and grant it to an ECDSA key, so the signed path can be (re)opened.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas; no fixed gas amount.

### Questions

- Groups other than 0-20, 50, 100 and 1000 were not read (a mapping cannot be listed and the node limits logs to 2,000 blocks): whether any of them is gated by a role an ECDSA key holds is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
