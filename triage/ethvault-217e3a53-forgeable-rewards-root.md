---
id: ethvault-217e3a53-forgeable-rewards-root
format: 2
title: StakeWise's EthVault pays exits on a rewards root forged oracle keys can set
status: candidate
severity: MEDIUM
justification: Six forged oracle keys could drain it; the vault's admin can upgrade it once a new Keeper exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x217e3a53e66c5fd75838645728360e1bbee6af15'
  name: EthVault
  project: stakewise
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x217e3a53e66c5fd75838645728360e1bbee6af15#code
  proxy_of: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  copies: 44
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: 'yes'
  admin: '0xaf63c354bc088e270ca753d7b4f2b9cbea43d0c0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Upgrade the vault to an implementation whose Keeper checks post-quantum oracle signatures, once StakeWise
  ships one.
evidence_level: executed
checks:
- id: recover
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 99
  has: currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);
  says: the Keeper recovers each oracle signature with ECDSA
  for:
  - what
  - evidence-1
- id: root
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperRewards.sol
  line: 111
  has: rewardsRoot = params.rewardsRoot;
  says: the signed root is the one every vault proves its rewards against
  for:
  - what
- id: quorum
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: rewardsMinOracles()(uint256)
  is: 6
  says: six oracle signatures set a root
  for:
  - what
  - evidence-1
  - justification
- id: oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: totalOracles()(uint256)
  is: 11
  says: the Keeper lists eleven oracles
  for:
  - evidence-1
- id: harvest
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultMev.sol
  line: 48
  has: (totalAssetsDelta, unlockedMevDelta, harvested) = IKeeperRewards(_keeper).harvest(harvestParams);
  says: the vault takes its gain or loss from the Keeper
  for:
  - what
  - evidence-2
- id: gain
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultState.sol
  line: 176
  has: _totalAssets = SafeCast.toUint128(newTotalAssets);
  says: a gain raises the total its shares are priced on
  for:
  - what
  - evidence-2
- id: loss
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultState.sol
  line: 166
  has: _totalAssets = SafeCast.toUint128(newTotalAssets - penalty);
  says: a loss lowers that total, so shares get cheaper
  for:
  - what
- id: pay
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 96
  has: _transferVaultAssets(msg.sender, exitedAssets);
  says: a claimed exit is paid in the vault's ETH
  for:
  - whose
  - what
- id: impl
  storage: '0x217e3a53e66c5fd75838645728360e1bbee6af15'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  says: the vault runs that implementation
  for:
  - evidence-2
- id: keeper-in
  bytecode: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  has: 6b5815467da09daa7dc83db21c9239d98bb487b5
  says: the implementation's code names this Keeper
  for:
  - what
- id: upgrade
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 33
  has: function _authorizeUpgrade(address newImplementation) internal view override {
  says: its admin can upgrade it to a registered implementation
  for:
  - justification
  - action
- id: admin
  call: '0x217e3a53e66c5fd75838645728360e1bbee6af15'
  fn: admin()(address)
  is: '0xaf63c354bc088e270ca753d7b4f2b9cbea43d0c0'
  says: the vault's admin
  for:
  - admin
  - justification
  - action
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x217e3a53e66c5fd75838645728360e1bbee6af15'
  is: 1000000000
  says: 'ETH held at the block: 0.000000001 ETH'
  for:
  - whose
  - evidence-3
- id: author
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/Keeper.sol
  line: 16
  has: '@author StakeWise'
  says: the verified Keeper names StakeWise
  for:
  - project
- id: fork-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/ea26e489652c86abaf89dfebb068426b8134397d/stakewise-vaults/run.txt
  says: "the run on this vault: 1.00 ETH in, a gain of 94% of the vault's assets"
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a257b2-46d3
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ethvault-e6d8d8ac-forgeable-rewards-root
---

## What happens

This staking vault prices its shares on rewards that StakeWise's oracles sign. Six forged ECDSA keys can report a false loss, buy shares cheaply, then report the assets back. The attacker's exit would take other stakers' ETH; there is next to none now.

## Evidence

- The [Keeper](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle signature with ECDSA and accepts a rewards root signed by six of eleven oracles.
- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) adds or subtracts whatever that root reports from the assets its shares are priced on.
- The [vault](https://etherscan.io/address/0x217e3a53e66c5fd75838645728360e1bbee6af15) holds only 0.000000001 ETH: no staker's money is there now.

## Reviewer notes

### Mechanism

The same code family as 0xe6d8d8ac54461b1c5ed15740eee322043f696c08 (code hash 0xbe9b134a80964cfc56296969a5847cf361c6e214365fb210324ada41b9c55b5a), whose reviewed card (ethvault-e6d8d8ac-forgeable-rewards-root) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,700,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (impl, admin, held) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check total and what rests on it (notes), because it gives FAIL: 1000000000.
- It holds next to nothing at the block; `whose` says whose the money it handles is: `pay` and `held`.
- Left out here: check unclaimed and what rests on it (notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000000000000000.
- Executed on a fork at block 26,700,000, on this vault. Six test keys, added by the Keeper's owner, stand for six forged oracle keys. They signed a false loss, then the assets back. A deposit of 1.00 ETH came back as 1.00 ETH at once. The gain is 94% of the under 0.0001 ETH the vault counts, staked ETH included. So little is at stake here that the run shows only how the code behaves. The same root signed by six keys that are not oracles was refused.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (ethvault-e6d8d8ac-forgeable-rewards-root), by tools/copies.py; no reader has read this address.
- 2026-12-30: the forgery executed on this vault itself, which the copy had left out (#209).
- 2026-12-30: whose is filled in as on the card it was copied from: the code shows it (#209).
- 2026-12-31: the front says that next to nothing is staked here (#209).
