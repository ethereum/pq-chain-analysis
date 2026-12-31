---
id: liquiditypool-308861a4-validator-approval-key
format: 2
title: "One forged approval key sends ether.fi stakers' ETH to an attacker's validator"
status: candidate
severity: LOW
justification: "New stake is taken after a false approval; ether.fi can give the role to a post-quantum contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x308861a430be4cce5502d0a12724771fc6daf216"
  name: "LiquidityPool"
  project: etherfi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x308861a430be4cce5502d0a12724771fc6daf216#code
  proxy_of: "0x17a16747d03006c9754548ac0d0aff48783a4a45"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 16365
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the approval role only to a contract that checks a post-quantum signature, or prove the withdrawal address on chain."
evidence_level: executed
checks:
- id: approve
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 412
  has: 'roleRegistry.onlyOracleOperations(msg.sender)'
  says: "the oracle operations role approves and funds a validator"
  for: [what, evidence-1]
- id: create
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 390
  has: 'onlyOracleOperations {'
  says: "the same role has the first ETH deposited"
  for: [what, notes]
- id: trust
  source: '0x6515b41bdcf83be5543b88591bc0bc34d844c9c2'
  file: src/staking/StakingManager.sol
  line: 205
  has: 'front-run by a malicious operator'
  says: "the code leaves it to that role to spot a key somebody registered first"
  for: [what, evidence-1, notes]
- id: role
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe04627ac7a10b0a9db5fa2746383dd87425afe4c7fe0a07b97e3996bc31be8cf'
  - '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  is: true
  says: "this account holds the role"
  for: [what, evidence-1, notes]
- id: role-key
  code: '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: role-sent
  nonce: '0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'
  min: 100
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: role-owner
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: owner()(address)
  is: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  says: "the owner of the roles, a timelock, changes who holds one"
  for: [action, justification, notes]
- id: role-wait
  call: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  fn: getMinDelay()(uint256)
  is: 864000
  says: "a change waits ten days"
  for: [notes]
- id: team
  source: '0x17a16747d03006c9754548ac0d0aff48783a4a45'
  file: src/core/LiquidityPool.sol
  line: 9
  has: '@etherfi/core/interfaces/IeETH.sol'
  says: "the source is ether.fi's"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-etherfi-output.txt'
  says: "on a fork, the approver sends 1 and then 31 ETH to a key an attacker registered first; strangers can't"
  for: [what, evidence-2, justification, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This pool first puts 1 ETH of its stakers on a new validator key. It adds the rest once an account with the approval role says nobody else registered the key first. An attacker who recovers a listed key and forges that account approves a key of his own, and the ETH is his.

## Evidence

- [The code](https://etherscan.io/address/0x6515b41bdcf83be5543b88591bc0bc34d844c9c2#code) says it expects the approver to leave out a key that somebody else registered first. One approver is a plain account.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-etherfi-output.txt), the approver's calls put 32 ETH of a user's deposit on a key the attacker had registered first.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

batchRegister lists a key, which only a registered spawner, a Safe or a contract, can do. batchCreateBeaconValidators (line 386) deposits 1 ETH on it and confirmAndFundBeaconValidators (line 408) the rest, up to 2,047 ETH more a key. Both take the oracle operations role. Nothing on chain compares the withdrawal address the key has on the beacon chain. The attacker needs the BLS secret of a listed key as well, which a quantum computer gets from the public key.

Rating: LOW, one known operator changes a setting: the owner of the roles can take the role from the plain account and give it to a contract, after ten days.

### Checks

- In the run, a spawner lists a test key, which stands for a listed key whose secret the attacker has. A user's 100 ETH stand for new stake. The beacon chain's part ran with the consensus spec's code.
- The pool held 10.6 ETH at the block. Between blocks 25,300,000 and 26,740,000, 161,502 ETH went through these calls.
- A Safe that needs four signatures holds the role too.
- eth_getCode at block 26,740,000: 845 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x17a16747d03006c9754548ac0d0aff48783a4a45
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x17a16747d03006c9754548ac0d0aff48783a4a45 can upgrade: _authorizeUpgrade in LiquidityPool does not always revert
- Sourcify for 0x308861a430be4cce5502d0a12724771fc6daf216: verified, name UUPSProxy
- Sourcify for 0x17a16747d03006c9754548ac0d0aff48783a4a45: verified, name LiquidityPool
- value at block 26,740,000: 10.63 ETH + 3 priced tokens = $16,365

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
