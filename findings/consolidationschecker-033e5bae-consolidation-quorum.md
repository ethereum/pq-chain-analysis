---
id: consolidationschecker-033e5bae-consolidation-quorum
format: 2
title: "Seven forged keys can send away the ETH staked in StakeWise vaults"
status: confirmed
severity: MEDIUM
justification: "Six forged oracle keys and one of the vault's own take the stake; a StakeWise vote can close the route."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x033e5bae5bdc459cbb7d388b41a9d62020be810f"
  name: "ConsolidationsChecker"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 430772931
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have each vault name a contract that checks a post-quantum signature as its validators manager."
evidence_level: executed
checks:
- id: recover
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 85
  has: 'currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);'
  says: each oracle signature is recovered with ECDSA in the checker's own code
  for:
  - evidence-1
  - what
- id: inset
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 88
  has: 'if (currentOracle <= lastOracle || !_keeper.isOracle(currentOracle)) {'
  says: the recovered address must be a Keeper oracle, in ascending order, or the check fails
  for:
  - evidence-1
  - what
- id: min-oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: validatorsMinOracles()(uint256)
  is: '6'
  says: six oracle signatures are required
  for:
  - what
  - justification
- id: total-oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: totalOracles()(uint256)
  is: '11'
  says: the Keeper lists eleven oracles
  for:
  - what
- id: oracle-listed
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: isOracle(address)(bool)
  args:
  - '0x624ec1141eb0c3be58b382737718852665c35cf0'
  is: 'true'
  says: the Keeper's oracle list holds the committee's keys
  for:
  - what
- id: vault-call
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 167
  has: 'IConsolidationsChecker(_consolidationsChecker).verifySignatures(address(this), validators, oracleSignatures);'
  says: a vault calls the checker to approve consolidating into an untracked destination validator
  for:
  - evidence-2
  - what
- id: manager-gate
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 159
  has: 'if (!_isValidatorsManager(validators, bytes32(validatorsManagerNonce), validatorsManagerSignature)) {'
  says: the vault also requires its validators manager, so the oracle quorum is one of two gates
  for:
  - what
- id: dest-track
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/libraries/ValidatorUtils.sol
  line: 275
  has: 'v2Validators[destPubKeyHash] = true;'
  says: an approved consolidation marks the destination validator as the vault's own
  for:
  - what
- id: project
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 13
  has: '@author StakeWise'
  says: the verified source names the team
  for:
  - project
- id: keeper-add
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperOracles.sol
  line: 32
  has: 'function addOracle(address oracle) external override onlyOwner {'
  says: only the Keeper's owner adds an oracle
  for:
  - action
  - notes
- id: keeper-quorum
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  line: 44
  has: 'function setValidatorsMinOracles(uint256 _validatorsMinOracles) external override onlyOwner {'
  says: only the Keeper's owner sets the quorum
  for:
  - action
  - notes
- id: quorum-bound
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  line: 122
  has: 'if (_validatorsMinOracles == 0 || totalOracles < _validatorsMinOracles) {'
  says: the quorum may be as high as the number of oracles, so every listed oracle can be required
  for: [justification, notes]
- id: fix-add
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: addOracle(address)()
  args: ['0x000000000000000000000000000000000000dead']
  from: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  is: []
  says: the Keeper's owner can add an address that no key signs for
  for: [justification, notes]
- id: fix-quorum
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: setValidatorsMinOracles(uint256)()
  args: [11]
  from: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  is: []
  says: the Keeper's owner can require all listed oracles
  for: [justification, notes]
- id: fix-stranger
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: setValidatorsMinOracles(uint256)()
  args: [11]
  from: '0x9999999999999999999999999999999999999999'
  reverts: true
  says: nobody else can
  for: [notes]
- id: rewards-quorum
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: rewardsMinOracles()(uint256)
  is: 6
  says: rewards have a quorum of their own, which the fix leaves alone
  for: [notes]
- id: fix-cost
  source: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  file: contracts/keeper/KeeperValidators.sol
  lines: [59, 60]
  has: '_verifySignatures( validatorsMinOracles,'
  says: new validators need the same quorum, so none can be registered while it can't be met
  for: [notes]
