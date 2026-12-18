---
id: rewarddistributorv3-897249fe-rotate-signer-before-migrating
format: 2
title: X2Y2 claims signed by its signer key stop if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  name: RewardDistributorV3
  code: verified
  code_url: https://etherscan.io/address/0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: contracts/RewardDistributorV3.sol
  lines:
  - 93
  - 99
  has: 'address signer = ECDSA.recover( keccak256(abi.encode(rewards, msg.sender, deadline)), v, r, s ); require(hasRole(SIGNER_ROLE,
    signer), ''Caller: invalid signature'');'
  says: claim recovers the signer with ECDSA and requires it to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: contracts/RewardDistributorV3.sol
  lines:
  - 82
  - 91
  has: function claim(
  says: claim takes a deadline, a reward total and v, r, s, and checks pause and deadline
  for:
  - what
- id: pay
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: contracts/RewardDistributorV3.sol
  lines:
  - 108
  - 113
  has: x2y2Token.safeTransfer(msg.sender, amount);
  says: the reward is paid in the token, directly or through the staking pool
  for:
  - what
- id: symbol
  call: '0x1e4ede388cbc9f4b5c79681b7f94d36a11abebc9'
  fn: symbol()(string)
  is: X2Y2
  says: the reward token's symbol
  for:
  - what
- id: token
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: x2y2Token()(address)
  is: '0x1e4ede388cbc9f4b5c79681b7f94d36a11abebc9'
  says: the token this contract pays rewards in
  for:
  - notes
- id: balance
  call: '0x1e4ede388cbc9f4b5c79681b7f94d36a11abebc9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  is: '14630834180000000000000000'
  says: what the contract holds of the reward token
  for:
  - what
- id: otherbal
  call: '0xd1902ad26487cbe2fab79f1e2a13232d886d3f82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  is: '0'
  says: the contract holds none of the other token once sent to it
  for:
  - notes
- id: paused
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: signer
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x20bc655674053972dab2fbd295e6023926572925'
  is: true
  says: this key holds the signer role at the block
  for:
  - what
- id: signercode
  code: '0x20bc655674053972dab2fbd295e6023926572925'
  is: empty
  says: the signer key's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x20bc655674053972dab2fbd295e6023926572925'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: roleadmin
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  is: true
  says: this multisig holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin contract needs two of its owners to act
  for:
  - evidence-2
- id: operator
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c'
  - '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  is: true
  says: the admin multisig also holds the operator role
  for:
  - evidence-2
- id: delayed
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9e82a9a71cc445574ff5ed9759fa9ee0fe8a9386bece5361bc8d03c890da5d09'
  - '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  is: true
  says: the admin multisig also holds the delayed operator role
  for:
  - notes
- id: pausesrc
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: contracts/RewardDistributorV3.sol
  lines:
  - 60
  - 66
  has: function pause() external onlyRole(OPERATOR) {
  says: the operator role can pause and unpause claims
  for:
  - evidence-2
- id: withdrawsrc
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: contracts/RewardDistributorV3.sol
  lines:
  - 68
  - 75
  has: token.safeTransfer(to, amount);
  says: the delayed operator can transfer any token out of the contract
  for:
  - notes
- id: grantsrc
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant that role
  for:
  - action
- id: revokesrc
  source: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 143
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can revoke that role
  for:
  - action
- id: grant
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  from: '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: a call from the admin granting the signer role to a new key succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refuse
  call: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x00f51b7400000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b85cd43bb623abf46635840dac18633c1f4992287cea80e72f8f3d766b0d5ad58450dfdd37d0b4933837fe5afa1813a23f77a2fa6e520220064d4b23c5ba8f18a'
  reverts_with: 'Caller: invalid signature'
  says: a claim signed by a key without the signer role reverts
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: allgas
  bytecode: '0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c'
  has: 5afa158015610c7f
  says: the recovery's STATICCALL takes all remaining gas (GAS then STATICCALL)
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
- who: r-897249fe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''claims fail until the admin grants a new key the role'' presumes 0x20bc6556 is the
    only SIGNER_ROLE holder, which is not established (role not enumerable, no full RoleGranted read); say claims
    signed by that key fail, or back uniqueness with a check; title: ''reward claims stop'' makes the same unbacked
    only-key claim; say claims signed by that key stop (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objections applied: the title and what-3 now speak of claims that key signs, since the
    signer role cannot be listed. Live, ECDSA-only, the admin Safe can grant a new key; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ECDSA.recover against SIGNER_ROLE (RewardDistributorV3.sol:93-99); path live: not paused, signer set, X2Y2 held; admin's grantRole call succeeds at the block"
  claims: "8b923983b37aef5290ca512e52826be4ed420576c82db5289e7f93d341506d16"
related: []
---

## What happens

It pays X2Y2 rewards on a claim signed with ECDSA by a key holding its signer role. It is open at the block: not paused, a signer set, 14,630,834.18 X2Y2 held. If the signer's account takes real code, claims it signs fail until the admin grants a new key the role; an EIP-7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0x897249fef87fa6d1e7fedcb960c2a01ec99ecc6c#code) recovers the signer with ECDSA and requires the signer role; a signature by another key reverts.
- The [admin](https://etherscan.io/address/0x5d7cca9fb832bbd99c8bd720ebda39b028648301), a multisig with threshold 2, can grant the signer role, and as operator can pause claims.

## Reviewer notes

### Mechanism

claim requires that the contract is not paused and that the deadline is in the future, recovers the signer of keccak256(abi.encode(rewards, msg.sender, deadline)) with OpenZeppelin ECDSA.recover, and requires hasRole(SIGNER_ROLE, signer). It pays the rewards minus what the caller already claimed, in X2Y2, by transfer or through the staking pool's depositFor. The admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE, held at the block by 0x5d7c...8301, a contract whose getThreshold() is 2; it also holds OPERATOR (pause, unpause) and DELAYED_OPERATOR (operatorWithdraw of any token). The signer 0x20bc...2925 holds SIGNER_ROLE, has no code and a nonce of 0. A call from the admin that grants the role to a new address succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover, and the runtime code does not hold the selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the recovery's STATICCALL is preceded by GAS, so it forwards all gas; the dossier lists no replay of this address's transactions.
- Ruled out: a closed path: the contract is not paused and holds X2Y2; a claim signed by another key reverts with Caller: invalid signature.
- Ruled out: the signed path as the only way tokens leave: the delayed operator, held by the admin, can move any token out with operatorWithdraw.
- Ruled out: other holdings: the balance of token 0xd1902ad26487cbe2fab79f1e2a13232d886d3f82, once sent here, is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
