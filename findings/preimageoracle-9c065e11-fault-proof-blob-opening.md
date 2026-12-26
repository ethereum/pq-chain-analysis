---
id: preimageoracle-9c065e11-fault-proof-blob-opening
format: 2
title: Cyber and Funki fault proofs accept KZG-checked blob values if blobs are used
status: confirmed
severity: MEDIUM
justification: "The batcher posts no blob, but its stolen key can, and the chain reads it; only a new fault-proof program ends that."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c065e11870b891d214bc2da7ef1f9ddfa1be277#code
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
evidence_level: source
checks:
- id: loader
  selector: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  file: src/cannon/PreimageOracle.sol
  lines: [291, 307]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  file: src/cannon/PreimageOracle.sol
  lines: [319, 338]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  file: src/cannon/PreimageOracle.sol
  lines: [111, 124]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0x5fe03a12c1236f9c22cb6479778ddaa4bce6299c"
  file: src/cannon/libraries/MIPSSyscalls.sol
  line: 258
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: game-vm-cyber
  call: "0x924b10d37392414b0813190f01dbaf6c3322e906"
  fn: vm()(address)
  is: "0x5fe03a12c1236f9c22cb6479778ddaa4bce6299c"
  says: "Cyber's permissioned game type runs this VM"
  for: [what, evidence-2]
- id: vm-oracle-cyber
  call: "0x5fe03a12c1236f9c22cb6479778ddaa4bce6299c"
  fn: oracle()(address)
  is: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned-cyber
  call: "0x924b10d37392414b0813190f01dbaf6c3322e906"
  fn: proposer()(address)
  is: "0xaa0f8c544a9dbbb8737197455d7e249a1fa899ab"
  says: "Cyber's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected-cyber
  call: "0x1d59bc9fce6b8e2b1bf86d4777289ffd83d24c99"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Cyber's portal trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use-cyber
  logs: "0xacc66304d26a01a9bd60d0584dcedbacec8e10e0"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586001
  to: 26588000
  min: 1
  says: "Cyber's factory created dispute games in the days before the block"
  for: [justification, notes]
- id: batcher-cyber
  call: "0x5d1f4bbaf6d484fa9d5d9705f92de6063bff6055"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000002f8fd76923e2b0d0ba8f9c1a52a365cc6e7c040f"
  says: "Cyber's SystemConfig names its batcher"
  for: [notes, evidence-3]
- id: batch-cyber
  tx: "0xd48a3b65de65d548bb1f9ee4b698d85f9162bf6a0fd839f204ad2687771efa71"
  to: "0xff00000000000000000000000000000000001d88"
  ok: true
  says: "a batch to Cyber's inbox shortly before the block, sent by that batcher as a type-2 transaction (linked page)"
  for: [evidence-3, notes, action]
- id: game-vm-funki
  call: "0x63a70bb5e1c613b5d2fca1dac70c1408a271c0be"
  fn: vm()(address)
  is: "0x5fe03a12c1236f9c22cb6479778ddaa4bce6299c"
  says: "Funki's permissioned game type runs this VM"
  for: [what, notes]
- id: vm-oracle-funki
  call: "0x5fe03a12c1236f9c22cb6479778ddaa4bce6299c"
  fn: oracle()(address)
  is: "0x9c065e11870b891d214bc2da7ef1f9ddfa1be277"
  says: "that VM's oracle is this contract"
  for: [what, notes]
- id: permissioned-funki
  call: "0x63a70bb5e1c613b5d2fca1dac70c1408a271c0be"
  fn: proposer()(address)
  is: "0xc7d3aa57b99d244f13ba49bda70c519df56f0496"
  says: "Funki's game names a proposer: only permissioned actors play it"
  for: [justification, notes]
- id: respected-funki
  call: "0x5c9c7f98ed153a2deaa981eb5c97b31744accf22"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Funki's portal trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use-funki
  logs: "0xc371fd8c4ab7f585bdca7aa19c2a680a70920c98"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26580001
  to: 26581999
  min: 1
  says: "Funki's factory created a dispute game before the block"
  for: [justification, notes]
- id: batcher-funki
  call: "0xd39a6cccfa23cb741bb530497e42ec337f1215a8"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000e840ff9bcc3de1097a8bf51bdd60b996da971208"
  says: "Funki's SystemConfig names its batcher"
  for: [notes, notes]
