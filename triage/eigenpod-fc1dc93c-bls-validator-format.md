---
id: eigenpod-fc1dc93c-bls-validator-format
format: 2
title: EigenPods cannot verify new validators once keys turn post-quantum
status: candidate
severity: LOW
justification: New restaking and slashing proofs stop at the fork; EigenLayer's beacon owner can upgrade every pod.
category: breaks-at-activation
pattern: PQ-25
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xfc1dc93c70576684ceae71213c6cbd39bd9ea16f'
  name: EigenPod
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfc1dc93c70576684ceae71213c6cbd39bd9ea16f#code
  proxy_of: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  copies: 34744
  family: '0xabfd2dfbb9f1b63da008db9f3d405ec3c11d9cf641d23724b472062fd1753584'
  upgradeable: 'yes'
  admin: '0x369e6f597e22eab55ffb173c6d9cd234bd699111'
value:
  usd: 139985
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Upgrade the EigenPod beacon to proofs of the nine-field validator record, and key validators by their new
  keys.
evidence_level: source
checks:
- id: eight-fields
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/libraries/BeaconChainProofs.sol
  line: 55
  has: uint256 internal constant VALIDATOR_FIELDS_LENGTH = 8;
  says: the proof library takes a validator record as eight fields
  for:
  - what
  - evidence-1
- id: eight-required
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/libraries/BeaconChainProofs.sol
  line: 151
  has: require(validatorFields.length == VALIDATOR_FIELDS_LENGTH, InvalidValidatorFieldsLength());
  says: a validator proof with any other number of fields is refused
  for:
  - what
  - evidence-1
- id: wc-second
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/libraries/BeaconChainProofs.sol
  line: 59
  has: uint256 internal constant VALIDATOR_WITHDRAWAL_CREDENTIALS_INDEX = 1;
  says: the withdrawal credentials are read as the second field
  for:
  - what
- id: beacon-roots
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/pods/EigenPod.sol
  line: 36
  has: address internal constant BEACON_ROOTS_ADDRESS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: the pod checks proofs against EIP-4788 beacon block roots
  for:
  - what
- id: wc-proof
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/pods/EigenPod.sol
  line: 478
  has: BeaconChainProofs.verifyValidatorFields({
  says: verifyWithdrawalCredentials proves each new validator's record
  for:
  - what
  - evidence-2
- id: stale-proof
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/pods/EigenPod.sol
  line: 280
  has: BeaconChainProofs.verifyValidatorFields({
  says: verifyStaleBalance proves a slashed validator's record the same way
  for:
  - what
  - evidence-2
- id: implementation
  call: '0x5a2a4f2f3c18f09179b6703e63d9edd165909073'
  fn: implementation()(address)
  is: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  says: the beacon every pod reads points at this EigenPod code
  for:
  - proxy_of
- id: beacon-owner
  call: '0x5a2a4f2f3c18f09179b6703e63d9edd165909073'
  fn: owner()(address)
  is: '0x369e6f597e22eab55ffb173c6d9cd234bd699111'
  says: this account can upgrade the beacon, and with it every pod
  for:
  - admin
  - upgradeable
  - justification
  - action
- id: pod-withdraw
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/pods/EigenPod.sol
  line: 390
  has: function withdrawRestakedBeaconChainETH(
  says: the pod's ETH leaves only through the pod manager's withdrawal, to the staker the delegation manager names
  for:
  - whose
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key,
    vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eigenpod-da3a73f0-bls-validator-format
---

## What happens

An EigenPod restakes the validators whose withdrawal credentials point at it. It proves each new validator, and each slashing, from a beacon block root with the record read as eight fields. After EIP-8530 a record has nine fields, so no new validator can be restaked and no slashing proven.

## Evidence

- The pod's [proof library](https://etherscan.io/address/0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868#code) refuses a validator record that is not exactly eight fields.
- The [pod](https://etherscan.io/address/0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868#code) proves new validators' withdrawal credentials, and stale balances after a slashing, with that library.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

The same code family as 0xda3a73f0e56b6f97204031f278f43d2175b6f50d (the same code), whose reviewed card (eigenpod-da3a73f0-bls-validator-format) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check active-validators and what rests on it (notes), because it gives FAIL: 1801.
- Left out with those parts: check checkpoint-balances.
- Left out with those parts: check owner-code.
- Left out with those parts: check manager-beacon.
- Left out with those parts: check pods.

### History

- 2026-12-30: Written by script from the reviewed card of the same code (eigenpod-da3a73f0-bls-validator-format), by tools/copies.py; no reader has read this address.
