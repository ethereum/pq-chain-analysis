---
id: beaconstate-29719e8e-beacon-root-readers-3713
format: 2
title: BeaconState prover cannot prove validator fields once keys turn post-quantum
status: candidate
severity: MEDIUM
justification: The field proofs stop at the fork; the library is immutable and only a redeployment can replace it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x29719e8e76c52f5fd4888df401579859c305f2df"
  name: "BeaconState"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x29719e8e76c52f5fd4888df401579859c305f2df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Redeploy the prover for the nine-field validator record before its callers rely on it.
evidence_level: source
checks:
- id: beacon-roots
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: BeaconState.sol
  line: 7
  has: address constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: the prover anchors every proof to an EIP-4788 beacon block root
  for:
  - what
  - evidence-1
- id: pubkey-48
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: BeaconState.sol
  line: 71
  has: require(pubkey.length == 48, "pubkey must be 48 bytes");
  says: the key leaf is built only from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: wc-offset
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: BeaconState.sol
  line: 17
  has: uint256 constant VALIDATOR_WITHDRAWAL_CREDENTIALS_OFFSET = 32;
  says: the withdrawal credentials sit at the record's second 32-byte chunk
  for:
  - what
- id: withdrawable-offset
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: BeaconState.sol
  line: 29
  has: uint256 constant VALIDATOR_WITHDRAWABLE_EPOCH_OFFSET = 224;
  says: the withdrawable epoch is addressed at its eight-field-layout offset
  for:
  - what
- id: withdrawable-prover
  source: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  file: BeaconState.sol
  line: 412
  has: function proveValidatorWithdrawableEpochAtTs(
  says: each field of the record has its own prover against the anchored root
  for:
  - what
  - evidence-2
- id: sha256-site
  bytecode: '0x29719e8e76c52f5fd4888df401579859c305f2df'
  has: '60025afa'
  says: the runtime code holds the push-0x02-gas-staticcall shape of a sha256 precompile call
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "skylenet:T-01a28edd-f170-7180-8b55-0f44ae7c15c9"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A proof library that proves single fields of a beacon validator's record — balance, pubkey, credentials, the epochs — against an EIP-4788 root. It builds the key leaf from a 48-byte BLS key at today's offsets. After EIP-8530 a record has nine fields and a 32-byte key, so every proof stops.

## Evidence

- The [library](https://etherscan.io/address/0x29719e8e76c52f5fd4888df401579859c305f2df#code) anchors each proof to the beacon root read from the EIP-4788 contract, and hashes a 48-byte key padded to 64 bytes for the key leaf.
- Each [field](https://etherscan.io/address/0x29719e8e76c52f5fd4888df401579859c305f2df#code) of the validator record has its own prover, addressed at the offsets of today's packed eight-field layout.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

The address runs a deployed Solidity library, `BeaconState` (verified on Blockscout, compiler 0.8.25). rootAt(ts) staticcalls BEACON_ROOTS (line 7) and reverts "EIP4788 read failed" without an answer (line 34). merkleizePubKey requires a 48-byte key (line 71) and returns sha256(key ++ 16 zero bytes) (line 73) — the SSZ pubkey leaf. One prover per field: proveValidatorBalanceAtTs, proveValidatorPubkeyAtTs, proveValidatorWithdrawalCredentialsAtTs, proveValidatorEffectiveBalanceAtTs, proveValidatorSlashedAtTs, proveValidatorActivationEligibilityEpochAtTs, proveValidatorActivationEpochAtTs, proveValidatorExitEpochAtTs, proveValidatorWithdrawableEpochAtTs (lines 76-452), each resolving the record's generalized index from VALIDATOR_STATUS_GINDEX (line 13) plus the validator index and the field's offset in today's packed layout — the withdrawal credentials as the second 32-byte chunk (line 17), the withdrawable epoch at offset 224 (line 29). Under the pq feature the Validator container has nine fields with a 32-byte XMSS pubkey and vrf_root second, so the key leaf, the withdrawal-credentials chunk and every field offset stop matching the chain, and no proof verifies. The library holds no funds and stores nothing (no SSTORE in the runtime code); whatever its callers gate on its answers stops with them. Its callers are not known from this scan — an open question below.

### Checks

- eth_getCode at block 26,660,000: 6,583 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x29719e8e76c52f5fd4888df401579859c305f2df: verified, name BeaconState
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Blockscout (library BeaconState, compiler 0.8.25, path contracts/liqEth/BeaconState.sol — a lead for the team, not named on the card). The runtime code holds the 60025afa byte shape (push 0x02, gas, staticcall) of a sha256 precompile call, and none of the seven proveValidator*AtTs selectors is stored to.
- Found from the beacon-roots code scan: the address was created at block 26,021,482 by 0x8c45bee8f1d72be98208d59b6f316caee8ef5a52 through the factory 0x0000000000ffe8b47b3e2130213b802212439497. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### Questions

- Who calls this prover, and what do they gate on its answers? The scan sees deployed code, not traces.
- In use? It would be shown by no runtime code pushing this address for a DELEGATECALL (a code-store search) and no trace calling it; neither is read here.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3713.
- 2026-12-19: #3771: kept a candidate.
