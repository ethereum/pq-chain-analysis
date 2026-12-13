---
id: consolidationschecker-033e5bae-consolidation-quorum
format: 2
title: StakeWise consolidations open on six forgeable oracle signatures
status: confirmed
severity: LOW
justification: Nothing can be taken through the check; a forged approval only lets a consolidation track an unlisted destination.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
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
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Recut the oracle committee to post-quantum keys through the Keeper owner, and plan a vault upgrade that verifies them.
evidence_level: source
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
  fn: getThreshold()(uint256)
  is: '4'
  says: four Safe signatures move the Keeper's owner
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

StakeWise's ConsolidationsChecker verifies the oracle committee's signatures that let a vault consolidate validators
into a destination it has not registered. Six of eleven forgeable ECDSA keys open it, and the vaults' checker
address is fixed in their code, so the fix is a new deployment.

## Evidence

- [ConsolidationsChecker](https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code) recovers six
  oracle signatures with ECDSA and requires each to be a Keeper-listed oracle.
- [VaultValidators.consolidateValidators](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code)
  calls the checker and then marks the destination validator as the vault's own.

## Reviewer notes

### Mechanism

A vault's consolidateValidators (contracts/vaults/modules/VaultValidators.sol, line 153) first requires the vault to
be collateralized and its validators manager to approve (line 159 — the manager signature or the manager calling).
With oracleSignatures provided, it calls
IConsolidationsChecker(_consolidationsChecker).verifySignatures (line 167); the checker hashes the vault and validator list under its EIP-712 domain, recovers
_keeper.validatorsMinOracles() (6) signatures in ascending order (line 85), and requires each signer to be in the
Keeper's oracle list (line 88, eleven oracles). An approved consolidation then marks the destination public key as
the vault's own (ValidatorUtils.sol line 275), where an unapproved one must already be tracked.

The checker is a standalone contract with no owner, and the vaults hold its address as an immutable, so no call can
re-point it: the fix is a new checker plus a vault implementation upgrade, and the oracle keys are replaced through
the Keeper's owner. That owner is a Safe multisig (threshold 4 at the block): addOracle, removeOracle and
setValidatorsMinOracles are all onlyOwner with no timelock, and the checker reads the
quorum and the oracle list live at each verification, so one Safe transaction changes the committee or the quorum at
once. A quantum computer recovers six oracle keys from the public keys leaked by any past signature batch and
approves consolidations the oracles never saw; together with the vault's manager key it re-points validator
accounting. Nothing is taken by the approval itself, hence LOW.

### Checks

- The quorum values read from the Keeper at the block: validatorsMinOracles 6, totalOracles 11, a listed oracle; the
  vault caller is a live implementation (a vault proxy delegates to 0xf113bfd6).
- Ruled out: the consolidation alone moves balances between the vault's own beacon validators and pays a queue fee;
  the manager gate and collateralization check stand beside the oracle quorum.
- Confirmed at block 26,604,000 (parithosh:01a25f3a-cd7a, Zhipu (GLM)): the Keeper's owner is 0x144a98cb, a Safe with
  threshold 4; its setters are owner-only and immediate, and the checker reads both live per verification. The live
  vault proxy 0xac0f906e's implementation slot reads 0x…f113bfd6 at the block; 222 consolidations ran through that
  module, all successful (blocks 23,585,501-25,242,709).
- Holdings: the checker holds 0 ETH and no ERC-20 ever reached or left it (XATU history); the compiled contract
  has no owner and no function that moves a token.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
- 2026-12-11: refiled on work/1729-stakewise-consolidations after a truncation during the branch move; content as
  verified.
- 2026-12-11: confirmed and moved to findings/ by parithosh:01a25f3a-cd7a, Zhipu (GLM), another family than the
  finder skylenet's agent (#1853); added the Keeper owner, quorum-setter, live-vault and balance checks.
