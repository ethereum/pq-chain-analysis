---
id: riverv1-8c1bed5b-validator-keys
format: 2
title: "A forged keeper key sends LsETH stakers' ETH to an attacker's validator"
status: confirmed
severity: LOW
justification: "New stake is taken, 32 ETH a key; Liquid Collective can name a post-quantum contract as keeper."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26736021
contract:
  address: "0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549"
  name: "RiverV1"
  project: liquid-collective
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549#code
  proxy_of: "0x0056f9ed62daa4dc3f972340c92326accddd1a9d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3a5b4db174a3cc17d8ce40c5b04272737195151b"
value:
  usd: 90088
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name a contract that checks a post-quantum signature as keeper, and prove a key's withdrawal address before the full deposit."
evidence_level: executed
checks:
- id: keeper-only
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/components/ConsensusLayerDepositManager.1.sol
  line: 103
  has: 'if (msg.sender != KeeperAddress.get()) {'
  says: "only the keeper can have the contract stake"
  for: [what, evidence-1]
- id: root
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/components/ConsensusLayerDepositManager.1.sol
  line: 111
  has: 'get_deposit_root() != _depositRoot'
  says: "the deposit root must be current; a forged keeper names the current one"
  for: [notes]
- id: keeper
  call: '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  fn: getKeeper()(address)
  is: '0x08ceb2a3e5c24968da0d7be41ffe3745bcfaf65c'
  says: "the keeper's account"
  for: [what, evidence-1, notes]
- id: keeper-key
  code: '0x08ceb2a3e5c24968da0d7be41ffe3745bcfaf65c'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: keeper-sent
  nonce: '0x08ceb2a3e5c24968da0d7be41ffe3745bcfaf65c'
  min: 700
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: ready
  call: '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  fn: getCommittedBalance()(uint256)
  is: 32000000000000000000
  says: "32 ETH of stakers' money was set aside for a validator at the block"
  for: [whose, evidence-2, notes]
- id: set-keeper
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/River.1.sol
  line: 180
  has: 'function setKeeper(address _keeper) external onlyAdmin {'
  says: "the admin names another keeper"
  for: [action, justification, notes]
- id: team
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/River.1.sol
  line: 33
  has: 'Alluvial Finance Inc.'
  says: "the verified source names Alluvial, which develops Liquid Collective"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-liquid-collective-output.txt'
  says: "on a fork, the keeper stakes 32 ETH on a listed key an attacker registered first; a stranger can't"
  for: [what, evidence-2, justification, notes]
- id: slashing-mode
  call: '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  fn: getSlashingContainmentMode()(bool)
  is: false
  says: "slashing containment mode is off at the block"
  for: [what, notes]
- id: balance-to-deposit
  call: '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  fn: getBalanceToDeposit()(uint256)
  is: 26039039328995099020
  says: "26 ETH waited to be set aside for validators at the block"
  for: [notes]
- id: later-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  at: 26740000
  is: 26039039328995099020
  says: "at block 26,740,000 the contract held 26 ETH, less than one deposit"
  for: [notes]
- id: river-admin
  call: '0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'
  fn: getAdmin()(address)
  is: '0xd745a68c705f5aa75dff528540678288ed2ad9ee'
  says: "River's admin is a Firewall"
  for: [action, justification, notes]
- id: admin-fw-admin
  call: '0xd745a68c705f5aa75dff528540678288ed2ad9ee'
  fn: getAdmin()(address)
  is: '0xe3208aa9d1186c1d1c8a5b76e794b2b68e6cb3a5'
  says: "the Firewall's admin is a Safe"
  for: [action, justification, notes]
- id: admin-safe-thr
  call: '0xe3208aa9d1186c1d1c8a5b76e794b2b68e6cb3a5'
  fn: getThreshold()(uint256)
  is: 4
  says: "that Safe acts on four signatures"
  for: [action, justification, notes]
- id: admin-safe-owners
  call: '0xe3208aa9d1186c1d1c8a5b76e794b2b68e6cb3a5'
  fn: getOwners()(address[])
  is:
  - '0x024c73b5c26c974899de791b67e700e84ff91f76'
  - '0x3a4e3df77fe58e2fb2cdc5740c1ce62a2badabef'
  - '0x355849b81da205e3d0ff8af6dae1bb06c1c84940'
  - '0x40490576a8972302002258b434a6e0be9075623f'
  - '0x256e1cd4777d0b47e530173bd78674515300631c'
  - '0x555cae74d729230cf60cc4a3e4a97ce0f1212e40'
  - '0x63baef68c57a7ba8a41a681423506ddbeead6b8f'
  says: "the seven owners of River's admin Safe; four of them make it act"
  for: [action, justification, notes]
- id: admin-fw-executor
  call: '0xd745a68c705f5aa75dff528540678288ed2ad9ee'
  fn: executor()(address)
  is: '0xde55c9dc78f985fe1502484cb98ebfab66a56b62'
  says: "the Firewall's executor is a Safe"
  for: [notes]
- id: admin-fw-exec-thr
  call: '0xde55c9dc78f985fe1502484cb98ebfab66a56b62'
  fn: getThreshold()(uint256)
  is: 2
  says: "the executor Safe acts on two signatures"
  for: [notes]
- id: admin-fw-exec-can
  call: '0xd745a68c705f5aa75dff528540678288ed2ad9ee'
  fn: executorCanCall(bytes4)(bool)
  args:
  - '0x748747e6'
  is: false
  says: "the executor cannot call setKeeper"
  for: [notes]
