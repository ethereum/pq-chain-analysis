---
id: nodesetoperatorrewarddistributor-752aeb29-rotate-signer-before-migrating
format: 2
title: NodeSet reward claims stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the admin Safe can grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  name: NodeSetOperatorRewardDistributor
  project: nodeset
  code: verified
  code_url: https://etherscan.io/address/0x087d8c963d90c5b3e653b0afd3bfaa407521804c#code
  proxy_of: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  copies: 2
  family: 4c2dc2bb6721cfb66fdb7ceff01ffd0a
  upgradeable: 'yes'
value:
  usd: 2671
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Grant the signing role to a new key and revoke the old one before the signing key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 79
  - 80
  has: address recoveredAddress = ECDSA.recover(
  says: claimRewards recovers the claim's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  line: 98
  has: hasRole(RewardDistributorConstants.NODESET_ADMIN_SERVER_ROLE, recoveredAddress)
  says: the recovered signer must hold the server signing role, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 103
  - 107
  has: SafeERC20.safeTransfer(IERC20(_token), _rewardee, _amount);
  says: a valid claim sends ETH or the token to the rewardee
  for:
  - what
  - whose
- id: grant
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it to a new account
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf12c98f9a08bf3fbfdfaad41efb5b73e45910bdcea0032a17894dd667f9bb504'
  is: '0x628462e33a3b4791c52131630c5500bde8544c9db245e9eea286d31636f64317'
  says: the admin of the server signing role is NODESET_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x628462e33a3b4791c52131630c5500bde8544c9db245e9eea286d31636f64317'
  - '0x00cee85288cd90ed0c25fd9490b107c50704dadb'
  is: true
  says: the Safe 0x00ce...dadb holds NODESET_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x00cee85288cd90ed0c25fd9490b107c50704dadb'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 signatures
  for:
  - evidence-2
- id: owners
  call: '0x00cee85288cd90ed0c25fd9490b107c50704dadb'
  fn: getOwners()(address[])
  is:
  - '0x23c910023a65a2a18f0b5c8ad1206530d75ce0f7'
  - '0x63e7549ea16f52bcb0415b308f17f3fee6415138'
  says: the admin Safe has 2 owners
  for:
  - notes
- id: server
  call: '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf12c98f9a08bf3fbfdfaad41efb5b73e45910bdcea0032a17894dd667f9bb504'
  - '0xb6d0520b01ef09b8f036077a4ddb384fc120f6ad'
  is: true
  says: 0xb6d0...f6ad holds the server signing role
  for:
  - what
- id: servercode
  code: '0xb6d0520b01ef09b8f036077a4ddb384fc120f6ad'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: claimtx
  tx: '0x8570efe935754e129e5da5a5a85dc95baf1b28182d2cdff02b59f13d091d8145'
  to: '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  ok: true
  says: a claimRewards call to this address succeeded on 2026-10-09
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x752aeb29026a9f3bd7fbfe6dc7ed5ab35e405a6c'
  is: 1480250539263932597
  says: the contract holds 1.48 ETH to pay rewards
  for:
  - whose
- id: team
  source: '0x087d8c963d90c5b3e653b0afd3bfaa407521804c'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  line: 13
  has: bytes32 internal constant NODESET_ADMIN_ROLE = keccak256('NODESET_ADMIN_ROLE');
  says: the verified source names NodeSet as the admin of this distributor
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-752aeb29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NodeSet OperatorRewardDistributor behind a proxy (verified): claims pay only on a signature from
    the key holding the server signing role, no ERC-1271 path; the admin, a 2-of-2 Safe holding NODESET_ADMIN_ROLE,
    can give the role to a new key and can already void signed claims: migration notice, INFORMATIONAL (PQ-17),
    down from the study''s LOW. The 1.48 ETH is operator rewards (whose: users). The refuter agreed. Reader: no
    correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards (lines 79-100) requires the ECDSA signer to hold NODESET_ADMIN_SERVER_ROLE, whose admin role the 2-of-2 Safe (v1.4.1) holds and can grantRole/revokeRole"
  claims: "229fafd3a5321b1fa1a171ec4e5b05860723a845616a3f864b513a64b17796c1"
related: []
---

## What happens

This contract pays operator rewards in ETH or tokens when a claim carries an ECDSA signature from a key holding the server signing role. If that key's account takes real code, claims fail until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claimRewards](https://etherscan.io/address/0x087d8c963d90c5b3e653b0afd3bfaa407521804c#code) recovers the signer with ECDSA and requires it to hold the server signing role.
- A [claim](https://etherscan.io/tx/0x8570efe935754e129e5da5a5a85dc95baf1b28182d2cdff02b59f13d091d8145) paid out on 2026-10-09; the admin role is held by a [2-of-2 Safe](https://etherscan.io/address/0x00cee85288cd90ed0c25fd9490b107c50704dadb).

## Reviewer notes

### Mechanism

The proxy (ERC-1967, UUPS) runs NodeSetOperatorRewardDistributor. claimRewards (lines 70-111) hashes token, did, rewardee, amount, the per-did nonce, the global nonce, the contract and the chain id, recovers the signer with OpenZeppelin ECDSA (the ecrecover precompile, all gas forwarded), and requires hasRole(NODESET_ADMIN_SERVER_ROLE, signer) (lines 97-100). It then sends ETH or the token to the rewardee (lines 103-107). The role admin of NODESET_ADMIN_SERVER_ROLE is NODESET_ADMIN_ROLE (getRoleAdmin at the block), whose holder can grantRole and revokeRole (AccessControlUpgradeable lines 151, 166). At the block 0xb6d0...f6ad holds the server role (an account with no code and nonce 0, presumed live) and the Safe 0x00ce...dadb (2 of 2 owners, version 1.4.1) holds the admin role. The admin role also authorizes upgrades (line 58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claimRewards has none (lines 79-100).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover as a builtin with all gas (ECDSA.sol line 139).
- Ruled out: a signature rechecked after a party relied on it: the admin can already void every outstanding claim signature without migrating (invalidateAllOutstandingSigs, lines 113-116), so this is a notice.
- Ruled out: a direct path: no function pays a rewardee without the signature; the admin's only other route to the funds is an upgrade.
- Ruled out: the signing key is set and usable: 0xb6d0...f6ad holds the role, has no code, and recovered in the claim of 2026-10-09.
- Ruled out: copies: the study counts one more address running this code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
