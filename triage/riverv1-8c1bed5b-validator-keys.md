---
id: riverv1-8c1bed5b-validator-keys
format: 2
title: "A forged keeper key sends LsETH stakers' ETH to an attacker's validator"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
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

Rating: LOW, a setting ends the forged keeper: the admin can name a contract, since the check is only who calls. The listed keys stay breakable; only a proof of the withdrawal address before the full deposit ends that.

### Checks

- In the run, the listed key is swapped for a test key, which stands for its recovered secret. The beacon chain's part ran with the consensus spec's code.
- The block is the one before a real deposit. At block 26,740,000 there were 26 ETH, less than one deposit.
- `value.usd` is all the contract held at the block; 32 ETH of it was ready to stake. What the admin's keys can do is on that Safe's card.
- eth_getCode at block 26,736,021: 2,763 bytes
- EIP-1967 implementation slot at block 26,736,021: 0x0056f9ed62daa4dc3f972340c92326accddd1a9d
- EIP-1967 admin slot at block 26,736,021: 0x3a5b4db174a3cc17d8ce40c5b04272737195151b
- Sourcify for 0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549: verified, name TUPProxy
- Sourcify for 0x0056f9ed62daa4dc3f972340c92326accddd1a9d: verified, name RiverV1
- value at block 26,736,021: 58.04 ETH + 1 priced token = $90,088

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26736021.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
