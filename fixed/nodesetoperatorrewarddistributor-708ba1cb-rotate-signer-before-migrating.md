---
id: nodesetoperatorrewarddistributor-708ba1cb-rotate-signer-before-migrating
format: 2
title: Reward claim signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer that moves its account to real code stops counting; the role can be revoked and granted
  to another account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x708ba1cbcd056b567d82ec188358222e3f25c1f2'
  name: NodeSetOperatorRewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0xa54ae0ad0fa3c51cd6e9dada548eb70384131730#code
  proxy_of: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  copies: 2
  family: 0557f451b358f74f13be220d115b348e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the server role to a replacement account and revoke it from each account holding the role before it
  moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  line: 35
  has: contract NodeSetOperatorRewardDistributor is
  says: the contract declaration
  for:
  - name
- id: head
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 66
  - 72
  has: function claimRewards(
  says: claimRewards header
  for:
  - what
- id: recover
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 75
  - 91
  has: ECDSA.recover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 93
  - 96
  has: hasRole(RewardDistributorConstants.NODESET_ADMIN_SERVER_ROLE, recoveredAddress)
  says: the recovered address must hold the server role
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: contracts/External/NodeSetOperatorRewardDistributor.sol
  lines:
  - 99
  - 104
  has: '_rewardee.call{value: _amount}'
  says: ETH is sent to the rewardee, else a token transfer
  for:
  - what
- id: grant
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xa54ae0ad0fa3c51cd6e9dada548eb70384131730'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  for:
  - action
  - justification
  - what
- id: holder
  logs: '0x708ba1cbcd056b567d82ec188358222e3f25c1f2'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 20946071
  to: 20946071
  topics:
  - '0xf12c98f9a08bf3fbfdfaad41efb5b73e45910bdcea0032a17894dd667f9bb504'
  has: b6d0520b01ef09b8f036077a4ddb384fc120f6ad
  says: the server role was granted to this account in the block the contract was created
  for:
  - what
- id: hasrole
  call: '0x708ba1cbcd056b567d82ec188358222e3f25c1f2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf12c98f9a08bf3fbfdfaad41efb5b73e45910bdcea0032a17894dd667f9bb504'
  - '0xb6d0520b01ef09b8f036077a4ddb384fc120f6ad'
  is: 'true'
  says: that account holds the server role at the block
  for:
  - what
- id: code
  code: '0xb6d0520b01ef09b8f036077a4ddb384fc120f6ad'
  is: empty
  says: the holder has no code
  for:
  - what
- id: nonce
  nonce: '0xb6d0520b01ef09b8f036077a4ddb384fc120f6ad'
  is: 0
  says: the holder has sent no transaction
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x708ba1cbcd056b567d82ec188358222e3f25c1f2'
  is: '0'
  says: the contract's ETH balance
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
- who: r-0x708ba1cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that moves its account to real code stops counting; the role can
    be revoked and granted to another account. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 66-104 for claimRewards (ECDSA recover, server-role require, ETH/token pay), grant/revoke guards at OZ lines 151/166, the role grant log at block 20946071, hasRole true, holder code empty, nonce 0, ETH balance 0. Candidate with the admin-role question stated openly; it states what was read and claims nothing on token balances or who holds admin."
  claims: "61816cc809323a9beadafa0d805a3916e57327cdee2c400a1657ac4b0968c25e"
related: []
---

## What happens

claimRewards releases ETH or tokens when an ECDSA signature recovers to an account holding the server role. An account that was granted the role in block 20,946,071 has no code and has sent no transaction; the contract's ETH balance reads 0. The role's admin role can grant and revoke it.

## Evidence

- [claimRewards](https://etherscan.io/address/0xa54ae0ad0fa3c51cd6e9dada548eb70384131730#code) recovers the signer with ECDSA and requires the server role for it.

## Reviewer notes

### Mechanism

recover and rolecheck show claimRewards recovering an address and requiring the server role for it; holder reads the role at the block for the account granted it in the logs check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a replacement path: grant and revoke show the role admin's guard.

### Questions

- Which account holds the admin role that guards grantRole and revokeRole is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
