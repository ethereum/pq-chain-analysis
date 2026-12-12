---
id: dunrefineengine-vnext-a99abc00-rotate-signer-before-migrating
format: 2
title: Recycling claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code, not with an EIP-7702 delegation; the admin can rotate
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  name: DunReFineEngine_VNext
  code: verified
  code_url: https://etherscan.io/address/0xa99abc00392c5b7aa2f608975e8cae03091ec892#code
  copies: 3
  family: f43a044d7d9caba2e34c00176ee7a2f3
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant FACILITY_SIGNER_ROLE to a new key and revoke the old one before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: RefineenginevNext.sol
  lines:
  - 210
  - 211
  has: require(hasRole(FACILITY_SIGNER_ROLE, signer), "Invalid signer");
  says: the claim's signer is recovered with ECDSA and must hold FACILITY_SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: callermustbeuser
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: RefineenginevNext.sol
  lines:
  - 182
  - 186
  has: require(msg.sender == claim.user, "Caller must be user");
  says: the user submits the claim from its own address
  for:
  - what
- id: prefund
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: RefineenginevNext.sol
  lines:
  - 225
  - 226
  has: dunToken.safeTransfer(claim.user, reward);
  says: rewards are paid from the contract's own balance, which the operator prefunds
  for:
  - whose
- id: sweep
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: RefineenginevNext.sol
  lines:
  - 235
  - 241
  has: IERC20(token).safeTransfer(to, amount);
  says: the admin can sweep any ERC-20 the contract holds
  for:
  - whose
- id: rotate
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 120
  - 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant and revoke a role
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x4411fc738ca54237390f263b5fe0f695ff716e120d651b6c72371c2f96b866c2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: FACILITY_SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: true
  says: 0xdf1a… holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signerrole
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4411fc738ca54237390f263b5fe0f695ff716e120d651b6c72371c2f96b866c2'
  - '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: true
  says: 0xdf1a… holds FACILITY_SIGNER_ROLE
  for:
  - evidence-2
- id: riskrole
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbb4cf8e50e81e9742807782b2bc5c27c5a943f214ee0b993943eff5a774e555b'
  - '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: true
  says: 0xdf1a… holds RISK_ROLE
  for:
  - notes
- id: adminlive
  nonce: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: 79
  says: the admin account has sent 79 transactions
  for:
  - action
- id: token
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  fn: dunToken()(address)
  is: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  says: the reward token address is 0xdf1a…
  for:
  - evidence-2
  - what
- id: tokencode
  code: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: empty
  says: the reward token address has no code
  for:
  - evidence-2
  - what
- id: safe188
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: '@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol'
  lines:
  - 188
  - 189
  has: 'if (returnSize == 0 ? address(token).code.length == 0 : returnValue != 1) {'
  says: a transfer of a token with no code reverts with SafeERC20FailedOperation
  for:
  - what
- id: sweeprevert
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  from: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  data: '0x503690d1000000000000000000000000df1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0000000000000000000000000df1aa999e1921ea4a0f9d6fdfd40a0c9d31584a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5274afe7000000000000000000000000df1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  says: the admin's sweep of the reward token reverts with SafeERC20FailedOperation(0xdf1a…)
  for:
  - evidence-2
  - what
- id: sweepwithcode
  call: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  from: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  data: '0x503690d1000000000000000000000000df1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0000000000000000000000000df1aa999e1921ea4a0f9d6fdfd40a0c9d31584a00000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0':
      code: '0x00'
  is: 0x
  says: with code placed at the reward token address, the same sweep succeeds
  for:
  - notes
- id: zerorecover
  source: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 173
  has: revert ECDSAInvalidSignature();
  says: a zero recovery becomes InvalidSignature and recover reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: predeploy
  code: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  is: empty
  at: 24099276
  says: no code at the address at block 24,099,276
  for:
  - notes
- id: deployed
  code: '0xa99abc00392c5b7aa2f608975e8cae03091ec892'
  is: contract
  bytes: 7276
  at: 24099277
  says: the contract's 7,276 bytes are at the address at block 24,099,277
  for:
  - notes
- id: copy1token
  call: '0x8a1bdba73297babacae0e395743a982139f68291'
  fn: dunToken()(address)
  is: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  says: the contract at 0x8a1b… names the same reward token address
  for:
  - notes
- id: copy2token
  call: '0x3bec362364b899710fc60d1cb8cb161d42d92a5b'
  fn: dunToken()(address)
  is: '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  says: the contract at 0x3bec… names the same reward token address
  for:
  - notes
