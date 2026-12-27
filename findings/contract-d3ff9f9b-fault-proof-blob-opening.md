---
id: contract-d3ff9f9b-fault-proof-blob-opening
format: 2
title: Chain 84084's fault proofs accept KZG-checked blob values if blobs are used
status: confirmed
severity: MEDIUM
justification: "The batcher is idle, but its stolen key can post a blob; nobody is shown able to remove it, so the fix is an upgrade."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc#code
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
impact: funds-loss
action: "Ship a node and fault-proof program that read no blob, and set the new prestate on the games, before KZG can be broken."
evidence_level: bytecode
primitive: kzg
checks:
- id: loader
  selector: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  bytecode: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  has: "600a5afa"
  says: "the code static-calls precompile 0x0a, the KZG point-evaluation precompile, with all remaining gas"
  for: [what, evidence-1]
- id: game-vm
  call: "0x4d8bf3d8ec6226dca62fc841ed4efe630426504d"
  fn: vm()(address)
  is: "0x99d1235481d9a6e370feed3ed3f56487ca72a447"
  says: "Chain 84084's permissioned game runs this VM"
  for: [what, evidence-2]
- id: vm-oracle
  call: "0x99d1235481d9a6e370feed3ed3f56487ca72a447"
  fn: oracle()(address)
  is: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned
  call: "0x4d8bf3d8ec6226dca62fc841ed4efe630426504d"
  fn: proposer()(address)
  is: "0x17c6d348d9af7a6216636768c1dbaa33dd36f1ed"
  says: "Chain 84084's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected
  call: "0xe154a87fb030af033845ee0f58c88956b29c3358"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Chain 84084's AnchorStateRegistry trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use
  logs: "0xb1d45b0c0e890216528d6f11f9b34477c3359db3"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586100
  to: 26588000
  min: 1
  says: "the factory created dispute games in the 1,900 blocks before the block"
  for: [justification, notes]
- id: batcher
  call: "0x9586befbee979a49daff35cca478765721e0f4ea"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000ec61f97a1ce7b31e75ed806fe5dda5f19107d042"
  says: "Chain 84084's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: batcher-silent
  nonce: "0xec61f97a1ce7b31e75ed806fe5dda5f19107d042"
  is: 0
  says: "that batcher has never sent a transaction"
  for: [evidence-3, justification, action]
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
- id: owner
  call: "0x9586befbee979a49daff35cca478765721e0f4ea"
  fn: owner()(address)
  is: "0xafe2508ca42b4653b37e758b9fbb1f953b3db4ec"
  says: "a contract owns the SystemConfig"
  for: [justification, notes]
- id: owner-cannot
  selector: "0xafe2508ca42b4653b37e758b9fbb1f953b3db4ec"
  fn: setBatcherHash(bytes32)
  absent: true
  says: "that owner contract's code does not name setBatcherHash, the setting that would remove the batcher"
  for: [justification, notes]
- id: game-settled
  call: "0x2b7fc2d82b3cb8838d79d3faa81353ca048abae1"
  fn: status()(uint8)
  is: 2
  says: "one of the newest games is settled in favour of the proposer, though no batch was ever posted"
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
  note: "tools/verify_card.py, another model, from --prepare: loadBlobPreimagePart and the static call to 0x0a are present, the respected permissioned game's VM uses this oracle, and the batcher's nonce is 0; the card says no blob is read today"
  claims: "38cca5e73f2731677a8ae4339c1ea9be27312b1090bad8e06d7521b4a39643bc"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the rollup node reads every blob the batcher's account sends after Ecotone, with no option to refuse them, and setBatcherHash stops every batch, so ending the blob path takes a new fault-proof program and prestate set by the chain's administration; its SystemConfig owner's code does not name setBatcherHash, so nobody is shown able to remove the batcher. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "dde314188fd6fd4d0fa9adceea7fcb218848da6c801036bf8d9d5bc911f7100a"
related: [contract-d3ff9f9b-fault-proof-precompile]
---

## What happens

The fault proofs of OP Stack chain 84084 load L1 blob values through this contract, which calls the KZG precompile to check them. Its batcher has never sent a transaction, but its stolen key can add a blob, and the setup's secret can then store a false value for it.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc#code) has the blob loader `loadBlobPreimagePart` and a static call to precompile 0x0a.
- The chain's permissioned game implementation runs a VM that reads this contract ([game](https://etherscan.io/address/0x4d8bf3d8ec6226dca62fc841ed4efe630426504d#readContract)).
- The batcher its [SystemConfig](https://etherscan.io/address/0x9586befbee979a49daff35cca478765721e0f4ea#readProxyContract) names has never sent a transaction.

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof). The VM's step reads the stored value through `readPreimage`, and the game's last
step settles on it. With the ceremony's secret an opening for any y verifies.

The code is not verified; the function and the 0x0a call match the verified PreimageOracle of the same
family. Chain 84084: factory 0xb1d4...9db3, AnchorStateRegistry 0xe154...3358, portal 0x1094...e609, SystemConfig
0x9586...f4ea, batcher 0xec61...d042 (nonce 0); no transaction reached its inbox 0x0092...b567 in the 90 days to the
block (XATU), while the proposer created games. Its SystemConfig belongs to an unverified council contract (0xafe2508c) whose code does not name setBatcherHash, so it is not shown that anyone can remove the batcher. If someone can, the lead's ruling on stopped chains (#209, 21:04) could make this LOW: the games settle with no batch posted. Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch.

### Checks

- Block 26,588,000: the factory's newest game (`gameAtIndex(gameCount()-1)`) and the type-1 implementation, its `vm()` and the VM's `oracle()`, as
in #417's walk; this oracle serves one chain. Re-read at this reading: `vm()`, `oracle()`, `proposer()` and
`respectedGameType()` each return exactly the card's claimed value; `batcherHash()` names the same batcher, whose
nonce is 0.
- The factory's game-creation logs, re-read in a single 1,900-block window ending at the block (the node bounds a
log read to 2,000 blocks): 3 games created, so the permissioned proposer is still active.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). No chain's own node was run.

### History

- 2026-12-09: filed from issue #630 (PQ-8 on the live OP-stack PreimageOracles) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract.
- 2026-12-09: second reading: re-read the games, the batcher and its nonce at the block; rated LOW, because no blob is posted.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