- id: live-read
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 50
  has: '_keeper.validatorsMinOracles(),'
  says: the checker reads the quorum from the Keeper at each verification, so a change applies at once
  for:
  - notes
- id: keeper-owner
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: owner()(address)
  is: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  says: the Keeper's owner at the block
  for:
  - action
  - notes
- id: keeper-owner-safe
  bytecode: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  has: a619486e
  says: the Keeper's owner is a Safe multisig proxy
  for:
  - notes
- id: keeper-threshold
  call: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  fn: getOwners()(address[])
  is:
  - '0x000000000000000000000000000000000000dead'
  says: that Safe's only owner is the dead address, so no key signs for it
  for:
  - notes
- id: keeper-module
  call: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xb5cf5363c3e766e64b37b2fb9554bfe8d48ed1a0'
  is: 'true'
  says: it acts through this module, a RealityModuleERC20
  for:
  - notes
- id: vault-live
  storage: '0xac0f906e433d58fa868f936e8a43230473652885'
  slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  is: '0x000000000000000000000000f113bfd6423291b1dd2ca76f897bff54456e7c88'
  says: a live vault proxy runs the implementation that calls the checker
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  is: 0
  says: the checker holds no ETH at the block
  for:
  - notes
- id: manager
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  fn: "validatorsManager()(address)"
  is: "0xacdc961c6ddee379b0771d19f08dd9e5d949d7db"
  says: "the largest vault's validators manager"
  for: [what, justification, notes]
- id: manager-key
  code: "0xacdc961c6ddee379b0771d19f08dd9e5d949d7db"
  is: empty
  says: "the manager is a plain account, so one ECDSA key acts for it"
  for: [what, justification, notes]
- id: manager-form
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: "contracts/libraries/ValidatorUtils.sol"
  line: 61
  has: "return SignatureChecker.isValidSignatureNow(validatorsManager, messageHash, signature);"
  says: "a manager that is a contract is asked through ERC-1271, so it can check a post-quantum signature"
  for: [justification, action, notes]
- id: vault-admin
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  fn: "admin()(address)"
  is: "0xf330b5fe72e91d1a3782e65eed876cf3624c7802"
  says: "the vault's admin"
  for: [justification, action, notes]
- id: manager-set
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  data: "0x754c3888000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf330b5fe72e91d1a3782e65eed876cf3624c7802"
  is: "0x"
  says: "the admin can name another manager"
  for: [justification, action, notes]
- id: manager-stranger
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  data: "0x754c3888000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator records name"
  for: [what, evidence-3, notes]
- id: stake-1
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/validators/ac0f906e.tsv"
  says: "each validator of the largest vault with its balance: 143,344 ETH together"
  for: [what, evidence-3, notes]
- id: stake-all
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/contracts.tsv"
  says: "the list of withdrawal addresses, with the stake of each of the twenty vaults"
  for: [what, evidence-3, notes]
- id: stake-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/stakewise-output.txt"
  says: "on a fork, six oracle keys and the manager merge a validator into a stranger's; five oracles, or six without the manager, are refused"
  for: [what, evidence-3, justification, notes]
- id: older-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b3feaf51498477540c1042f6cea8ecb20e366155/validator-withdrawals/stakewise-older-output.txt"
  says: "two older vaults' admins install version 5, then with six oracle keys merge to a stranger; the third refuses every listed version"
  for: [what, justification, notes]
- id: older-list
  call: '0x3a0008a588772446f6e656133c2d5029cc4fc20e'
  fn: vaultImpls(address)(bool)
  args:
  - '0xd2037ca73ed58b3f97f471ade4384ac52ee7becc'
  is: true
  says: version 5 for private vaults is on StakeWise's list, so an admin can install it without a vote
  for: [notes]
- id: older-1
  call: '0xb266274f55e784689e97b7e363b0666d92e6305b'
  fn: version()(uint8)
  is: 3
  says: the first older vault runs version 3
  for: [notes]
- id: older-1-admin
  call: '0x9ce3027b2144e02acd61be66e81d48ae482a5222'
  fn: getThreshold()(uint256)
  is: 1
  says: the admin of that vault is a Safe that acts on one signature
  for: [notes]