- id: copy1admin
  call: '0x8a1bdba73297babacae0e395743a982139f68291'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: true
  says: 0xdf1a… is the admin of the contract at 0x8a1b…
  for:
  - notes
- id: copy2admin
  call: '0x3bec362364b899710fc60d1cb8cb161d42d92a5b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0'
  is: true
  says: 0xdf1a… is the admin of the contract at 0x3bec…
  for:
  - notes
- id: copy1code
  code: '0x8a1bdba73297babacae0e395743a982139f68291'
  is: contract
  bytes: 7276
  says: the contract at 0x8a1b… has 7,276 bytes of code
  for:
  - notes
- id: copy2code
  code: '0x3bec362364b899710fc60d1cb8cb161d42d92a5b'
  is: contract
  bytes: 7276
  says: the contract at 0x3bec… has 7,276 bytes of code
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
- who: r-a99abc00, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DunRefineEngine vNext: claimRecycling checks the claim''s ECDSA signer against FACILITY_SIGNER_ROLE;
    a zero recovery reverts ECDSAInvalidSignature. Admin and signer are the same live EOA 0xdf1a (79 txs), which
    can grant the role to a new key. Dormant: the immutable dunToken is 0xdf1a itself (no code), so payouts revert
    until that account has code; a 7702 delegation there would reopen it (the refuter simulated this). LOW -> INFORMATIONAL
    PQ-17, liveness. The refuter agreed. No corrections. Leads: sibling engines 0x8a1bdba73297babacae0e395743a982139f68291
    and 0x3bec362364b899710fc60d1cb8cb161d42d92a5b (same deployer, same token and admin) have no rows.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm role-gated ECDSA claims, a dormant payout path at the codeless reward token, and live admin signer rotation; no duplicate is listed."
  claims: "06d814212ab4f57e0d9af512750a079f73725f985470f13d5c158dcbc8b34551"
related: []
---

## What happens

This contract pays a reward for a recycling claim signed with ECDSA by a holder of its facility signer role. Today every claim reverts at the payout: its reward token address has no code. A signer moving to real code is refused until the admin grants the role to a new key.

## Evidence

- [claimRecycling](https://etherscan.io/address/0xa99abc00392c5b7aa2f608975e8cae03091ec892#code) recovers the claim's signer with ECDSA and requires it to hold FACILITY_SIGNER_ROLE.
- Its [reward token](https://etherscan.io/address/0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0) is an account with no code that also holds the admin and signer roles; any transfer of it reverts.

## Reviewer notes

### Mechanism

claimRecycling (lines 182-230) requires the caller to be the claim's user, checks deadline, quarantine, nonce and an active site/material rate, then recovers the EIP-712 claim digest with OpenZeppelin ECDSA (line 210) and requires the recovered address to hold FACILITY_SIGNER_ROLE (line 211). It then pays rewardPerUnit x amount x tier bps from the contract's own balance with SafeERC20.safeTransfer on the immutable dunToken (line 226). At block 26,438,999 dunToken is 0xdf1aa999e1921ea4a0f9d6fdfd40a0c9d31584a0, an account with no code that has sent 79 transactions; it holds DEFAULT_ADMIN_ROLE, FACILITY_SIGNER_ROLE and RISK_ROLE. SafeERC20 reverts with SafeERC20FailedOperation when the call returns nothing and the token has no code (line 188), so every payout reverts: the admin's sweep of that token reverts with that error, and the same sweep succeeds when code is placed at that account. The signed path is dormant: it opens only if that account gets code (for example an EIP-7702 delegation), which its key holder can do. FACILITY_SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE, so the admin account can grantRole a new signer and revokeRole the old one (AccessControl lines 120 and 135). Under EIP-8151 ecrecover returns zero for a signer with real code; tryRecover maps that to InvalidSignature and recover reverts with ECDSAInvalidSignature, so that signer's claims revert. The contract was deployed at block 24,099,277.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimRecycling has only the ECDSA recovery (lines 210-211).
- Ruled out: a path closed for good: the reward token address is a live account (79 transactions) whose key could give it code; with code placed there, the admin's sweep of that token succeeds.
- Ruled out: a later working deployment: two more contracts with this code size, 0x8a1bdba73297babacae0e395743a982139f68291 and 0x3bec362364b899710fc60d1cb8cb161d42d92a5b, name the same codeless account as reward token and as admin; each is its own row.
- Ruled out: a rated issue under EIP-8151 alone: the recovery uses OpenZeppelin ECDSA with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
