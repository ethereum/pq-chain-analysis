---
id: preimageoracle-086028bf-fault-proof-blob-opening
format: 2
title: Chain 2436000's fault proofs accept KZG-checked blob values if blobs are used
status: confirmed
severity: LOW
justification: Its batcher posts no blobs, so no blob is read today; a batcher setting keeps it so, with no contract change.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x086028bfcd378019b2c23dd37678dafa5bc7b476#code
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
impact: funds-loss
action: Keep the batcher posting calldata, not type-3 blob transactions, while the KZG setup is pre-quantum.
evidence_level: source
checks:
- id: loader
  selector: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  file: src/cannon/PreimageOracle.sol
  lines: [346, 362]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  file: src/cannon/PreimageOracle.sol
  lines: [374, 393]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  file: src/cannon/PreimageOracle.sol
  lines: [134, 147]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: game-vm
  call: "0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af"
  fn: vm()(address)
  is: "0xc493a5895f1b62c341993f7370febc390035e69f"
  says: "Chain 2436000's permissioned game runs this VM"
  for: [what, evidence-2]
- id: vm-oracle
  call: "0xc493a5895f1b62c341993f7370febc390035e69f"
  fn: oracle()(address)
  is: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned
  call: "0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af"
  fn: proposer()(address)
  is: "0x9e67a447a1f8836112a4d13b1e1231858d3fee74"
  says: "Chain 2436000's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected
  call: "0x953e23de90b2b6bfb585d2d73bae5aac42da942c"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Chain 2436000's AnchorStateRegistry trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use
  logs: "0xee36de948d4bdd8085424ccb5be071d87b133caa"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26358000
  to: 26359999
  min: 1
  says: "the factory created its newest game at block 26,359,598, inside this window"
  for: [justification, notes]
- id: batcher
  call: "0x01f58d674d93e44c12ff2d6edfe1ab499b428501"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000005386892751d427165803b7276ca91dfad472a2d0"
  says: "Chain 2436000's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: batch
  tx: "0x9c2ef6ddfe374fd502ba79e7a2232f4e10993845ba6e8002aa40b556410cd6b0"
  to: "0x00c390e988067c9ed8eeb4fcf00be7cc448b3a54"
  ok: true
  says: "a batch to Chain 2436000's inbox, sent by that batcher as a type-2 transaction (linked page)"
  for: [evidence-3, justification, action]
- id: no-blob-90d
  call: "0x01f58d674d93e44c12ff2d6edfe1ab499b428501"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000005386892751d427165803b7276ca91dfad472a2d0"
  says: "the same batcher is still the one named at the block, with no batch sent since block 26,358,046"
  for: [notes]
- id: game-unresolved
  call: "0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af"
  fn: status()(uint8)
  is: 0
  says: "the chain's newest game, created block 26,359,598, is still unresolved at the block (30-minute clocks, over a month later)"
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
  note: "tools/verify_card.py, another model, from --prepare: loadBlobPreimagePart stores y after precompile 0x0a (lines 346-393); respected permissioned game's VM names this oracle; batcher posted calldata"
  claims: "85a20a4b999e129765fbd9ef06f99c1d4470d3c7e61d75ba2fda3a29610efd27"
related: [preimageoracle-086028bf-fault-proof-precompile]
---

## What happens

The fault proofs of OP Stack chain 2436000 would read L1 blob data from this contract, which stores a value once the
KZG point-evaluation check accepts it. Its batcher posted only calldata and has gone idle; with blobs, a holder of
the setup's secret could store a false value.

## Evidence

- Lines 306-393 of the [verified source](https://eth.blockscout.com/address/0x086028bfcd378019b2c23dd37678dafa5bc7b476?tab=contract) store the claimed value once precompile 0x0a accepts its KZG opening.
- The chain's newest game runs a VM that reads this contract and names a permissioned proposer ([game](https://etherscan.io/address/0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af#readContract)).
- Its batcher posted its batches as calldata ([a batch](https://etherscan.io/tx/0x9c2ef6ddfe374fd502ba79e7a2232f4e10993845ba6e8002aa40b556410cd6b0)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof). The VM's step reads the stored value through `readPreimage`, and the game's last
step settles on it. With the ceremony's secret an opening for any y verifies. Batches sent as calldata are read by
keccak preimages instead, so this path matters only while a chain's batcher posts blobs.

Chain 2436000: factory 0xee36...3caa (3 games, all at blocks 26,355,993 to 26,359,598), AnchorStateRegistry
0x953e...942c, portal 0xe397...bb9c, SystemConfig 0x01f5...8501, batcher 0x5386...a2d0: 29 batches, all type 2, at blocks
26,356,012 to 26,358,046, and none after (XATU). The VM is not verified; its `oracle()` names this contract.

### Checks

- Block 26,588,000: the factory's newest game (`gameAtIndex(gameCount()-1)`), its `vm()` and the VM's `oracle()`, as
in #417's walk; this oracle serves one chain.
- Batch transactions from XATU's transaction table, 90 days to the block.
- The chain is idle rather than retired: the SystemConfig still names the same batcher, which has sent nothing since
block 26,358,046 (about a month before the block), and all 3 of its games (including the newest) sit unresolved
despite a 30-minute per-side clock; no blob was ever posted in the activity the card found.
- Rating: no blob is read today, and the chain's single known batcher keeps it so by a setting. LOW, as on the other
blob-opening cards.

### History

- 2026-12-09: filed from issue #630 (PQ-8 on the live OP-stack PreimageOracles) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract.
- 2026-12-09: second reading: re-read the chain's games, its batcher's activity and `status()` of its newest game; the chain is idle (no batch or resolved game since early November 2026), not retired, and never posted a blob; rated LOW at step 1.
