---
id: pool-d523794c-validator-keys
format: 2
title: "One forged key sends new Everstake deposits to an attacker's validator"
status: candidate
severity: LOW
justification: "New stake is taken when it goes to a validator; Everstake can name a post-quantum contract as governor."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd523794c879d9ec028960a231f866758e405be34"
  name: "Pool"
  project: everstake
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd523794c879d9ec028960a231f866758e405be34#code
  proxy_of: "0x40b45c2a9b30927292db21625de50de38f577c66"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd491302a6621128f4b5a6a49ce6657230732b0cb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name a contract that checks a post-quantum signature as the pool's governor."
evidence_level: executed
checks:
- id: who
  source: '0x40b45c2a9b30927292db21625de50de38f577c66'
  file: contracts/Pool.sol
  line: 94
  has: 'GOVERNOR_SLOT.getStorageAsAddress() == msg.sender'
  says: "the governor, the owner or the super admin"
  for: [what, evidence-1]
- id: replace
  source: '0x40b45c2a9b30927292db21625de50de38f577c66'
  file: contracts/Pool.sol
  line: 308
  has: 'function replacePendingValidator(uint256 index, ValidatorList.DepositData calldata pendingValidator) external governorOwnerOrSuper'
  says: "the governor can replace a validator key that waits in line"
  for: [what, evidence-1]
- id: deposit
  source: '0x40b45c2a9b30927292db21625de50de38f577c66'
  file: contracts/Pool.sol
  line: 232
  has: 'deposit{value: BEACON_AMOUNT}(pendingValidatorPubKey'
  says: "the pool deposits 32 ETH on the next key in line"
  for: [what, notes]
- id: set-governor
  source: '0x40b45c2a9b30927292db21625de50de38f577c66'
  file: contracts/Pool.sol
  line: 340
  has: 'function setGovernor(address newGovernor) external virtual governorOwnerOrSuper {'
  says: "the governor or the owner names another governor"
  for: [action, justification, notes]
- id: governor
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  fn: governor()(address)
  is: '0x0f634e32e4abf454ce4e624000e7daa20fb1a968'
  says: "the governor's account"
  for: [what, evidence-1, notes]
- id: governor-key
  code: '0x0f634e32e4abf454ce4e624000e7daa20fb1a968'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: governor-sent
  nonce: '0x0f634e32e4abf454ce4e624000e7daa20fb1a968'
  min: 800
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: line
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  fn: getPendingValidatorCount()(uint256)
  is: 96
  says: "96 validator keys wait in line"
  for: [notes]
- id: team
  source: '0x40b45c2a9b30927292db21625de50de38f577c66'
  file: contracts/interfaces/IPool.sol
  line: 4
  has: 'Everstake Staking Module'
  says: "the verified source names Everstake"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-everstake-output.txt'
  says: "on a fork, the governor puts the attacker's key first and a user's 32 ETH go to it"
  for: [what, evidence-2, justification, notes]
- id: run-key
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-everstake-key-output.txt'
  says: "on a fork, with the secret of the next key in line alone, a user's 32 ETH go to the attacker's validator"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This pool stakes its users' ETH on validator keys that wait in line. One account, the governor, sets that line. An attacker who forges its key puts in keys he registered first with his own withdrawal address, and new stake sent to them is his.

## Evidence

- [The pool](https://etherscan.io/address/0x40b45c2a9b30927292db21625de50de38f577c66#code) lets its governor, a plain account, replace any validator key that waits in line.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-everstake-output.txt) of block 26,556,700, the governor put the attacker's key first, and a user's 32 ETH went to it.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

stake takes the next key in line and deposits 32 ETH on it (line 232), with the pool's withdrawal address. The beacon chain ignores that address for a key that already has one. replacePendingValidator (line 308) checks only the lengths of the new key and signature.

Rating: LOW, one known operator changes a setting: the governor itself or the owner, a Safe, names a contract as governor (line 340). The check is only who calls, so a contract works.

### Checks

- At the card's block no deposit follows from new stake: it first pays people who wait to withdraw. In a trial there, stakes of up to 32,768 ETH led to no deposit. The pool last deposited in block 26,556,762, so the run is on the state shortly before it. The route opens again when more comes in than is waiting to go out.
- A second way needs no forged account: the 96 keys in line are public, and the secret of the next one lets an attacker register it first; the next user's stake then goes to him (check `run-key`). A new governor doesn't stop that; only a proof of the withdrawal address before the deposit does. It isn't this card's issue and gets its own (#209).
- The pool holds no ETH at the block, and none waits for a validator, so `value.usd` is 0 and `whose` is empty.
- The beacon chain's part ran with the consensus spec's code. The owner Safe's own powers are on its card.
- eth_getCode at block 26,740,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x40b45c2a9b30927292db21625de50de38f577c66
- EIP-1967 admin slot at block 26,740,000: 0xd491302a6621128f4b5a6a49ce6657230732b0cb
- Sourcify for 0xd523794c879d9ec028960a231f866758e405be34: verified, name TransparentUpgradeableProxy
- Sourcify for 0x40b45c2a9b30927292db21625de50de38f577c66: verified, name Pool
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
