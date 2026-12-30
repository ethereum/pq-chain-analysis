---
id: ethvault-dbae7490-forgeable-rewards-root
format: 2
title: StakeWise's EthVault pays exits on a rewards root forged oracle keys can set
status: candidate
severity: MEDIUM
justification: Six forged oracle keys wipe out its stakers' shares; its admin can upgrade it once a new Keeper exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xdbae74906dcdbfe4fe7c296adec58863c16efbdf'
  name: EthVault
  project: stakewise
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xdbae74906dcdbfe4fe7c296adec58863c16efbdf#code
  proxy_of: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  copies: 44
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: 'yes'
  admin: '0xbf6953e026e5ae70889a357a66c341f3453ccaec'
value:
  usd: 2332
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
  storage: '0xdbae74906dcdbfe4fe7c296adec58863c16efbdf'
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
  call: '0xdbae74906dcdbfe4fe7c296adec58863c16efbdf'
  fn: admin()(address)
  is: '0xbf6953e026e5ae70889a357a66c341f3453ccaec'
  says: the vault's admin
  for:
  - admin
  - justification
  - action
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbae74906dcdbfe4fe7c296adec58863c16efbdf'
  is: 1495803435404502546
  says: 'ETH held at the block: 1.5 ETH'
  for:
  - evidence-3
  - whose
- id: author
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/Keeper.sol
  line: 16
  has: '@author StakeWise'
  says: the verified Keeper names StakeWise
  for:
  - project
- id: fee
  call: '0xdbae74906dcdbfe4fe7c296adec58863c16efbdf'
  fn: feePercent()(uint16)
  is: 10000
  says: this vault's fee is 100% of any gain
  for:
  - what
  - notes
- id: fork-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/ea26e489652c86abaf89dfebb068426b8134397d/stakewise-vaults/run.txt
  says: "the run on this vault: the false loss and its reversal leave the attacker's deposit whole and the stakers' shares worth almost nothing"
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

This staking vault prices its shares on rewards that StakeWise's oracles sign. Six forged ECDSA keys can report a false loss, then report the assets back. This vault takes any gain as its operator's fee, so the stakers' assets end up with the fee recipient.

## Evidence

- The [Keeper](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle signature with ECDSA and accepts a rewards root signed by six of eleven oracles.
- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) adds or subtracts whatever that root reports from the assets its shares are priced on.
- The [vault](https://etherscan.io/address/0xdbae74906dcdbfe4fe7c296adec58863c16efbdf) holds 1.5 ETH of stakers' money at the block.

## Reviewer notes

### Mechanism

The same code family as 0xe6d8d8ac54461b1c5ed15740eee322043f696c08 (the same code), whose reviewed card (ethvault-e6d8d8ac-forgeable-rewards-root) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,700,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (impl, admin, held) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check total and what rests on it (notes), because it gives FAIL: 2100963839489272751947.
- Whose money it is was judged from this address: `pay`, `held`.
- Left out here: check unclaimed and what rests on it (notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000000000000000.
- Executed on a fork at block 26,700,000, on this vault. Six test keys, added by the Keeper's owner, stand for six forged oracle keys. They signed a false loss, then the assets back. The vault's fee is 100% of any gain, so the restored assets go to its fee recipient as new shares. The attacker's 100 ETH came back unchanged, and the stakers' earlier shares fell to 0.05% of the 2,100.96 ETH the vault counts. The same root signed by six keys that are not oracles was refused.

### History

- 2026-12-28: first written by tools/copies.py from ethvault-e6d8d8ac-forgeable-rewards-root.
- 2026-12-30: the forgery executed on this vault itself, which the copy had left out (#209).
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
