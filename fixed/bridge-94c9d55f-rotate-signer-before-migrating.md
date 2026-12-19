---
id: bridge-94c9d55f-rotate-signer-before-migrating
format: 2
title: Whitechain bridge relayer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits stop if the relayer key moves to real code; the admin, a 2-of-4 Safe, can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41#code
  proxy_of: '0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41'
  copies: 6
  family: 6fb6da97e90112380370e0f619f23191
  upgradeable: 'yes'
value:
  usd: 70051
  basis: held
activity:
  txs_90d: 71
impact: liveness
action: Grant RELAYER_ROLE to a new key and revoke the old one before the relayer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41'
  file: contracts/main/libraries/ECDSAChecks.sol
  line: 42
  has: signer = _messageHash.recover
  says: the deposit signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41'
  file: contracts/main/modules/bridge/Bridge.sol
  line: 656
  has: require(hasRole(RELAYER_ROLE, signer)
  says: the recovered address must hold the relayer role
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 151
  - 168
  has: function revokeRole(bytes32 role, address account)
  says: the role's admin can grant and revoke the relayer role
  for:
  - action
  - justification
- id: roleadmin
  call: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: RELAYER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
- id: relayer
  call: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0x01831f1fc1f797dd40c4f22cbc08ee62ba8fee55'
  is: 'true'
  says: the key seen signing deposits holds the relayer role at the block
  for:
  - what
- id: admin-safe
  call: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22a11ff4a596ef7d1dcef58f4b065b773b76ae64'
  is: 'true'
  says: the Safe 0x22a11ff4 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-granted
  logs: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000022a11ff4a596ef7d1dcef58f4b065b773b76ae64'
  from: 24269024
  to: 24269024
  count: 1
  says: DEFAULT_ADMIN_ROLE was granted to that Safe at block 24,269,024
  for:
  - notes
- id: deployer-out
  call: '0x94c9d55f064980ed1faf0abb42f3548700619039'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8415112841313287b3377bbb934b9fa401083fba'
  is: 'false'
  says: the deployer no longer holds the admin role
  for:
  - notes
- id: safe-threshold
  call: '0x22a11ff4a596ef7d1dcef58f4b065b773b76ae64'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe acts on two signatures
  for:
  - justification
- id: safe-owners
  call: '0x22a11ff4a596ef7d1dcef58f4b065b773b76ae64'
  fn: getOwners()(address[])
  is:
  - '0x5ed2c10b30c2f93f5b69c8ec2082805c50b8c651'
  - '0x8a3357094cde190ad9065f238d7c9c3d414fbab7'
  - '0xbcdd5a74d479cde3b07a34ff6d8c1b9b60cd772c'
  - '0xb599e173eacb7c7013b54b86b58358527fefa936'
  says: the admin Safe has four owners
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94c9d55f-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Whitechain''s bridge (proxy to 0xd09d5dec): bridgeTokens (deposits) runs only on a signature
    recovered with OpenZeppelin ECDSA to an address holding RELAYER_ROLE (the key 0x01831f1f, no code). RELAYER_ROLE''s
    admin is DEFAULT_ADMIN_ROLE. A relayer that moves to real code stops deposits: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. The author left open who holds the admin role; the reader answered it from
    the role logs and corrected the card: a 2-of-4 Safe (0x22a11ff4) was granted DEFAULT_ADMIN_ROLE at block 24,269,024
    and holds it at the block, the deployer''s was revoked; checks added, question removed, card confirmed. A second
    refuter read the corrected card and agreed (the first agreed before the edit; its answer was lost when the draft
    was resubmitted). A replay failing on its sender''s gas limit is a separate issue: added as its own row.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeTokens calls _validateECDSA, which requires the recovered signer to hold RELAYER_ROLE (Bridge.sol:656); the 2-of-4 admin Safe holds DEFAULT_ADMIN_ROLE, which grants it."
  claims: "11874bda2846996d1b3058b0f5c882ba562795420e671e5894b4cd7814fbc019"
related: []
---

## What happens

Each deposit into this bridge carries an ECDSA signature that must recover to an address holding the relayer role. If the relayer's account moves to real code, the signature no longer recovers and deposits stop; an EIP-7702 delegation keeps working.

## Evidence

- [_validateECDSA](https://etherscan.io/address/0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41#code) recovers the signer of each deposit and requires it to hold RELAYER_ROLE.

## Reviewer notes

### Mechanism

bridgeTokens (Bridge.sol 173-245) calls _validateECDSA (622-659), which hashes the deposit, recovers the signer via ECDSAChecks.recoverSigner (OpenZeppelin ECDSA, all gas forwarded) and requires hasRole(RELAYER_ROLE, signer) (line 656). The relayer key 0x01831f1f... holds the role at the block and is an EOA. RELAYER_ROLE's admin is DEFAULT_ADMIN_ROLE, whose holder can grantRole/revokeRole (AccessControl 151, 166). receiveTokens checks the relayer as msg.sender, not by signature, so it is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a relayer with code: _validateECDSA has none (lines 645-656).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses ecrecover with all gas.
- Ruled out: the second recovered address 0x2e5ec58b... no longer holds RELAYER_ROLE at the block.
- Ruled out: replay 0x8f4fc360... reverts under EIP-8151 alone with the signer an EOA: its sender set a 138,419 gas limit and the run used about 10,400 more gas; this is a separate sender-gas-limit issue for the reader to file, not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
