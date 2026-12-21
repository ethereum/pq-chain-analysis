---
id: contract-de9754fb-beacon-root-readers
format: 2
title: LiqEth's staking module stops recording validator exits at the post-quantum fork
status: candidate
severity: LOW
justification: Its proofs assume the eight-field BLS validator record; the role holder can upgrade it, so an update fixes
  it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-21
block: 26679000
contract:
  address: '0xde9754fb58ccd4d74e94da5682192e4e6ec334b0'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde9754fb58ccd4d74e94da5682192e4e6ec334b0#code
  proxy_of: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 135029
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade to an implementation whose BeaconState library proves the nine-field EIP-8530 record before the fork.
evidence_level: bytecode
sources:
- who: casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
checks:
- id: lib-calls
  bytecode: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  has: 7389c6feee6c8dc8f85d86688d8c0269c57fd5d05c5af4
  says: the implementation pushes the BeaconState library's address and delegate-calls it
  for:
  - what
  - evidence-1
- id: withdrawable-prover
  bytecode: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  has: '6397147629'
  says: the implementation calls the library's withdrawable-epoch prover
  for:
  - what
  - evidence-1
- id: exit-prover
  bytecode: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  has: 6368c8d0c3
  says: the implementation calls the library's exit-epoch prover
  for:
  - what
  - evidence-1
- id: wc-prover
  bytecode: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  has: 635f5eccad
  says: the implementation calls the library's withdrawal-credentials prover
  for:
  - what
  - evidence-1
- id: record-exit
  selector: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  fn: recordWithdrawableEpoch(uint64,uint64,uint64,uint64,bool,uint64,(bytes32[],bytes32,bytes32[])[])
  says: the implementation has recordWithdrawableEpoch
  for:
  - what
  - evidence-1
