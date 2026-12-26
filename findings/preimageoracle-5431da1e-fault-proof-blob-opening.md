---
id: preimageoracle-5431da1e-fault-proof-blob-opening
format: 2
title: OpenLedger's fault proofs accept blob values on a KZG opening if blobs are used
status: confirmed
severity: MEDIUM
justification: "The batcher posts no blob, but its stolen key can, and the chain reads it; only a new fault-proof program ends that."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  name: "PreimageOracle"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d#code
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
  txs_90d: 0
  last:
impact: funds-loss
action: "Ship a node and fault-proof program that read no blob, and set the new prestate on the games, before KZG can be broken."
evidence_level: bytecode
checks:
- id: loader
  selector: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [291, 307]
  has: "0x0A, // point evaluation precompile address"
  says: "in the source verified for a contract with the same bytecode, a value is accepted only when the point-evaluation precompile accepts it"
  for: [what, evidence-1]
- id: stores-y
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [319, 338]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "in the source verified for a contract with the same bytecode, the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [111, 124]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "in the source verified for a contract with the same bytecode, readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  file: src/cannon/libraries/MIPSSyscalls.sol
  line: 227
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: name
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  line: 15
  has: "contract PreimageOracle is IPreimageOracle, ISemver {"
  says: "the source verified for a contract with the same bytecode declares the contract PreimageOracle"
  for: [name]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000005431da1e79ecca31714bf2e8094b24e3ce4c3e7d00000000000000000000000000000000000000000000000000000000000005b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001dea0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xf225ea99d95a90d68ed159e33ae520d69da497230f3266e5f5e987581b817d3d"
  says: "this oracle's code, its four immutable words zeroed, hashes to this"
  for: [what, evidence-1, name, notes]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000005b9bef4d8c36fb013c70d0a6f455807c6bd5270b00000000000000000000000000000000000000000000000000000000000005b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001dea0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xf225ea99d95a90d68ed159e33ae520d69da497230f3266e5f5e987581b817d3d"
  says: "the verified twin's code, the same four words zeroed, hashes to the same: the same bytecode but for its immutables"
  for: [what, evidence-1, name, notes]
- id: game-vm-ol
  call: "0xa3367661e838fcb730c010b943aac509482eec80"
  fn: vm()(address)
  is: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  says: "OpenLedger's permissioned game type runs this VM"
  for: [what, evidence-2]
- id: vm-oracle-ol
  call: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  fn: oracle()(address)
  is: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned-ol
  call: "0xa3367661e838fcb730c010b943aac509482eec80"
  fn: proposer()(address)
  is: "0x1eead7493a8ac83db677d13c9c94718851801f89"
  says: "OpenLedger's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected-ol
  call: "0xb8e235fcd9b75ac42ad794b790e0f247d06f9746"
  fn: respectedGameType()(uint32)
  is: 1
  says: "OpenLedger's portal trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use-ol
  logs: "0xb5ec2bdaa984bc96c98d1a2c6fef476231cc799c"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586001
  to: 26588000
  min: 1
  says: "OpenLedger's factory created dispute games in the day before the block"
  for: [justification, notes]
- id: batcher-ol
  call: "0x953a64f22d42009288ede75f774ee638abefaaf9"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000be5beb749e7fd2be8792140ae0ed1bb623fca63f"
  says: "OpenLedger's SystemConfig names its batcher"
  for: [notes, evidence-3]
- id: batch-ol
  tx: "0x3a61e60905b23e43e10238128040918afd631ccb9b608c08f0de1572bb393e56"
  to: "0x009e55879a79a5e2afa7bc2afe923d8e5e43fe3e"
  ok: true
  says: "a batch to OpenLedger's inbox shortly before the block, sent by that batcher as a type-2 transaction (linked page)"
  for: [evidence-3, notes, action]
- id: no-blob-recent
  call: "0x953a64f22d42009288ede75f774ee638abefaaf9"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000be5beb749e7fd2be8792140ae0ed1bb623fca63f"
  says: "the same batcher is still named at the block"
  for: [notes]
- id: blob-path
  ref: "https://github.com/ethereum-optimism/optimism/blob/a0c621361db5b5a6dcb60fd8943d485672a076b0/op-node/rollup/derive/blob_data_source.go#L122-L146"
  says: "the rollup node reads every blob its batcher's account sends to the batch inbox, whatever the chain usually posts"
  for: [what, justification, action, notes]
