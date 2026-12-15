---
id: referralprogram-574bf221-rotate-signer-before-migrating
format: 2
title: Operator signing keys must be replaced before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An operator signature stops counting once its account takes real code, so the role is moved to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  name: ReferralProgram
  code: verified
  code_url: https://etherscan.io/address/0x574bf2217e252f3dba0158dd93fd8ca4de474437#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key and revoke the old one before the operator's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  file: contracts/ReferralProgram/ReferralProgram.sol
  line: 17
  has: contract ReferralProgram is
  says: the contract is named ReferralProgram
  for:
  - name
- id: fn
  source: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  file: contracts/ReferralProgram/ReferralProgram.sol
  lines:
  - 113
  - 147
  has: address signer = ECDSA.recover(digest, operatorSignature);
  says: claimReward recovers the signer with ECDSA and then checks its role
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  file: contracts/ReferralProgram/ReferralProgram.sol
  line: 128
  has: _checkRole(OPERATOR_ROLE, signer);
  says: the recovered signer must hold the operator role
  for:
  - evidence-1
- id: log
  logs: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x000000000000000000000000619227a282e6aee204d21bb38afbaa9962b25ebc'
  from: 19476697
  to: 19476697
  count: 1
  says: the operator role was granted to this account in this block
  for:
  - notes
- id: has
  call: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x619227a282e6aee204d21bb38afbaa9962b25ebc'
  is: 'true'
  says: the account holds the operator role at the block
  for:
  - what
- id: code
  code: '0x619227a282e6aee204d21bb38afbaa9962b25ebc'
  is: empty
  says: the operator account holds no code
  for:
  - what
- id: nonce
  nonce: '0x619227a282e6aee204d21bb38afbaa9962b25ebc'
  is: 0
  says: the operator account has sent no transaction
  for:
  - what
- id: pool
  call: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  fn: rewardPool()(uint256)
  is: '300000000000000000000000000'
  says: the reward pool reads this amount
  for:
  - what
- id: grant
  source: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole is limited to holders of the role's admin role
  for:
  - action
  - justification
- id: revoke
  source: '0x574bf2217e252f3dba0158dd93fd8ca4de474437'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole is limited to holders of the role's admin role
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
- who: r-0x574bf221, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: An operator signature stops counting once its account takes real code, so
    the role is moved to a new key first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward (ReferralProgram.sol:113-147) recovers with ECDSA, _checkRole(OPERATOR_ROLE) at line 128, no ERC-1271 branch; operator holds role, no code, nonce 0; pool 3e26 so path is live."
  claims: "95dc4f6383c9009a28043a9f94dbe29d9651706bcaa3babc349921dc040bd57e"
related: []
---

## What happens

claimReward pays a referrer when the signature recovers, with ECDSA, to an account holding the operator role. An operator whose account takes real code would no longer count. The operator read holds no code and has sent no transaction; the reward pool reads 300000000000000000000000000.

## Evidence

- [claimReward](https://etherscan.io/address/0x574bf2217e252f3dba0158dd93fd8ca4de474437#code) recovers the signer with ECDSA and checks the operator role.

## Reviewer notes

### Mechanism

fn recovers the signer and role checks the operator role; log, has, code and nonce read one operator; grant and revoke show who may change the role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn covers the whole claimReward body and shows no ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