- id: sibling-exit
  source: '0xfb991a71c509c237966b6cde75e6a4f501685573'
  file: contracts/liqEth/stakingModule.sol
  lines:
  - 502
  - 510
  has: BeaconState.proveValidatorExitEpochAtTs(
  says: in the verified sibling, recordWithdrawableEpoch proves the withdrawable and exit epochs before it records an exit
  for:
  - what
  - evidence-2
- id: sibling-withdrawn
  source: '0xfb991a71c509c237966b6cde75e6a4f501685573'
  file: contracts/liqEth/stakingModule.sol
  line: 659
  has: keymgr.keyWithdrawn(id, penalty, activeTime);
  says: in the verified sibling, a recorded withdrawal is reported to the key bond manager
  for:
  - notes
- id: pubkey-48
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: contracts/liqEth/BeaconState.sol
  line: 71
  has: require(pubkey.length == 48, "pubkey must be 48 bytes");
  says: the family's verified BeaconState library builds the key leaf from a 48-byte BLS key
  for:
  - what
  - evidence-2
- id: field-offsets
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: contracts/liqEth/BeaconState.sol
  lines:
  - 17
  - 29
  has: uint256 constant VALIDATOR_WITHDRAWABLE_EPOCH_OFFSET = 224;
  says: the family's library fixes each field's offset in today's eight-field record
  for:
  - what
  - evidence-2
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root
    and nine fields
  for:
  - what
  - evidence-2
- id: authority
  call: '0xde9754fb58ccd4d74e94da5682192e4e6ec334b0'
  fn: authority()(address)
  is: '0xb8fb7dba2de501c94eab723fa48679f698a39aa4'
  says: the proxy's access is governed by this AccessManager
  for:
  - justification
  - action
  - evidence-3
- id: upgrade-role
  call: '0xb8fb7dba2de501c94eab723fa48679f698a39aa4'
  data: '0x6d5115bd000000000000000000000000de9754fb58ccd4d74e94da5682192e4e6ec334b04f1ef28600000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: upgradeToAndCall on the proxy needs role 0, the manager's admin role
  for:
  - justification
  - action
  - evidence-3
- id: admin-holder
  call: '0xb8fb7dba2de501c94eab723fa48679f698a39aa4'
  data: '0xd1f856ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000008c45bee8f1d72be98208d59b6f316caee8ef5a52'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the deployer account holds the admin role with no execution delay
  for:
  - justification
  - action
  - evidence-3
- id: holder-eoa
  code: '0x8c45bee8f1d72be98208d59b6f316caee8ef5a52'
  is: empty
  says: the admin role's holder is an account without code
  for:
  - justification
  - evidence-3
- id: holder-live
  nonce: '0x8c45bee8f1d72be98208d59b6f316caee8ef5a52'
  min: 239
  says: the holder has sent 239 transactions, so it is live
  for:
  - justification
  - evidence-3
- id: upgrade-fn
  selector: '0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has the UUPS upgrade function
  for:
  - action
  - evidence-3
- id: restricted-upgrade
  source: '0xfb991a71c509c237966b6cde75e6a4f501685573'
  file: contracts/liqEth/LiqEthManaged.sol
  line: 19
  has: function _authorizeUpgrade(address newImplementation) internal override restricted onlyProxy {}
  says: in the family's verified code, an upgrade is restricted through the AccessManager
  for:
  - justification
  - evidence-3
- id: not-paused
  call: '0xde9754fb58ccd4d74e94da5682192e4e6ec334b0'
  fn: paused()(bool)
  is: false
  says: the module is not paused at the block
  for:
  - notes
---

## What happens

This staking module records validator exits and withdrawals only on beacon-state proofs from a linked library built for today's eight-field record with a 48-byte BLS key. After EIP-8530 those proofs stop verifying, so recording stops until the module is upgraded.

## Evidence

- The [implementation](https://etherscan.io/address/0x921821c9eb23528b2ebcf91421f4bddcbbf6d45e#code) delegate-calls the BeaconState library from
  recordWithdrawableEpoch and other functions, for its withdrawable-epoch, exit-epoch and withdrawal-credentials provers.
- The family's [verified library](https://etherscan.io/address/0x29719e8e76c52f5fd4888df401579859c305f2df#code) proves fields at fixed offsets of today's
  record from a 48-byte key; under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record has nine fields and a 32-byte key.
- Its [AccessManager](https://etherscan.io/address/0xb8fb7dba2de501c94eab723fa48679f698a39aa4#code) lets the admin role upgrade the module; the deployer
  account holds that role with no delay and is live.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x921821c9 (unverified), which pushes the library 0x89c6feee and delegate-calls it 11
times. Before each call it pushes a prover's selector: the withdrawable-epoch, exit-epoch, slashed and withdrawal-
credentials provers of today's eight-field record (bytecode checks), and balance provers. recordWithdrawableEpoch
(selector check) reaches five of these calls, the same five proofs the verified sibling StakingModuleV2 makes there
(stakingModule.sol 502-542), where a recorded withdrawal then reaches the key bond manager (line 659). The family's
verified BeaconState library fixes each field's offset and builds the key leaf from 48 bytes (lines 17-29, 71); under
EIP-8530 the record gains vrf_root as its second field and a 32-byte key, so these proofs stop verifying at the fork
and the module stops recording exits and withdrawals. Upgrades are UUPS and restricted through the AccessManager
(LiqEthManaged.sol 19); upgradeToAndCall needs role 0, which the live deployer account holds with no delay, so an
upgrade to a nine-field library fixes it: LOW by the protocol-change table.

### Checks

- Block 26,679,000; the library address of the old entry (removed as never used alone) is what this proxy calls.
- paused() is false: the recording path is live.
- Ruled out: the balance provers alone, which read the balances list, not the record; the card claims only the
  record's field provers.
- The ETH arrives from 0x21b339ed, another LiqEth proxy under the same AccessManager, by internal transfers (blocks
  26,644,428, 26,657,975, 26,673,529, as read on #3862); its implementation is unverified.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26679000 and judged on task #4214 (finding moved from the
  library 0x89c6feee to the proxy that runs it).

### Questions

- Whose is the 90.82 ETH: users' staked ETH or the operator's? A narrow read does not settle it; the sender's code is
  unverified.