- id: batcher-gate
  ref: "https://github.com/ethereum-optimism/optimism/blob/a0c621361db5b5a6dcb60fd8943d485672a076b0/op-node/rollup/derive/data_source.go#L93-L119"
  says: "a batch counts when the batcher's account signed it, and transaction types newer than blobs are ignored"
  for: [justification, notes]
- id: ecotone-only
  ref: "https://github.com/ethereum-optimism/optimism/blob/a0c621361db5b5a6dcb60fd8943d485672a076b0/op-node/rollup/derive/data_source.go#L70-L78"
  says: "blobs are read from the Ecotone upgrade on; the node has no option to refuse them"
  for: [justification, action, notes]
- id: switch-test
  ref: "https://github.com/ethereum-optimism/optimism/blob/a0c621361db5b5a6dcb60fd8943d485672a076b0/op-e2e/actions/batcher/eip4844_test.go#L130-L201"
  says: "op-node's own test: one batcher key posts calldata, then a blob, and the node derives the chain from both"
  for: [notes]
- id: ecotone-ol
  call: "0x953a64f22d42009288ede75f774ee638abefaaf9"
  fn: "scalar()(uint256)"
  is: 452312848583266388373324160190187140051835877600158453279134670530344387928
  says: "OpenLedger's fee settings use the Ecotone format (first byte 1)"
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG-gated y storage (lines 291-338) read by the VM of OpenLedger's respected game type 1; games created the day before; batcher posts calldata (type-2 batch 26,587,794)"
  claims: "8d7d959414cc3701822c0d51281134c96a01a4578e71b4c71edbce9cb13227ec"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the rollup node reads every blob the batcher's account sends after Ecotone, with no option to refuse them, and setBatcherHash stops every batch, so ending the blob path takes a new fault-proof program and prestate set by the chain's administration. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "e58eb6c1b40dd159c4e676c182450ceb98931af19e31e68dfbfee2d5ee7a19f0"
related: [preimageoracle-5431da1e-fault-proof-precompile]
---

## What happens

OpenLedger's fault proofs read L1 blob data from this contract, which stores a value once the KZG precompile accepts its opening. Its batcher posts no blob, but a stolen batcher key can add one, and whoever holds the setup's secret can then store a false value for it.

## Evidence

- Lines 251-339 of the [source verified for a contract with the same bytecode](https://etherscan.io/address/0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b#code) store the claimed value once precompile 0x0a accepts its KZG opening.
- OpenLedger's permissioned game runs a VM that reads this contract ([game](https://etherscan.io/address/0xa3367661e838fcb730c010b943aac509482eec80#readContract)).
- OpenLedger's batcher posts its batches as calldata ([a batch before the block](https://etherscan.io/tx/0x3a61e60905b23e43e10238128040918afd631ccb9b608c08f0de1572bb393e56)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof); nothing else checks y. The VM's step reads the stored value through `readPreimage`,
and the game's last step settles on it. With the ceremony's secret an opening for any y verifies.

OpenLedger (chain 1612): factory 0xb5ec...799c, permissioned game type 1 (also a type 0 implementation on the same VM),
portal 0xb8e2...9746, SystemConfig 0x953a...aaf9, batcher 0xbe5b...a63f to inbox 0x009e...fe3e: 2,300 batches in the 90
days to the block, all type 2 (XATU). Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch. This chain's calldata is an alt-DA commitment; a blob holding ordinary frames is read all the same.

### Checks

- Block 26,588,000: each of the 56 DisputeGameFactories that created games in the 90 days to block 26,438,999 (the
study's consumers list), each `gameImpls(t)`, its `vm()` and the VM's `oracle()`. This oracle serves OpenLedger only.
- Batch transaction types from XATU's transaction table; the linked batch is one of them.
- Every block of the 2,000 blocks to the block that has a transaction from this batcher is type 2 (calldata); none is
type 3.
- Code: Etherscan shows this source only as a Similar Match of 0x5b9b...270b. The two run the same code but for immutable words (masked hash), so the source checks read the twin.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). A test written for this card passes a blob batch from the batcher through an alt-DA chain's data source unchanged. No chain's own node was run.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract (lead from #417).
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
- 2026-12-26: code set to bytecode: a Similar Match is not verified source.
