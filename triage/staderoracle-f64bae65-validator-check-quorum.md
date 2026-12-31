---
id: staderoracle-f64bae65-validator-check-quorum
format: 2
title: "Three forged keys send ETHx stakers' ETH to an attacker's validator"
status: candidate
severity: LOW
justification: "Free stake is taken after a false report; Stader's manager can replace the reporting accounts by post-quantum contracts."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf64bae65f6f2a5277571143a24faafdfc0c2a737"
  name: "StaderOracle"
  project: stader
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf64bae65f6f2a5277571143a24faafdfc0c2a737#code
  proxy_of: "0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x67b12264ca3e0037fc7e22f2457b42643a04c86e"
value:
  usd: 763040
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the trusted nodes by contracts that check post-quantum signatures, and do the same for operator accounts."
evidence_level: executed
checks:
- id: quorum-src
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 511
  has: 'submissionCount >= trustedNodesCount / 2 + 1'
  says: "a majority of the trusted nodes decides"
  for: [what, evidence-1]
- id: nodes-count
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: trustedNodesCount()(uint256)
  is: 3
  says: "three trusted nodes, so two decide"
  for: [what, evidence-1]
- id: node-1
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  is: true
  says: "trusted node 1"
  for: [what, notes]
- id: node-1-key
  code: '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-1-sent
  nonce: '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: node-2
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  is: true
  says: "trusted node 2"
  for: [what, notes]
- id: node-2-key
  code: '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-2-sent
  nonce: '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: node-3
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  is: true
  says: "trusted node 3"
  for: [what, notes]
- id: node-3-key
  code: '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-3-sent
  nonce: '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: operator-key
  code: '0xb851788fa34b0d9215f54531061d4e2e06a74aee'
  is: 'empty'
  says: "the operator account of the run is a plain account, one key"
  for: [what, notes]
- id: registry-open
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: paused()(bool)
  is: false
  says: "the registry of approved operators takes keys"
  for: [notes]
- id: manager
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 95
  has: 'function addTrustedNode(address _nodeAddress) external override {'
  says: "Stader's manager adds a trusted node"
  for: [action, justification, notes]
- id: pool
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf5ea1b38380f6af39068375516daf40ed70d299'
  is: 528371581250854671923
  says: "the pool holds 528 ETH of ETHx stakers"
  for: [whose, notes]
- id: team
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 14
  has: 'IStaderOracle'
  says: "the verified source names Stader"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-stader-output.txt'
  says: "on a fork, an operator and two trusted nodes send 32 ETH to a key an attacker registered first; strangers can't"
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

Stader first puts 1 ETH of its stakers on a validator key and adds 31 once two of three accounts report here that nobody else registered it first. An attacker who forges two of them and an operator's account lists his own key, reports it as fine, and gets the ETH.

## Evidence

- [The contract](https://etherscan.io/address/0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785#code) acts on a report as soon as a majority of its trusted nodes, two of three, sent the same one.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-stader-output.txt), a forged operator and two forged nodes got 32 ETH of the pool onto a key the attacker had registered first.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

submitValidatorVerificationDetail (line 463) counts equal reports and, at a majority (line 511), tells the operators' registry which keys are ready; the pool then deposits the remaining 31 ETH on them. Nothing on chain compares the withdrawal address. A key gets there when an approved operator lists it and anyone has the pool stake, which deposits the first ETH.

Rating: LOW, one known operator changes a setting: Stader's manager adds and removes trusted nodes (lines 95 and 113). The check is only who calls, so contracts work as nodes, once they are the majority.

### Checks

- The open registry, where anyone can sign up as an operator, is paused at the block. No key waits in line, so the run lists one through an approved operator's account.
- `value.usd` is the ETH free for validators at the block: 528.4 ETH held, less 32.7 that stakers asked back. It lies in the pool manager `0xcf5ea1b3`.
- The calls in the run stand for forged keys. The beacon chain's part ran with the consensus spec's code.
- eth_getCode at block 26,740,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785
- EIP-1967 admin slot at block 26,740,000: 0x67b12264ca3e0037fc7e22f2457b42643a04c86e
- Sourcify for 0xf64bae65f6f2a5277571143a24faafdfc0c2a737: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785: verified, name StaderOracle
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
