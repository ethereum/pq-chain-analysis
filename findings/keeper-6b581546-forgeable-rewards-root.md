---
id: keeper-6b581546-forgeable-rewards-root
format: 2
title: "StakeWise vaults take a rewards root from six forgeable oracle keys"
status: confirmed
severity: MEDIUM
justification: "Six of eleven ECDSA oracle keys forge a rewards root; a StakeWise vote can list vault code with a new Keeper."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6b5815467da09daa7dc83db21c9239d98bb487b5"
  name: "Keeper"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x144a98cb1cdbb23610501fe6108858d9b7d24934"
value:
  usd: 60683991
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Vote in a new Keeper with a post-quantum check and new code for every type of vault, MetaMask's included; then upgrade each vault."
evidence_level: executed
checks:
- id: recover
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 99
  has: currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);
  says: each oracle signature is recovered with ECDSA in the Keeper's own code
  for: [evidence-1, what]
- id: inset
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 102
  has: if (currentOracle <= lastOracle || !isOracle[currentOracle]) revert Errors.InvalidOracle();
  says: each recovered address must be a listed oracle, in ascending order
  for: [evidence-1, what]
- id: rewcall
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperRewards.sol
  lines: [94, 95]
  has: rewardsMinOracles,
  says: updateRewards verifies rewardsMinOracles oracle signatures over the rewards update
  for: [evidence-2, what]
- id: root
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperRewards.sol
  line: 111
  has: rewardsRoot = params.rewardsRoot;
  says: the signed root becomes the root every vault harvest proof is checked against
  for: [evidence-2, what]
- id: harvest
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperRewards.sol
  line: 198
  has: totalAssetsDelta = params.reward - lastReward.assets;
  says: a harvest returns the difference from the vault's last recorded reward
  for: [evidence-2, what]
- id: exitcall
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  lines: [93, 94]
  has: validatorsMinOracles,
  says: updateExitSignatures verifies the same oracle quorum over an exit-signatures hash
  for: [what]
- id: vault-harvest
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultMev.sol
  line: 48
  has: (totalAssetsDelta, unlockedMevDelta, harvested) = IKeeperRewards(_keeper).harvest(harvestParams);
  says: a vault takes its assets delta from the Keeper's harvest
  for: [evidence-2, what]
- id: apply
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultState.sol
  line: 176
  has: _totalAssets = SafeCast.toUint128(newTotalAssets);
  says: a positive delta raises the vault's total assets
  for: [evidence-2, what]
- id: exit-price
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 161
  has: uint256 assets = convertToAssets(shares);
  says: an exit pays shares at the updated total assets
  for: [evidence-2, what]
- id: quorum
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: rewardsMinOracles()(uint256)
  is: '6'
  says: six oracle signatures are required for a rewards root
  for: [justification, what]
- id: total-oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: totalOracles()(uint256)
  is: '11'
  says: the Keeper lists eleven oracles
  for: [what, justification]
- id: keeper-embedded
  bytecode: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  has: 6b5815467da09daa7dc83db21c9239d98bb487b5
  says: the live vault implementation's runtime code embeds this Keeper's address
  for: [notes, what]
- id: vault-live
  storage: '0xac0f906e433d58fa868f936e8a43230473652885'
  slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  is: '0x000000000000000000000000f113bfd6423291b1dd2ca76f897bff54456e7c88'
  says: a live vault proxy runs that implementation at the block
  for: [notes, what]
- id: vault-registered
  call: '0x3a0008a588772446f6e656133c2d5029cc4fc20e'
  fn: vaults(address)(bool)
  args: ['0xac0f906e433d58fa868f936e8a43230473652885']
  is: 'true'
  says: the proxy is a registered StakeWise vault
  for: [notes]
- id: owner
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: owner()(address)
  is: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  says: the Keeper's owner at the block
  for: [action, notes]
- id: owner-safe
  bytecode: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  has: a619486e
  says: the Keeper's owner is a Safe multisig proxy
  for: [notes]
