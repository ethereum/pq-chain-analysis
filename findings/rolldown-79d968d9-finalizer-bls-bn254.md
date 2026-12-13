---
id: rolldown-79d968d9-finalizer-bls-bn254
format: 2
title: Gasp's Rolldown pays withdrawals proven against BN254 BLS-signed roots
status: confirmed
severity: MEDIUM
justification: Forged operator BLS signatures store a false root that pays out the bridge; the fix is a new checker or upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca"
  name: "Rolldown"
  project: gasp
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca#code
  proxy_of: "0xeafc65d0d179fe354b71accc4997124ea98fb0fd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x00c62fbf897069e635d808a0c5cd4f36c33538cd"
value:
  usd: 13736
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the finalizer task manager at a post-quantum attestation checker, or upgrade Rolldown's root intake.
evidence_level: source
checks:
- id: project
  source: '0xb3a2481e98a342282c503dddfad5fd1ca123c575'
  file: FinalizerTaskManager.sol
  line: 18
  has: import {IGaspMultiRollupServicePrimitives} from "./interfaces/IGaspMultiRollupServicePrimitives.sol";
  says: the task manager that feeds Rolldown is Gasp's
  for:
  - project
- id: close
  source: '0xeafc65d0d179fe354b71accc4997124ea98fb0fd'
  file: Rolldown.sol
  line: 261
  has: _verifyRequestProof(withdrawal.requestId.id, withdrawalHash, merkleRoot, proof);
  says: a withdrawal is paid once it is proven against a stored root
  for:
  - what
  - evidence-1
- id: pay
  source: '0xeafc65d0d179fe354b71accc4997124ea98fb0fd'
  file: Rolldown.sol
  line: 283
  has: _sendERC20(withdrawal.recipient, withdrawal.tokenAddress, finalWithdrawalAmount);
  says: it pays the token and amount the withdrawal names to its recipient
  for:
  - what
  - evidence-1
  - justification
- id: update
  source: '0xeafc65d0d179fe354b71accc4997124ea98fb0fd'
  file: Rolldown.sol
  line: 432
  has: onlyRole(UPDATER_ROLE)
  says: only the updater stores new roots
  for:
  - what
  - notes
- id: updater
  call: '0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x73e573f9566d61418a34d5de3ff49360f9c51fec37f7486551670290f6285dab'
  - '0x150fe8dbb943c372f3e8c31d9c89f1e6a13cbbfd'
  is: true
  says: the finalizer task manager holds the updater role
  for:
  - what
  - evidence-2
- id: paused
  call: '0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca'
  fn: paused()(bool)
  is: false
  says: Rolldown is not paused
  for:
  - what
- id: rd
  source: '0xb3a2481e98a342282c503dddfad5fd1ca123c575'
  file: FinalizerTaskManager.sol
  line: 337
  has: rolldown.update_l1_from_l2(taskResponse.rdUpdate, range);
  says: the task manager writes the signed root into Rolldown
  for:
  - what
  - evidence-2
- id: sigcheck
  source: '0xb3a2481e98a342282c503dddfad5fd1ca123c575'
  file: FinalizerTaskManager.sol
  line: 446
  has: blsSignatureChecker.checkSignatures(message, quorumNumbers, referenceBlock, nonSignerStakesAndSignature);
  says: after the BLS checker accepts the operators' signature
  for:
  - what
  - evidence-2
  - justification
- id: aggr
  source: '0xb3a2481e98a342282c503dddfad5fd1ca123c575'
  file: FinalizerTaskManager.sol
  line: 89
  has: require(msg.sender == aggregator, "Auth0");
  says: only the aggregator may submit a response
  for:
  - notes
- id: tm-rd
  call: '0x150fe8dbb943c372f3e8c31d9c89f1e6a13cbbfd'
  fn: rolldown()(address)
  is: '0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca'
  says: the task manager's Rolldown is this address
  for:
  - what
  - notes
