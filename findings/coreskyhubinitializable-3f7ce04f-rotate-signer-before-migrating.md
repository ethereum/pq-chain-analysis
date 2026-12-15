---
id: coreskyhubinitializable-3f7ce04f-rotate-signer-before-migrating
format: 2
title: Coresky hub refuses its bot signatures if the bot key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the bot key moves to real code; the admin can grant the bot role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f7ce04fc2c7579c4a3c83eec0278e05d0786237'
  name: CoreskyHubInitializable
  project: coresky
  code: verified
  code_url: https://etherscan.io/address/0xe10af8331015874a22646ff1aae06bc50a8e1e9d#code
  proxy_of: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc2824b10e325abe546556e10ee8926916c5ea67c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the bot role to a new key with grantRole and revoke the old one before the bot's account moves to
  real code.
evidence_level: source
checks:
- id: bot-deploy
  source: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  file: contracts/upgrade/CoreskyHubUpgradeable.sol
  lines:
  - 130
  - 141
  has: if(recoveredSigner == address(0) || !hasRole(ROLE_BOT, recoveredSigner)){
  says: deployApNFT reverts unless the recovered signer holds the bot role
  for:
  - evidence-1
  - justification
  - what
- id: bot-vote
  source: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  file: contracts/upgrade/CoreskyHubUpgradeable.sol
  lines:
  - 440
  - 445
  has: if(recoveredSigner == address(0) || !hasRole(ROLE_BOT, recoveredSigner)){
  says: applyProjectVote reverts unless the recovered signer holds the bot role
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  file: contracts/libraries/MetaTxLibUpgradeable.sol
  line: 269
  has: return messageHash.recover(signature);
  says: the bot signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can grant it to a new account
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0x3f7ce04fc2c7579c4a3c83eec0278e05d0786237'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5bf81cabe53ab1fac30c9f534a726d1efa4d39604cae6fbb7d5396c82ef5f5cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the bot role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-holds
  call: '0x3f7ce04fc2c7579c4a3c83eec0278e05d0786237'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x43b5a19f8011e0fd90fdb0cd48ee5b47ef680e14'
  is: true
  says: 0x43b5a19f holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  nonce: '0x43b5a19f8011e0fd90fdb0cd48ee5b47ef680e14'
  is: 46
  says: the admin account has sent transactions and is live
  for:
  - action
- id: bot-holds
  call: '0x3f7ce04fc2c7579c4a3c83eec0278e05d0786237'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5bf81cabe53ab1fac30c9f534a726d1efa4d39604cae6fbb7d5396c82ef5f5cf'
  - '0xe3b80869aa9211adefab9157ab1f772dcc900fae'
  is: true
  says: 0xe3b80869 holds the bot role
  for:
  - what
- id: bot-eoa
  code: '0xe3b80869aa9211adefab9157ab1f772dcc900fae'
  is: empty
  says: the bot account has no code at the block, so its signatures recover today
  for:
  - what
- id: team
  source: '0xe10af8331015874a22646ff1aae06bc50a8e1e9d'
  file: contracts/CoreskyHubInitializable.sol
  line: 15
  has: '@author Coresky Protocol'
  says: the verified source names Coresky Protocol as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3f7ce04f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoreskyHub proxy (row added by this lane; the implementation was removed as never used alone):
    deployApNFT and applyProjectVote accept the bot''s actions only on an ECDSA signature checked against the bot
    role, no ERC-1271 path for that signature. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks
    only if the bot key''s account takes real code, and the default admin (live, 46 transactions) can grant the
    role to a new key first. Role holders read from RoleGranted logs and confirmed by hasRole at the block. The
    refuter agreed; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recoveredSigner returns ECDSA recover only (MetaTxLibUpgradeable.sol:245,269) and deployApNFT/applyProjectVote require ROLE_BOT (lines 138,442); admin 0x43b5 holds its admin role"
  claims: "3b6b7481460f84a1252c5d3fa44446443abd76f1f8a1144f3f6ded97a3cdd3da"
related: []
---

## What happens

Coresky's hub deploys asset-package NFTs and records project votes when an address holding its bot role signs; it recovers that signature with ECDSA. If the bot's account moves to real code, both functions refuse its signatures; an EIP-7702 delegation keeps working.

## Evidence

- [deployApNFT and applyProjectVote](https://etherscan.io/address/0xe10af8331015874a22646ff1aae06bc50a8e1e9d#code) recover the bot signature with ECDSA and require the bot role, with no ERC-1271 path.
- The [admin account](https://etherscan.io/address/0x43b5a19f8011e0fd90fdb0cd48ee5b47ef680e14) holds the role that grants and revokes the bot role.

## Reviewer notes

### Mechanism

The proxy delegates to CoreskyHubInitializable. deployApNFT (CoreskyHubUpgradeable.sol 108-151, PROJECT_OPERATOR_ROLE only) and applyProjectVote (417-465, anyone) call MetaTxLibUpgradeable.recoveredSigner (lines 226-270), which returns messageHash.recover(signature) with OpenZeppelin ECDSA, then revert with BotSignatureInvalid unless the recovered address is non-zero and hasRole(ROLE_BOT, it) (lines 138 and 442). At block 26438999 ROLE_BOT is held by 0xe3b80869aa9211adefab9157ab1f772dcc900fae, an account with no code and nonce 35. getRoleAdmin(ROLE_BOT) is DEFAULT_ADMIN_ROLE (0x00), held by 0x43b5a19f8011e0fd90fdb0cd48ee5b47ef680e14 (no code, nonce 46), which can call grantRole and revokeRole (AccessControlUpgradeable 150-167). The same account owns the ProxyAdmin 0xc2824b10e325abe546556e10ee8926916c5ea67c, so it can also upgrade the code. The proxy's own nonce is 1 and allAllocationsLength is 1, so no asset package or sale clone has been created through it yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the bot: recoveredSigner uses ECDSA.recover only (MetaTxLibUpgradeable.sol 245 and 269); the ERC-1271 branch in _validateRecoveredAddress (lines 327-340) serves the user signatures, not the bot's.
- Ruled out: user signatures (applyProjectVote, refundFundraisingVote, apNftMint): an account with code is asked through ERC-1271 (MetaTxLibUpgradeable.sol 327), so users who move to real code keep a path if their code answers ERC-1271.
- Ruled out: a fixed gas amount: the recovery goes through Solidity ecrecover and OpenZeppelin ECDSA, which forward all gas.
- Ruled out: the implementation at 0xe10af833 on its own: its row was removed; this proxy is the initialized copy (RoleGranted logs in tx 0xff8ba8cc45d1147f808d7f0c240496de63ead9e166f8015ac4b6e076078367e3, block 21119194).
- Ruled out: a direct path: the admin can grant PROJECT_ROLE and PROJECT_OPERATOR_ROLE itself with grantRole, which approves a project without a vote, but recording a vote (getProjectVote) and deployApNFT have no path without the bot signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
