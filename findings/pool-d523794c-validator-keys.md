---
id: pool-d523794c-validator-keys
format: 2
title: "One forged key sends new Everstake deposits to an attacker's validator"
status: confirmed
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
- id: run-pools
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/pools.md'
  says: "the run record: new stake first pays withdrawals, stakes of up to 32,768 ETH led to none, last deposit in block 26,556,762"
  for: [notes]
- id: pause-flag
  storage: '0xd523794c879d9ec028960a231f866758e405be34'
  slot: '0x58fed418bb6e9690ec164767cdf71260bf56285e25e7af81723e255f91d08e5a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: "staking is not paused at the block"
  for: [what, notes]
- id: pool-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd523794c879d9ec028960a231f866758e405be34'
  is: 0
  says: "the pool holds no ETH at the block"
  for: [whose, notes]
- id: owner
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  fn: owner()(address)
  is: '0x482baa3f0c683dcb8d7c518cfd6fd5ad716d34c5'
  says: "the owner Safe"
  for: [action, justification, notes]
- id: superadmin
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  fn: superAdmin()(address)
  is: '0x482baa3f0c683dcb8d7c518cfd6fd5ad716d34c5'
  says: "the same Safe is the super admin"
  for: [action, justification, notes]
- id: owner-thr
  call: '0x482baa3f0c683dcb8d7c518cfd6fd5ad716d34c5'
  fn: getThreshold()(uint256)
  is: 2
  says: "the Safe acts on two signatures"
  for: [action, justification, notes]
- id: owner-owners
  call: '0x482baa3f0c683dcb8d7c518cfd6fd5ad716d34c5'
  fn: getOwners()(address[])
  is:
  - '0xf667ecb4a59ffc58458e9e415c501f23ff617f00'
  - '0x7819efb501a85885f420e4e2ada390df8c440752'
  says: "the two owners of the owner Safe; both must sign"
  for: [action, justification, notes]
- id: min-stake
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  fn: minStakeAmount()(uint256)
  is: 10000000000000000
  says: "the minimum stake is 0.01 ETH"
  for: [notes]
- id: shut
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  data: '0x3a29dbae0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  value: 32000000000000000000
  override:
    '0xd523794c879d9ec028960a231f866758e405be34':
      stateDiff:
        '0xb1399a09495aba8f00ce65d9f6b9ffcef55f684246e8fbb326c258236016cd31': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000fd'
  is: '0x000000000000000000000000000000000000000000000001bc16d674ec800000'
  says: "with the deposit contract swapped for a stub that reverts, a 32 ETH stake at the block completes without a deposit"
  for: [what, notes]
- id: shut-big
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  data: '0x3a29dbae0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  value: 2000000000000000000000000
  override:
    '0xd523794c879d9ec028960a231f866758e405be34':
      stateDiff:
        '0xb1399a09495aba8f00ce65d9f6b9ffcef55f684246e8fbb326c258236016cd31': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000fd'
  is: '0x000000000000000000000000000000000000000000000261fa56edaa4de30ab5'
  says: "with the same stub, a stake of 2,000,000 ETH at the block completes without a deposit"
  for: [notes]
- id: shut-control
  call: '0xd523794c879d9ec028960a231f866758e405be34'
  data: '0x3a29dbae0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  value: 32000000000000000000
  at: 26556700
  override:
    '0xd523794c879d9ec028960a231f866758e405be34':
      stateDiff:
        '0xb1399a09495aba8f00ce65d9f6b9ffcef55f684246e8fbb326c258236016cd31': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000fd'
  reverts: true
  says: "at block 26,556,700 the same call reverts, so the stub catches a deposit"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,740,000: the governor is one plain account, staking is open, the route is shut there, and the owner Safe of two signatures can name a new governor."
  claims: "e2519a895dfe88d26bc99d77a394896684aed8423f63431d9ac4e4f65973c744"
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

- At the card's block no deposit follows from new stake: it first pays people who wait to withdraw. With the deposit contract swapped for a stub that reverts on any call, a 32 ETH stake completes without reverting; the same call at block 26,556,700 reverts, so the stub catches a deposit. Stakes of up to 2,000,000 ETH led to no deposit. The pool last deposited in block 26,556,762, so the run is on the state shortly before it. At block 26,556,700 a user's 32 ETH stake did make a deposit (check `run-key`).
- A second way needs no forged account: the 96 keys in line are public, and the secret of the next one lets an attacker register it first; the next user's stake then goes to him (check `run-key`). A new governor doesn't stop that; only a proof of the withdrawal address before the deposit does. It isn't this card's issue and gets its own (#209).
- The pool holds no ETH at the block, and none waits for a validator, so `value.usd` is 0 and `whose` is empty. Staking is not paused, the minimum stake is 0.01 ETH, and the owner and super admin are one Safe that acts on two signatures.
- The beacon chain's part ran with the consensus spec's code.
- eth_getCode at block 26,740,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x40b45c2a9b30927292db21625de50de38f577c66
- EIP-1967 admin slot at block 26,740,000: 0xd491302a6621128f4b5a6a49ce6657230732b0cb
- Sourcify for 0xd523794c879d9ec028960a231f866758e405be34: verified, name TransparentUpgradeableProxy
- Sourcify for 0x40b45c2a9b30927292db21625de50de38f577c66: verified, name Pool
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; LOW stands.