- id: older-2
  call: '0x4425bb38d4ca95e522f9308175ec7d8188e8284e'
  fn: admin()(address)
  is: '0x387a407a51173705d5a0eeb91b115ca5e669f02e'
  says: the admin of the second older vault
  for: [notes]
- id: older-2-key
  code: '0x387a407a51173705d5a0eeb91b115ca5e669f02e'
  is: empty
  says: that admin is a plain account, one key
  for: [notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a466d2ca3198bc184c9557a4e1107b0d596441db/pool-money/README.md"
  says: "who holds each of the 21 vaults: 1,435 accounts the largest, 8,613 the next"
  for: [whose, notes]
- id: own-1
  call: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  fn: "admin()(address)"
  is: "0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2"
  says: "this Safe runs the vault 0x47fd7ac6"
  for: [whose, notes]
- id: own-1-owners
  call: "0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2"
  fn: "getOwners()(address[])"
  is: ["0x89de27aa975f0baf0d21cc24222f19edca7d1936", "0x92a02cdc6747927b0bb28c846db7f2186afe60db"]
  says: "0x92a02cdc is one of its two owners"
  for: [whose, notes]
- id: own-1-shares
  call: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  fn: "getShares(address)(uint256)"
  args: ["0x92a02cdc6747927b0bb28c846db7f2186afe60db"]
  is: 4998026824228827081281
  says: "and holds 4,998 shares, nearly all of the vault"
  for: [whose, notes]
- id: own-2
  call: "0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6"
  fn: "admin()(address)"
  is: "0x25854e2a49a6cdaec7f0505b4179834509038549"
  says: "this Safe runs the vault 0x663a8c9e"
  for: [whose, notes]
- id: own-2-owners
  call: "0x25854e2a49a6cdaec7f0505b4179834509038549"
  fn: "getOwners()(address[])"
  is: ["0x6fbdecf45442977e9b7d15f80613edb596400144", "0x92df32b7684173727c6b7e1a84da7875dc2ecdef", "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee", "0x1578ed833d986c1188d1a998aa5fecd418bef5da"]
  says: "its four owners"
  for: [whose, notes]
- id: own-2-holder
  call: "0xb47b3eef128b436fc05786a9530a2eea68b0aea9"
  fn: "getOwners()(address[])"
  is: ["0x92df32b7684173727c6b7e1a84da7875dc2ecdef", "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee", "0x6fbdecf45442977e9b7d15f80613edb596400144"]
  says: "three of them own this Safe"
  for: [whose, notes]
- id: own-2-shares
  call: "0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6"
  fn: "getShares(address)(uint256)"
  args: ["0xb47b3eef128b436fc05786a9530a2eea68b0aea9"]
  is: 2469081601591933760099
  says: "which holds 2,469 of the vault's 8,468 shares"
  for: [whose, notes]
- id: redeem-pays
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: "contracts/vaults/modules/VaultEnterExit.sol"
  line: 96
  has: "_transferVaultAssets(msg.sender, exitedAssets);"
  says: "a vault pays ETH to a holder who gave its shares back"
  for: [whose, notes]
- id: redeem-paid
  tx: "0x9bac7cebad6f5f61ba4535683ec837350e3220ff171f37bd8fed94b560458e8a"
  ok: true
  says: "one such payment from the largest vault: 10.86 ETH, block 26,727,999"
  for: [whose, notes]
sources:
- who: "skylenet:T-01a263ab-e7a5-7169-8360-edd83918a4bf"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card reads true at block 26,604,000 and against the verified source. ConsolidationsChecker is a standalone EIP-712 verifier with no owner: it recovers the Keeper's validatorsMinOracles (6 at the block) ECDSA signatures in ascending order and requires each signer to be in the Keeper's oracle list (11). The calling vault module is live code (a vault proxy's implementation slot names it), its consolidateValidators stands behind a collateralization check and the validators-manager gate, and an approved consolidation only marks an unlisted destination as the vault's own - nothing is taken, so LOW on the quantum-exposure rubric is right and PQ-5 is the pattern."
  claims: "be1f40d7be9fda24d151028dbf0745524f81848a0b333286df7404d76a54d52c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rating line is backed: onlyOwner setters, bound at line 122, owner's simulated calls, stranger refused, quorum 6 of 11; run shows 6 oracles+manager merge, 5 or no manager refused; MEDIUM per #209."
  claims: "21b1415daba1dd3789c3fd637f5c457fff4c6d2e61b02d2198f5365192c3046e"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The whose checks hold: the table of all 21 vaults' holders, the paying line and a 10.86 ETH claim from the largest vault; operators count as users of this checker, so users covers all."
  claims: "8b19eb431645453aa1603b21a42577b2ab2e0960e3834dca811842ed6b9129f2"
related: []
---

## What happens

This contract checks the oracle signatures on a request to merge a StakeWise vault's validators into others. Any validator may be the target. An attacker with six oracles' ECDSA keys and one key of the vault names his own, and the stake leaves over weeks. Twenty vaults with 280,979 ETH allow it.

## Evidence

- [ConsolidationsChecker](https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code) recovers six oracle signatures with ECDSA and asks only whether each signer is one of the Keeper's eleven oracles.
- [consolidateValidators](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code) on a vault wants its manager's approval too, then accepts any target the oracles signed.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/stakewise-output.txt), six oracle keys and the manager of [the largest vault](https://etherscan.io/address/0xac0f906e433d58fa868f936e8a43230473652885) merge its validator into a stranger's. With one key fewer, the vault refuses.

## Reviewer notes

### Mechanism

A vault's consolidateValidators first asks its validators manager, by signature or as the sender (VaultValidators.sol, line 159). It then calls this checker (line 167), which recovers six signers (line 85) and looks each up in the Keeper's list (line 88). The vault marks the target as its own (ValidatorUtils.sol, line 275) and passes the request on. Nothing compares the target's withdrawal address with the vault's, so the stake can go to a validator that pays somebody else.

Rating: MEDIUM, because a vote of StakeWise's governance can end this route for all twenty vaults at once. The Keeper's owner, the Safe that carries out votes, can add an oracle address that no key signs for and set the validators quorum to all twelve; no set of forged keys then meets it. Rewards keep their own quorum, and an exit through a vault's manager needs no oracle, so users can still get their funds. The cost: no vault can register new validators until the vote is undone. Each vault's admin has a second fix for its own vault: a manager that is a contract with a post-quantum check.

### Checks

- The other seventeen vaults with 300 ETH or more: version 5, whose code names this checker. The run covers one. Of three older vaults, two (26,851 ETH) fall to seven keys too: in a run, one admin key installs version 5 from StakeWise's list, then the same merge passes. The third, `0x4fef9d74`, has no listed upgrade.
- Whose money: users'. 1,435 accounts hold the largest vault and 8,613 the next, and each can give its shares back for ETH (redeem-pays). About 8% of the stake is the vaults' own operators', who are users of this contract too: all of `0x47fd7ac6`, `0x663a8c9e`, `0xb144b3b2` and `0xb1e3ca42`, nearly all of `0x8216e50b`, 9% of `0xa8cb2e35`.
- `value.usd` is the staked ETH of the twenty vaults: the two older ones count because their admins need no vote. The checker itself holds nothing.
- How fast it goes, by the consensus spec, since a fork can't run the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs two to four days more.
- In the runs the manager's own call stands for its forged key; test keys sign for the oracles.
- The Keeper's owner is a Safe whose only owner has been the dead address since block 26,700,000 at the latest. It acts through RealityModuleERC20, which carries out votes; how long one takes wasn't read.

### History

- 2026-12-11: scaffolded at block 26604000; confirmed by parithosh:01a25f3a-cd7a, Zhipu (GLM).
- 2026-12-31: LOW to MEDIUM, and from liveness to funds-loss (step 1): a forged approval can name a target outside the vault, so the stake is taken; run on a fork (#209). The block moves to 26,738,500, that of the stake record.
- 2026-12-31: MEDIUM kept, on StakeWise's governance and not on the vaults' admins: a vote can raise the quorum past any forged keys (the census's ruling, #209).
- 2027-01-01: every vault's holders read, and how shares are redeemed (#7024).
