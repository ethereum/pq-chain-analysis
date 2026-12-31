---
id: consolidationschecker-033e5bae-consolidation-quorum
format: 2
title: "Seven forged keys can send away the ETH staked in StakeWise vaults"
status: confirmed
severity: MEDIUM
justification: "Six forged oracle keys and a vault manager's take the stake; the vault's admin can name another manager."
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
  usd: 389607278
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
  says: "the list of withdrawal addresses, with the stake of each of the eighteen vaults"
  for: [what, evidence-3, notes]
- id: stake-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/stakewise-output.txt"
  says: "on a fork, six oracle keys and the manager merge a validator into a stranger's; five oracles, or six without the manager, are refused"
  for: [what, evidence-3, justification, notes]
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
related: []
---

## What happens

This contract checks the oracle signatures on a request to merge a StakeWise vault's validators into others. Any validator may be the target. An attacker with six oracles' ECDSA keys and the vault manager's names his own, and the stake leaves over weeks. Eighteen vaults with 254,128 ETH accept that.

## Evidence

- [ConsolidationsChecker](https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code) recovers six oracle signatures with ECDSA and asks only whether each signer is one of the Keeper's eleven oracles.
- [consolidateValidators](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code) on a vault wants its manager's approval too, then accepts any target the oracles signed.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/stakewise-output.txt), six oracle keys and the manager of [the largest vault](https://etherscan.io/address/0xac0f906e433d58fa868f936e8a43230473652885) merge its validator into a stranger's. With one key fewer, the vault refuses.

## Reviewer notes

### Mechanism

A vault's consolidateValidators (VaultValidators.sol, line 153) first asks its validators manager, by signature or as the sender (line 159). With oracle signatures it then calls this checker (line 167), which recovers six signers in ascending order (line 85) and looks each up in the Keeper's list (line 88). The vault marks the target as its own (ValidatorUtils.sol, line 275) and passes the request on. Nothing compares the target's withdrawal address with the vault's, so the stake can go to a validator that pays somebody else.

Rating: MEDIUM. Each vault's admin can end this route for its vault alone, by naming a manager that is a contract with a post-quantum check. The oracle list can't: an oracle is always an ECDSA key. New checkers need a new vault version from StakeWise and an upgrade by each admin.

### Checks

- The other seventeen vaults with 300 ETH or more: version 5, whose code names this checker. The run covers one. Three older vaults (46,506 ETH) have no such function.
- `value.usd` is the staked ETH of the eighteen vaults. The checker itself holds nothing. The vaults' own cards describe another route, through a forged rewards root.
- How fast it goes, by the consensus spec, since a fork can't run the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs two to four days more. An accepted request can't be taken back. A vault's admin can stop further requests by naming another manager.
- In the run the manager sends the request itself, which stands for its forged key; the oracles' signatures are real ones by test keys the Keeper's owner added.
- The Keeper's owner is a Safe whose only owner has been the dead address since block 26,700,000 at the latest. It acts through a module, RealityModuleERC20, which carries out votes. It can change the oracles and their quorum. How long that takes wasn't read.
- An exit through the same manager needs no oracle, but brings the ETH to the vault.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
- 2026-12-11: refiled on work/1729-stakewise-consolidations after a truncation during the branch move; content as
  verified.
- 2026-12-11: confirmed and moved to findings/ by parithosh:01a25f3a-cd7a, Zhipu (GLM), another family than the
  finder skylenet's agent (#1853); added the Keeper owner, quorum-setter, live-vault and balance checks.
- 2026-12-31: LOW to MEDIUM, and from liveness to funds-loss (step 1): a forged approval can name a target outside the vault, so the stake is taken; run on a fork (#209). The block moves to 26,738,500, that of the stake record.
