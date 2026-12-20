---
id: contract-89c6feee-beacon-root-readers-3713
format: 2
title: Second BeaconState prover rejects every field proof once keys turn post-quantum
status: candidate
severity: MEDIUM
justification: The field proofs stop at the fork; the library is immutable and only a redeployment can replace it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c#code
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
evidence_level: bytecode
checks:
- id: wc-prover
  selector: '0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c'
  fn: proveValidatorWithdrawalCredentialsAtTs(uint64,bytes32[],bytes32,bytes32[],uint256,bytes32)
  says: the code dispatches the withdrawal-credentials prover, a function of today's record
  for:
  - what
  - evidence-1
- id: withdrawable-prover
  selector: '0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c'
  fn: proveValidatorWithdrawableEpochAtTs(uint64,bytes32[],bytes32,bytes32[],uint256,uint64)
  says: the code dispatches the withdrawable-epoch prover, the record's eighth field today
  for:
  - what
  - evidence-1
- id: root-prover
  selector: '0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c'
  fn: rootAt(uint64)
  says: the code dispatches the EIP-4788 root reader the provers anchor to
  for:
  - what
- id: sha256-site
  bytecode: '0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c'
  has: '60025afa'
  says: the runtime code holds the push-0x02-gas-staticcall shape of a sha256 precompile call
  for:
  - what
  - evidence-2
- id: beacon-roots-constant
  bytecode: '0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c'
  has: '0f3df6d732807ef1319fb7b8bb8522d0beac025afa'
  says: the EIP-4788 beacon-roots address sits in the runtime code with the root staticcall right after it
  for:
  - what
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
related:
- beaconstate-29719e8e-beacon-root-readers-3713
---

## What happens

A second deployment of the BeaconState proof library: one prover per field of a beacon validator's record, each anchored to an EIP-4788 beacon block root. It builds the key leaf from a 48-byte BLS key. After EIP-8530 a record has nine fields and a 32-byte key, so every proof stops verifying.

## Evidence

- The [code](https://etherscan.io/address/0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c#code) dispatches the withdrawal-credentials and withdrawable-epoch provers and the EIP-4788 root reader of the BeaconState family.
- The [code](https://etherscan.io/address/0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c#code) calls the sha256 precompile with the pair-hash shape and pushes the beacon-roots address as a call target.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

Same ABI as the verified BeaconState library 0x29719e8e (its related card): the dispatch table holds all seven proveValidator*AtTs selectors and rootAt (each checked), and the runtime code holds the sha256 precompile call shape 60025afa (push 0x02, gas, staticcall) twice and the PUSH19 beacon-roots address once. No SSTORE anywhere: the provers are pure verifiers; whatever their callers gate on the answers stops with them. The selector names resolve against the signatures proveValidatorWithdrawalCredentialsAtTs(uint64,bytes32[],bytes32,bytes32[],uint256,bytes32) and proveValidatorWithdrawableEpochAtTs(uint64,bytes32[],bytes32,bytes32[],uint256,uint64), the functions of the verified sibling whose source shows them proving single fields of the eight-field record against the EIP-4788 root, with the key leaf hashed from 48 bytes. Under the pq feature the record has nine fields with a 32-byte XMSS key and vrf_root second, so the leaf and every field offset stop matching the chain. The two deployments differ in code (5,875 against 6,583 bytes) but share the ABI and the deployer; neither is a copy of the other's exact code. Its callers are not known from this scan — an open question below.

### Checks

- eth_getCode at block 26,660,000: 5,875 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x89c6feee6c8dc8f85d86688d8c0269c57fd5d05c: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the unverified code as bytecode: the eight BeaconState selectors (computed from their signatures) are each present in the dispatch table, the sha256 call shape 60025afa appears twice, the PUSH19 beacon-roots address once, and no SSTORE opcode appears. Judged against the verified sibling's source (beaconstate-29719e8e), which shows what these functions prove.
- Found from the beacon-roots code scan: the address was created at block 26,056,081 by 0x8c45bee8f1d72be98208d59b6f316caee8ef5a52 through the factory 0x0000000000ffe8b47b3e2130213b802212439497. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### Questions

- Who calls this prover, and what do they gate on its answers? The scan sees deployed code, not traces.
- In use? It would be shown by no runtime code pushing this address for a DELEGATECALL (a code-store search) and no trace calling it; neither is read here.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3713.
- 2026-12-19: #3771: kept a candidate.