- id: fw-src
  source: '0xd745a68c705f5aa75dff528540678288ed2ad9ee'
  file: contracts/src/Firewall.sol
  line: 82
  has: 'if (msg.sender == _getAdmin() || (executorCanCall[msg.sig] && msg.sender == executor)) {'
  says: "only the Firewall's admin, or its executor for listed calls, gets through"
  for: [action, justification, notes]
- id: admin-only-src
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/Administrable.sol
  line: 15
  has: 'if (msg.sender != LibAdministrable._getAdmin()) {'
  says: "only River's admin calls setKeeper"
  for: [action, justification, notes]
- id: proxy-admin
  call: '0x3a5b4db174a3cc17d8ce40c5b04272737195151b'
  fn: getAdmin()(address)
  is: '0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3'
  says: "the proxy admin Firewall's admin is a Safe"
  for: [notes]
- id: proxy-safe-thr
  call: '0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3'
  fn: getThreshold()(uint256)
  is: 4
  says: "that Safe acts on four signatures"
  for: [notes]
- id: proxy-safe-owners
  call: '0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3'
  fn: getOwners()(address[])
  is:
  - '0x024c73b5c26c974899de791b67e700e84ff91f76'
  - '0x3a4e3df77fe58e2fb2cdc5740c1ce62a2badabef'
  - '0x355849b81da205e3d0ff8af6dae1bb06c1c84940'
  - '0x40490576a8972302002258b434a6e0be9075623f'
  - '0x256e1cd4777d0b47e530173bd78674515300631c'
  - '0x555cae74d729230cf60cc4a3e4a97ce0f1212e40'
  - '0x63baef68c57a7ba8a41a681423506ddbeead6b8f'
  says: "the seven owners of the proxy admin Safe; four of them make it act"
  for: [notes]
- id: proxy-fw-exec-can
  call: '0x3a5b4db174a3cc17d8ce40c5b04272737195151b'
  fn: executorCanCall(bytes4)(bool)
  args:
  - '0x748747e6'
  is: false
  says: "the proxy admin's executor cannot call setKeeper either"
  for: [notes]
- id: deposit-src
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/components/UserDepositManager.1.sol
  line: 50
  has: '_setBalanceToDeposit(BalanceToDeposit.get() + msg.value);'
  says: "ETH users deposit is added to the ETH waiting to be set aside"
  for: [whose, notes]
- id: commit-src
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/River.1.sol
  line: 641
  has: '_setCommittedBalance(CommittedBalance.get() + currentMaxCommittableAmount);'
  says: "reports set ETH aside for validators"
  for: [whose, notes]
- id: mint-src
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/River.1.sol
  line: 319
  has: 'uint256 mintedShares = SharesManagerV1._mintShares(_depositor, _amount);'
  says: "ETH deposited mints LsETH shares to the depositor"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,736,021: the keeper is one plain account, 32 ETH was committed, and River's Firewall admin is a four-of-seven Safe that can replace it."
  claims: "db86dc3d6b46f7bc16880405304cf939ada984039b5ff69a2301da67f2fce571"
related: []
---

## What happens

This contract stakes LsETH holders' ETH on keys its operators listed on chain, when one account, the keeper, says so. An attacker who recovers a listed key registers it first with his own address. With the keeper's key forged too, he has 32 ETH staked on it, and they are his.

## Evidence

- [The contract](https://etherscan.io/address/0x0056f9ed62daa4dc3f972340c92326accddd1a9d#code) stakes only when its keeper calls, and the keeper is a plain account.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-liquid-collective-output.txt), the keeper's call staked the 32 ETH that were ready on a listed key the attacker had registered first.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

depositToConsensusLayerWithDepositRoot (line 99) checks the caller (line 103) and the deposit root (line 111), takes the next listed keys of the operators the caller names and deposits 32 ETH on each, with the contract's withdrawal address. The beacon chain ignores that address for a key that has one. Listed keys are public, and a quantum computer gets the secret from the public key (BLS12-381). The root check protects only while the keeper is honest: a forged one names the root with the attacker's deposit in it.

Rating: LOW, a setting ends the forged keeper: River's admin, a Firewall whose admin is a Safe that acts on four of seven signatures, can name a contract, since the check is only who calls. Its executor, a two-signature Safe, cannot call setKeeper. The proxy's admin, another Firewall with a Safe that acts on four of seven signatures, can upgrade the code. The listed keys stay breakable; only a proof of the withdrawal address before the full deposit ends that.

### Checks

- In the run, the listed key is swapped for a test key, which stands for its recovered secret. The beacon chain's part ran with the consensus spec's code.
- The block is the one before a real deposit. At block 26,740,000 there were 26 ETH, less than one deposit. At the card's block 32 ETH was committed for a validator and 26 ETH waited to be set aside, and slashing containment mode was off.
- `value.usd` is all the contract held at the block: 58 ETH and one priced token. Deposits mint LsETH shares to the depositor, and reports set the committed balance aside.
- River's admin is the Firewall `0xd745a68c`, whose admin is the Safe `0xe3208aa9` that acts on four of seven signatures; its executor, a two-signature Safe, cannot call setKeeper. The proxy's admin is the Firewall `0x3a5b4db1`, whose admin is the Safe `0x8ee3fc0b` that acts on four of seven signatures.
- eth_getCode at block 26,736,021: 2,763 bytes
- EIP-1967 implementation slot at block 26,736,021: 0x0056f9ed62daa4dc3f972340c92326accddd1a9d
- EIP-1967 admin slot at block 26,736,021: 0x3a5b4db174a3cc17d8ce40c5b04272737195151b
- Sourcify for 0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549: verified, name TUPProxy
- Sourcify for 0x0056f9ed62daa4dc3f972340c92326accddd1a9d: verified, name RiverV1
- value at block 26,736,021: 58.04 ETH + 1 priced token = $90,088

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26736021.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; LOW stands.