- id: batch-funki
  tx: "0x3dd29ab91355e5ceced90da82471dadbfccb9b009f44c8d8cd3e7587e3649c17"
  to: "0xff00000000000000000000000000000084bb84bb"
  ok: true
  says: "a batch to Funki's inbox shortly before the block, sent by that batcher as a type-2 transaction (linked page)"
  for: [notes, action]
- id: lisk-gone
  call: "0x0cf7d3706a27cce2017aeb11e8a9c8b5388c282c"
  fn: gameImpls(uint32)(address)
  args: [1]
  is: "0x0000000000000000000000000000000000000000"
  says: "Lisk's factory names no permissioned game implementation at the block"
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
- id: ecotone-cyber
  call: "0x5d1f4bbaf6d484fa9d5d9705f92de6063bff6055"
  fn: "scalar()(uint256)"
  is: 452312848583266388373324160190187140051835877600158453279131187535205629953
  says: "Cyber's fee settings use the Ecotone format (first byte 1)"
  for: [notes]
- id: ecotone-funki
  call: "0xd39a6cccfa23cb741bb530497e42ec337f1215a8"
  fn: "scalar()(uint256)"
  is: 452312848583266388373324160190187140051835877600158453279131187535205629953
  says: "Funki's fee settings use the Ecotone format (first byte 1)"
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
  note: "tools/verify_card.py, another model, from --prepare: KZG-gated y storage read by Cyber's and Funki's respected permissioned game VM 0x5fe0; both create games and post calldata batches just before the block"
  claims: "07f76fd8ddb96c0b5999ccfc8824d4d7431185ae58caca7c77e1d77b3fd4e312"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the rollup node reads every blob the batcher's account sends after Ecotone, with no option to refuse them, and setBatcherHash stops every batch, so ending the blob path takes a new fault-proof program and prestate set by the chain's administration. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "28b562166331a3cf5a7b28ab86fba5b3a0d06e666184dd73f5635d25481d23a6"
related: [preimageoracle-9c065e11-fault-proof-precompile]
---

## What happens

The fault proofs of Cyber and Funki read L1 blob data from this contract, which stores a value once the KZG precompile accepts its opening. Their batchers post no blob, but a stolen batcher key can add one, and whoever holds the setup's secret can then store a false value for it.

## Evidence

- Lines 251-339 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x9c065e11870b891d214bc2da7ef1f9ddfa1be277) store the claimed value once precompile 0x0a accepts its KZG opening.
- Cyber's permissioned game runs a VM that reads this contract ([game](https://etherscan.io/address/0x924b10d37392414b0813190f01dbaf6c3322e906#readContract)).
- Cyber's batcher posts its batches as calldata ([a batch before the block](https://etherscan.io/tx/0xd48a3b65de65d548bb1f9ee4b698d85f9162bf6a0fd839f204ad2687771efa71)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof); nothing else checks y. The VM's step reads the stored value through `readPreimage`,
and the game's last step settles on it. With the ceremony's secret an opening for any y verifies.

Cyber (chain 7560): factory 0xacc6...10e0, portal 0x1d59...4c99, SystemConfig 0x5d1f...6055, batcher 0x2f8f...040f: 2,291
batches in the 90 days to the block, all type 2. Funki (chain 33979): factory 0xc371...0c98, portal 0x5c9c...cf22,
SystemConfig 0xd39a...15a8, batcher 0xe840...1208: 2,277 batches, all type 2 (XATU). Skate (chain 5050, factory
0xed24...3db1) also runs this VM, but its factory created no game after block 25,995,722 and its batcher's last batch
(calldata) was at block 25,995,828. Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch. These chains' calldata is an alt-DA commitment; a blob holding ordinary frames is read all the same.

### Checks

- Block 26,588,000: each of the 56 DisputeGameFactories that created games in the 90 days to block 26,438,999 (the
study's consumers list), each `gameImpls(t)`, its `vm()` and the VM's `oracle()`. Lisk's factory 0x0cf7...282c, whose game used this oracle at block 26,438,999, names no
permissioned game implementation at the block.
- Batch transaction types from XATU's transaction table; the linked batches are among them.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). A test written for this card passes a blob batch from the batcher through an alt-DA chain's data source unchanged. No chain's own node was run.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract (lead from #417).
- 2026-12-09: second reading: re-read both chains' game/VM/oracle chains and recent batches (all type 2), and that
each factory still creates games; rated LOW, because no blob is posted.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