- id: tm-chk
  call: '0x150fe8dbb943c372f3e8c31d9c89f1e6a13cbbfd'
  fn: blsSignatureChecker()(address)
  is: '0xc7bf5248bd4e4e618b01414600d48530e677ca0d'
  says: the task manager checks signatures with the carded checker 0xc7bf5248
  for:
  - what
  - evidence-2
  - justification
- id: set-chk
  source: '0xb3a2481e98a342282c503dddfad5fd1ca123c575'
  file: FinalizerTaskManager.sol
  line: 144
  has: function updateBlsSignatureCheckerAddress(address _blsSignatureCheckerAddress) external onlyOwner {
  says: the task manager's owner can point it at another checker
  for:
  - action
  - notes
- id: tm-owner
  call: '0x150fe8dbb943c372f3e8c31d9c89f1e6a13cbbfd'
  fn: owner()(address)
  is: '0xfc8151f19e338c509d1f5b8c981249324014b6b7'
  says: the task manager's owner is Safe 0xfc8151f1
  for:
  - action
  - notes
- id: pa-owner
  call: '0x00c62fbf897069e635d808a0c5cd4f36c33538cd'
  fn: owner()(address)
  is: '0xfc8151f19e338c509d1f5b8c981249324014b6b7'
  says: the same Safe owns Rolldown's proxy admin
  for:
  - action
  - notes
- id: threshold
  call: '0xfc8151f19e338c509d1f5b8c981249324014b6b7'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs 4 signatures
  for:
  - notes
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: respondToRdTask (FinalizerTaskManager.sol, impl of 0x150fe8db) calls update_l1_from_l2 (line 337) after BN254 checkSignatures (line 446) meets quorum; closeWithdrawal pays proven withdrawals"
  claims: "81322d9a8dde90ccb977fbe743748f49e26e31c2ce15f53113359bdd56a3b546"
related:
- blssignaturechecker-c7bf5248-finalizer-bls-bn254
---

## What happens

Rolldown holds what users bridge to Gasp and pays withdrawals proven against roots stored by Gasp's finalizer task manager, which accepts a root once operators' BN254 BLS signatures pass. An attacker who derives enough operator keys and the aggregator's key can store a root that pays out the bridge.

## Evidence

- [Rolldown](https://etherscan.io/address/0xeafc65d0d179fe354b71accc4997124ea98fb0fd#code) pays the recipient of any withdrawal proven against a stored root.
- The [finalizer task manager](https://etherscan.io/address/0xb3a2481e98a342282c503dddfad5fd1ca123c575#code), which holds Rolldown's updater role, stores a root after the BLS checker accepts it.

## Reviewer notes

### Mechanism

closeWithdrawal checks a Merkle proof against a root in roots, then pays the withdrawal's token and amount to its recipient (or the ferry). Only UPDATER_ROLE pushes roots; the task manager 0x150fe8db holds it and calls update_l1_from_l2 in respondToRdTask once checkSignatures on the carded checker reaches the quorum threshold. respondToRdTask is open only to the aggregator, an ECDSA key. Safe 0xfc8151f1 (4 signatures) owns the task manager and Rolldown's proxy admin: it can swap the checker or upgrade Rolldown, but needs a post-quantum checker first, so MEDIUM like the checker's card.

### Checks

- eth_getCode at block 26,600,000: 2,091 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xeafc65d0d179fe354b71accc4997124ea98fb0fd
- EIP-1967 admin slot at block 26,600,000: 0x00c62fbf897069e635d808a0c5cd4f36c33538cd
- Sourcify/Blockscout for 0x79d968d9017b96f202ad4673a2c1bbbdc905a4ca: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xeafc65d0d179fe354b71accc4997124ea98fb0fd: verified, name Rolldown
- value at block 26,600,000: 2.67 ETH + 6 priced tokens = $13,736
- Activity not counted. Whether other addresses hold the updater role was not read (the role is not enumerable).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