- id: add-oracle
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 32
  has: function addOracle(address oracle) external override onlyOwner {
  says: only the owner replaces an oracle
  for: [action, notes]
- id: set-rewards-quorum
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperRewards.sol
  line: 222
  has: function setRewardsMinOracles(uint256 _rewardsMinOracles) external override onlyOwner {
  says: only the owner sets the rewards quorum
  for: [action, notes]
- id: vault-upgrade
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 39
  has: "!IVaultsRegistry(_vaultsRegistry).vaultImpls(newImplementation)"
  says: a vault's admin can only install code that is on StakeWise's list
  for: [justification, action, notes]
- id: author
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/Keeper.sol
  line: 16
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for: [project]
- id: approve
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  line: 60
  has: validatorsMinOracles,
  says: a new validator is approved by the same kind of oracle signatures
  for: [what, evidence-3, notes]
- id: deposit-root
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  line: 53
  has: 'if (_validatorsRegistry.get_deposit_root() != params.validatorsRegistryRoot) {'
  says: the approval must name the deposit contract's root of the moment, which forged oracles can sign too
  for: [notes]
- id: approve-quorum
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: validatorsMinOracles()(uint256)
  is: '6'
  says: six oracle signatures approve a validator
  for: [what, evidence-3, notes]
- id: register-manager
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 105
  has: '!_isValidatorsManager('
  says: the vault also wants its validators manager, so seven keys are needed
  for: [what, evidence-3, notes]
- id: own-credentials
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/libraries/ValidatorUtils.sol
  line: 89
  has: 'validatorDeposit.withdrawalCredentials = abi.encodePacked(withdrawalCredsPrefix, bytes11(0x0), address(this));'
  says: the vault names itself as the withdrawal address; for a key that already has one the beacon chain ignores this
  for: [notes]
- id: set-validators-quorum
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  line: 44
  has: 'function setValidatorsMinOracles(uint256 _validatorsMinOracles) external override onlyOwner {'
  says: the owner can raise the number of oracles that approve a validator
  for: [notes]
- id: spec-rule
  ref: "https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md"
  says: "apply_pending_deposit: a deposit for a known validator key only raises its balance"
  for: [what, evidence-3, notes]
- id: deposit-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/71e9cfdb7a8949b16e56fcc60fd117209c72e62a/validator-withdrawals/keeper-deposit-output.txt"
  says: "six oracle keys and the manager make two vaults stake on the attacker's key; with one key fewer they refuse"
  for: [what, evidence-3, justification, notes]
- id: rewards-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d63ab6d067b5513f09dfd70f9d8fc749b5730e58/eth-holders/README.md"
  says: "two forged rewards roots turn 100 ETH into 33,928 ETH at MetaMask's vault"
  for: [what, justification, notes]
- id: free-all
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/71e9cfdb7a8949b16e56fcc60fd117209c72e62a/validator-withdrawals/stakewise-unstaked.txt"
  says: "the ETH each of 21 vaults can stake at the block (wd): 39,418 ETH together"
  for: [whose, notes]
- id: free-largest
  call: '0x4fef9d741011476750a243ac70b9789a63dd47df'
  fn: withdrawableAssets()(uint256)
  is: 39325931299345500227857
  says: MetaMask's vault holds 39,326 ETH that isn't staked or owed
  for: [whose, notes]
- id: list-add
  source: "0x3a0008a588772446f6e656133c2d5029cc4fc20e"
  file: "contracts/vaults/VaultsRegistry.sol"
  line: 40
  has: "function addVaultImpl(address newImpl) external override onlyOwner {"
  says: "only the list's owner adds code to it"
  for: [justification, action, notes]
- id: list-owner
  call: "0x3a0008a588772446f6e656133c2d5029cc4fc20e"
  fn: "owner()(address)"
  is: "0x144a98cb1cdbb23610501fe6108858d9b7d24934"
  says: "the list's owner is the Keeper's owner, the Safe that carries out StakeWise's votes"
  for: [justification, action, notes]
- id: metamask-version
  call: "0x4fef9d741011476750a243ac70b9789a63dd47df"
  fn: "version()(uint8)"
  is: 1
  says: "MetaMask's vault runs version 1"
  for: [action, notes]
- id: metamask-stuck
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/71e9cfdb7a8949b16e56fcc60fd117209c72e62a/validator-withdrawals/stakewise-older-output.txt"
  says: "its admin tries each of the 42 listed versions, and the vault accepts none"
  for: [justification, action, notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a466d2ca3198bc184c9557a4e1107b0d596441db/pool-money/README.md"
  says: "68,294 accounts hold shares of MetaMask's vault, the largest 10%"
  for: [whose, notes]
- id: fee-account
  call: "0x4fef9d741011476750a243ac70b9789a63dd47df"
  fn: "feeRecipient()(address)"
  is: "0x919f14e6a47890fcdf6a365e04e116c0deab9178"
  says: "the account that gets that vault's fees"
  for: [whose, notes]
- id: fee-shares
  call: "0x4fef9d741011476750a243ac70b9789a63dd47df"
  fn: "getShares(address)(uint256)"
  args: ["0x919f14e6a47890fcdf6a365e04e116c0deab9178"]
  is: 371454715106897741005
  says: "it holds 371 of the vault's 55,742 shares, 0.7%"
  for: [whose, notes]
sources:
- who: "skylenet:T-01a272cc-411a-748e-800d-44ab97327658"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-11 oracle ECDSA recovery sets the rewards root (KeeperOracles:99, KeeperRewards:94-111); harvest delta raises vault assets and exits pay at that value; Keeper not upgradeable, vaults are"
  claims: "7c7eb059a39c500a8d5a71f5ca6eeda8b087948d0bae4df7fb102298a117c108"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix matches the node: MetaMask's v1 vault refuses all 42 listed versions, only the registry's owner (the vote Safe) adds to the list, and 68,294 holders back users; nothing else changed."
  claims: "7f8be78a588f3ae8e66c99059c68da951629881d4749395bd4b3ea6cb1b11b09"
related:
- keeper-6b581546-rotate-signer-before-migrating
- consolidationschecker-033e5bae-consolidation-quorum
- ethfoxvault-4fef9d74-forgeable-rewards-root
---

## What happens

StakeWise's vaults act on what six of eleven oracle keys sign here. Forged, those keys set a false rewards root, and vaults pay exits at its price. With a vault manager's key too, they make the vault stake its free ETH on a validator that pays the attacker.

## Evidence

- [KeeperOracles](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle signature with ECDSA and requires the signer to be a listed oracle.
- updateRewards stores the root that six oracles signed. [A vault](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code) adds its gain to total assets, and an exit pays shares at that value.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/71e9cfdb7a8949b16e56fcc60fd117209c72e62a/validator-withdrawals/keeper-deposit-output.txt), six oracle keys and the manager make a vault send all its free ETH to a validator that pays the attacker.

## Reviewer notes

### Mechanism

Rewards, six keys: _verifySignatures (KeeperOracles.sol, lines 91-110) recovers each signer (line 99). updateRewards (KeeperRewards.sol, line 83) stores the root they signed (line 111). A vault's updateState proves its gain or loss against that root (line 198) and moves its total assets by it (VaultState.sol, line 176); an exit is paid at that value (VaultEnterExit.sol, line 161). updateExitSignatures checks the same quorum.

New validators, seven keys: approveValidators (KeeperValidators.sol, line 49) takes six oracle signatures; the vault also asks its manager. The vault then deposits with its own withdrawal address, but the beacon chain keeps the address of the first valid deposit for a key. An attacker who deposits 1 ETH on his own key first gets what the vault adds. The deposit root check (line 53) stops that only while the oracles are honest: forged ones sign the root with his deposit in it.

Rating: MEDIUM. The Keeper can't be upgraded and no setting replaces ECDSA. The fix is a new Keeper and new code for the vaults, which an admin can install only once StakeWise's vote has put it on the list. MetaMask's vault, with nearly all of this ETH, takes none of the 42 versions listed today. A vote can close the second route sooner, by a validators quorum that forged keys can't meet.

### Checks

- The manager sends the second call, or anyone with its signature. Five oracles, or six without the manager, are refused. MetaMask's vault `0x4fef9d74` needs two owners of its keys manager instead, and then anyone can send.
- Who keeps the validator's withdrawal address was run with the consensus spec's code on the deposit contract's logs, not on a live beacon chain.
- `value.usd` is the ETH that 21 vaults could stake at the block, 39,418 ETH. MetaMask's vault has 39,326 of it, also counted on its own card. The staked ETH is on the card of the merge checker; a manager can order exits, so it can come back and go this way too.
- The rewards route was run on MetaMask's vault: 100 ETH became 33,928 ETH.
- Whose money: the depositors'. 68,294 accounts hold MetaMask's vault, the largest 10%. Its fee account holds 0.7%.

### History

- 2026-12-14: scaffolded at block 26620000; confirmed by a second reader (#2532).
- 2026-12-31: the notes had said that approving a validator moves no vault funds. A run shows it does. Second route, value and block added; MEDIUM and funds-loss stay.
- 2027-01-01: the fix needs a StakeWise vote, not only each vault's admin: the justification and the action had said otherwise. MEDIUM stays. Holders added (#7025).
