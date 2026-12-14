---
id: keeper-6b581546-forgeable-rewards-root
format: 2
title: "StakeWise vaults take a rewards root from six forgeable oracle keys"
status: confirmed
severity: MEDIUM
justification: "Six of eleven ECDSA oracle keys forge a rewards root; each vault can upgrade, so a new Keeper fixes it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-13
block: 26620000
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
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the ECDSA oracle check with a post-quantum verifier in a new Keeper, then upgrade every vault to a new implementation."
evidence_level: source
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
  for: [evidence-3, what]
- id: apply
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultState.sol
  line: 176
  has: _totalAssets = SafeCast.toUint128(newTotalAssets);
  says: a positive delta raises the vault's total assets
  for: [evidence-3, what]
- id: exit-price
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 161
  has: uint256 assets = convertToAssets(shares);
  says: an exit pays shares at the updated total assets
  for: [evidence-3, what]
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
  line: 33
  has: function _authorizeUpgrade(address newImplementation) internal view override {
  says: each vault's admin can upgrade it to a newer registered implementation
  for: [action, notes]
- id: author
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/Keeper.sol
  line: 16
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for: [project]
- id: oseth-assets
  call: '0x2a261e60fb14586b474c208b1b7ac6d0f5000306'
  fn: totalAssets()(uint256)
  is: '142505903459618545878732'
  says: the osToken controller counted 142,505.9 ETH of vault assets at the block
  for: [notes]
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
related:
- keeper-6b581546-rotate-signer-before-migrating
- consolidationschecker-033e5bae-consolidation-quorum
---

## What happens

StakeWise's Keeper sets the rewards root every vault harvests against, after recovering six of eleven oracle ECDSA
signatures. A quantum computer that forges six oracle keys publishes its own root, and the vaults' share price and
exits follow it.

## Evidence

- [KeeperOracles](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle
  signature with ECDSA and requires the signer to be a listed oracle.
- [KeeperRewards.updateRewards](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) checks
  six signatures over the rewards root and stores it for harvests to prove against.
- [VaultState](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code) adds a harvest's delta to
  total assets, and an exit converts shares at that value.

## Reviewer notes

### Mechanism

KeeperOracles._verifySignatures (contracts/keeper/KeeperOracles.sol, lines 91-110) hashes the EIP-712 message, recovers
each required signature with ECDSA (line 99), and requires every recovered address to be a listed oracle in ascending
order (line 102). KeeperRewards.updateRewards (line 83) calls it with rewardsMinOracles (lines 94-95) over the rewards
root, IPFS hash, avgRewardPerSecond, timestamp and nonce, then stores the root (line 111), advances the nonce (line 116)
and sets the osToken average reward rate (line 119). KeeperValidators.updateExitSignatures (line 80) checks the same
quorum over an exit-signatures hash (lines 93-94), so a forged quorum also replaces the pre-signed exits a vault holds.

A vault's updateState (VaultState.sol line 114) calls _harvestAssets, which asks the Keeper for the delta (VaultMev.sol
line 48). The Keeper checks the caller's Merkle proof against rewardsRoot (KeeperRewards.sol lines 179-190) and returns
the reward minus the vault's last recorded assets (line 198). VaultState._processTotalAssetsDelta adds a positive delta
to _totalAssets (line 176), and an exit converts shares with convertToAssets (VaultEnterExit.sol line 161): an inflated
root pays an exiting holder more than the vault earned, and a deflated one takes the same from everyone else.

The Keeper is not a proxy and has no upgrade function. Its owner (a Safe at the block) can add or remove oracles and set
the quorums (KeeperOracles.sol line 32, KeeperRewards.sol line 222), but no setting replaces the ECDSA check. The vaults
hold the Keeper's address as an immutable (VaultImmutables.sol line 15, assigned at line 29), so the fix is a new Keeper
plus a new vault implementation that each vault's admin installs through the UUPS upgrade (VaultVersion.sol line 33):
several parties and a new deployment, hence MEDIUM.

### Checks

- Read at block 26,620,000: rewardsMinOracles 6, validatorsMinOracles 6, totalOracles 11, rewardsNonce 2,219, owner
  0x144a98cb1cdbb23610501fe6108858d9b7d24934, a Safe proxy.
- The vault proxy 0xac0f906e433d58fa868f936e8a43230473652885 is registered in VaultsRegistry, delegates to
  0xf113bfd6423291b1dd2ca76f897bff54456e7c88 at the block, and that implementation's code embeds the Keeper's address;
  its Keeper record reads nonce 2,219 and 19,120.5 ETH.
- Ruled out: the owner can change the committee and quorums but not the scheme, and the Keeper cannot be upgraded.
- Ruled out: approveValidators alone moves no vault funds (deposit data pays the vault's own withdrawal credentials);
  the rewards root is the path to the assets.
- Scale: the osToken controller counted 142,505.9 ETH of vault assets at the block.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000; mechanism and checks read from the verified source
  and the chain at that block.
- 2026-12-14: #2532: confirmed by a second reader (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
