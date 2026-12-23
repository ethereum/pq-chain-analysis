---
id: eigenpod-da3a73f0-bls-validator-format
format: 2
title: EigenPods cannot verify new validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: New restaking and slashing proofs stop at the fork; EigenLayer's beacon owner can upgrade every pod.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xda3a73f0e56b6f97204031f278f43d2175b6f50d"
  name: "EigenPod"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda3a73f0e56b6f97204031f278f43d2175b6f50d#code
  proxy_of: "0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868"
  copies: 34744
  family: '0xabfd2dfbb9f1b63da008db9f3d405ec3c11d9cf641d23724b472062fd1753584'
  upgradeable: "yes"
  admin: "0x369e6f597e22eab55ffb173c6d9cd234bd699111"
value:
  usd: 243503
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the EigenPod beacon to proofs of the nine-field validator record, and key validators by their new keys.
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
- id: checkpoint-balances
  source: '0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868'
  file: src/contracts/pods/EigenPod.sol
  line: 134
  has: BeaconChainProofs.verifyBalanceContainer({
  says: checkpoints prove balances from the balances list, not from the validator record
  for:
  - notes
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
- id: owner-code
  code: '0x369e6f597e22eab55ffb173c6d9cd234bd699111'
  is: contract
  says: the beacon owner is a contract (a Safe)
  for:
  - notes
- id: manager-beacon
  call: '0x91e677b07f7af907ec9a428aafa9fc14a0d3a338'
  fn: eigenPodBeacon()(address)
  is: '0x5a2a4f2f3c18f09179b6703e63d9edd165909073'
  says: EigenLayer's pod manager deploys its pods against this beacon
  for:
  - notes
- id: pods
  call: '0x91e677b07f7af907ec9a428aafa9fc14a0d3a338'
  fn: numPods()(uint256)
  is: 34744
  says: the pod manager has deployed 34,744 pods
  for:
  - notes
- id: active-validators
  call: '0xda3a73f0e56b6f97204031f278f43d2175b6f50d'
  fn: activeValidatorCount()(uint256)
  is: 2975
  says: this pod has 2,975 active restaked validators
  for:
  - notes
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
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified BeaconChainProofs requires exactly eight validator fields and reads the withdrawal credentials at index 1; EigenPod's verifyWithdrawalCredentials and verifyStaleBalance both go through verifyValidatorFields against an EIP-4788 root, while checkpoints prove balances from the balances list; the pod is a beacon proxy whose UpgradeableBeacon answers owner() 0x369e6f59, a contract, and only that owner can call upgradeTo; the pinned pq spec gives the Validator a 32-byte XMSS pubkey, a vrf_root second field and nine fields, so both proof paths stop at the fork. The whose judgment is users: the pod sends ETH out only through withdrawRestakedBeaconChainETH, callable only by EigenLayer's pod manager, whose withdrawSharesAsTokens passes the withdrawing staker as the recipient. No other card covers this address."
  claims: "6b40606328b109f1f76548f1bf9e314045ffc9e75364ac1bfa9eff9ffea01440"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold as before (eight-field record, EIP-4788 roots, beacon owner a Safe); the beacon proxy_of and admin re-read unchanged."
  claims: "a2aa4afe4a6c12b9b90e3e05418954f1555560c2c63694fc58ded0afce8a1d01"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold as before (eight-field record, EIP-4788 roots, beacon owner a Safe); the beacon proxy_of and admin re-read unchanged."
  claims: "32329a52312dece3f43b5c486537c339ce5ddd1b4e61ade184cf4f338ee38ca5"
- who: "skylenet:T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold as before (eight-field record, EIP-4788 roots, beacon owner a Safe); the beacon proxy_of and admin re-read unchanged."
  claims: "8de608a9da72bb67c009fbb629b50fc9094a2478cf01ce3e8fdf9eb34180eb65"
- who: "skylenet:T-01a2a3e2-037c-7359-a632-fa2ff6cf446b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts re-ran at block 26,660,000: eight-field proof library, EIP-4788 roots, beacon owner Safe and 34,744 numPods all hold."
  claims: "b141b86b7b1d6c809f2f8f6d2193708dc3c0aba332421a852856a1ba320dcafb"
related: []
---

## What happens

An EigenPod restakes the validators whose withdrawal credentials point at it. It proves each new validator, and each slashing, from a beacon block root with the record read as eight fields. After EIP-8530 a record has nine fields, so no new validator can be restaked and no slashing proven.

## Evidence

- The pod's [proof library](https://etherscan.io/address/0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868#code) refuses a validator record that is not exactly eight fields.
- The [pod](https://etherscan.io/address/0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868#code) proves new validators' withdrawal credentials, and stale balances after a slashing, with that library.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

This address is a beacon proxy of EigenLayer's EigenPod beacon 0x5a2a4f2f, whose implementation 0x53cc2d82 is EigenPod (verified). verifyWithdrawalCredentials (EigenPod.sol 189) and verifyStaleBalance (239) both call BeaconChainProofs.verifyValidatorFields (lines 478, 280), which requires exactly VALIDATOR_FIELDS_LENGTH = 8 fields (lines 55, 151), merkleises them with sha256 and reads the withdrawal credentials at index 1 (line 59) and the pubkey hash at index 0; the block root comes from EIP-4788 (line 36). The pq feature's Validator has pubkey: XMSSPubkey (Bytes32) and vrf_root second, nine fields. So from the fork no new validator's credentials can be verified (no new restaking), and no stale-balance proof after a slashing passes. Validators verified before the fork keep being checkpointed: verifyCheckpointProofs proves balances from the balances list (line 134) and keys them by the pod's stored index. Nothing is locked; the pod's ETH leaves through checkpoints and withdrawals as before. The beacon's owner, a Safe (0x369e6f59), can upgrade every pod at once to a library for the new record.

### Checks

- eth_getCode at block 26,660,000: 846 bytes
- EIP-1967 beacon slot at block 26,660,000: beacon 0x5a2a4f2f3c18f09179b6703e63d9edd165909073, implementation() 0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868
- owner() of the beacon at block 26,660,000: 0x369e6f597e22eab55ffb173c6d9cd234bd699111
- Sourcify/Blockscout/Routescan for 0xda3a73f0e56b6f97204031f278f43d2175b6f50d: verified, name BeaconProxy
- Sourcify/Blockscout/Routescan for 0x53cc2d82e08370fe1e44a96f69cec7d5b54ae868: verified, name EigenPod
- value at block 26,660,000: 162.40 ETH + 1 priced token = $243,503; whose is users: the pod owner's withdrawn restaked ETH, paid out only by the pod manager to the staker (withdrawSharesAsTokens).
- Copies: every pod is the same beacon-proxy code (keccak of the runtime code 0xabfd2dfb…), and the pod manager's numPods reports 34,744 pods deployed; re-read for the copies task from the Xatu creation record and the manager's PodDeployed logs (13 the creation export missed), each address re-read at the block, and the beacon slot read per address, keeping only the pods behind EigenLayer's beacon 0x5a2a4f2f. This card has the most active validators (2,975) of five recent callers sampled; the other pods are its copies.
- Found from the scan for code that pushes the beacon-roots address: up to 4,708 accounts a million blocks delegatecalled this implementation, the last at block 26,659,990. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678.
- 2026-12-19: confirmed for issue #3699: checks re-read at the block, the proof paths re-read in the verified source, and whose read as users from the withdrawal paths.
