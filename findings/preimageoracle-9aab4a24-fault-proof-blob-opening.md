---
id: preimageoracle-9aab4a24-fault-proof-blob-opening
format: 2
title: Aevo's fault proofs accept KZG-checked blob values if blobs are used
status: confirmed
severity: MEDIUM
justification: No setting turns off the blob loader, so ending the forged-opening path takes an upgrade of Aevo's fault proofs.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9aab4a24a5c3073c3b88e5f5181a647004b0a42b"
  name: "PreimageOracle"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9aab4a24a5c3073c3b88e5f5181a647004b0a42b#code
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
action: Upgrade Aevo's fault-proof game or program so that no KZG blob opening decides a dispute before KZG can be broken.
evidence_level: bytecode
checks:
- id: loader
  selector: "0x9aab4a24a5c3073c3b88e5f5181a647004b0a42b"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: name
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  line: 34
  has: "contract PreimageOracle is ISemver {"
  says: "the source verified for a contract with the same bytecode declares the contract PreimageOracle"
  for: [name]
- id: loader-open
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [306, 314]
  has: "external"
  says: "in the source verified for a contract with the same bytecode, the blob loader is external with no modifier: no owner or setting turns it off"
  for: [justification, action, notes]
- id: kzg-call
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [346, 362]
  has: "0x0A, // point evaluation precompile address"
  says: "in the source verified for a contract with the same bytecode, a value is accepted only when the point-evaluation precompile accepts it"
  for: [what, evidence-1]
- id: stores-y
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [374, 393]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "in the source verified for a contract with the same bytecode, the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [134, 147]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "in the source verified for a contract with the same bytecode, readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  file: src/cannon/libraries/MIPS64Syscalls.sol
  line: 286
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "in the source verified for a contract with the same bytecode as the VM, its on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000009aab4a24a5c3073c3b88e5f5181a647004b0a42b00000000000000000000000000000000000000000000000000000000000006b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014f30000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x9d7ee62939d67db8c053aa1359978fe2a53ecf6c4d5aa7bd49999e39af50133c"
  says: "this oracle's code, its two immutable words (bytes 1712 and 5363) zeroed, hashes to this"
  for: [what, evidence-1, name, notes]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001e1d73536a081ef2f355d29794547a9770aeb1e000000000000000000000000000000000000000000000000000000000000006b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014f30000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x9d7ee62939d67db8c053aa1359978fe2a53ecf6c4d5aa7bd49999e39af50133c"
  says: "the verified twin's code, the same two words zeroed, hashes to the same: the same bytecode but for its immutables"
  for: [what, evidence-1, name, notes]
- id: vm-same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000cafc900c55be9f2eecc978f626da305c78d6b2d400000000000000000000000000000000000000000000000000000000000000e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000121a0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xeaa8b8712c2aac6f6420101e4777c9d29a0363292c80616e7980e18477c5b658"
  says: "the VM's code, its two immutable words (bytes 233 and 4634, its oracle's address) zeroed, hashes to this"
  for: [what, notes]
- id: vm-same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000acc005dcd857b401e4732e6f7837135a22825cfa00000000000000000000000000000000000000000000000000000000000000e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000121a0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xeaa8b8712c2aac6f6420101e4777c9d29a0363292c80616e7980e18477c5b658"
  says: "the code of the VM whose source is verified hashes to the same with the same words zeroed: the same bytecode but for its immutables"
  for: [what, notes]
- id: game-vm
  call: "0x5a255e82a2c9f389173bbc605a5045e3b6b689a9"
  fn: vm()(address)
  is: "0xcafc900c55be9f2eecc978f626da305c78d6b2d4"
  says: "Aevo's permissioned game runs this VM"
  for: [what, evidence-2]
- id: vm-oracle
  call: "0xcafc900c55be9f2eecc978f626da305c78d6b2d4"
  fn: oracle()(address)
  is: "0x9aab4a24a5c3073c3b88e5f5181a647004b0a42b"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned
  call: "0x5a255e82a2c9f389173bbc605a5045e3b6b689a9"
  fn: proposer()(address)
  is: "0x75acb7ae6c76b3f5ca049431fe2c0797dd002b90"
  says: "Aevo's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected
  call: "0x787a0acab02437c60aafb1a29167a3609801e320"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Aevo's portal trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use
  logs: "0x0c0105334a50db16b51b2911c9956539753a2cf8"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586001
  to: 26588000
  min: 1
  says: "Aevo's factory created a dispute game in the days before the block"
  for: [justification, notes]
- id: batcher
  call: "0xf761cc49bb127ab666899b41cdc4e62fa50cd9ca"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000889e21d7ba3d6dd62e75d4980a4ad1349c61599d"
  says: "Aevo's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: batch
  tx: "0x994e2999b4fc337157a04760f85b2bd5e09d743c51e8d3d30b1a0427d7903191"
  to: "0x253887577420cb7e7418cd4d50147743c8041b28"
  ok: true
  says: "a batch to Aevo's inbox, sent by that batcher as a type-2 transaction (linked page)"
  for: [evidence-3, notes]
- id: game-resolved
  call: "0x5a255e82a2c9f389173bbc605a5045e3b6b689a9"
  fn: status()(uint8)
  is: 2
  says: "Aevo's newest game at the block has resolved: the chain's fault-proof system is live, not stalled"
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
  note: "tools/verify_card.py, another model, from --prepare: KZG-gated y storage (lines 346-393) read by Aevo's respected permissioned game VM; games created and resolved before the block; batcher posts calldata"
  claims: "32471283b7dd437046fae241c27169d8d4cf20409835c3538cc9aec516f616a9"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loadBlobPreimagePart (PreimageOracle.sol:306-393) stores y once 0x0a accepts; Aevo's newest game (index 11993, l2ChainId 2999) runs VM 0xcafc whose oracle is this; type-2 calldata batch"
  claims: "9ab1d2e8f1e28795fcf61119bd60c3e3024f50fdf3ac0cced607586ee49655cd"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loadBlobPreimagePart (0x9d7e8769) is present, open, and stores y once precompile 0x0a accepts (PreimageOracle.sol 306-393, twin-bytecode hash match); Aevo's game VM reads this oracle; card states the path is dormant (calldata batcher)."
  claims: "210db6ea1d3704d1876376da3faff005b1ccbb26a93e3d1bfe39e5c96e09bc6e"
related: [preimageoracle-9aab4a24-fault-proof-precompile]
---

## What happens

Aevo's fault proofs would read L1 blob data from this contract, which stores a value once the KZG point-evaluation
check accepts it. Its batcher posts calldata, so no blob is read today; with blobs, a holder of the setup's secret
could store a false value.

## Evidence

- Lines 306-393 of the [source verified for a contract with the same bytecode](https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code) store the claimed value once precompile 0x0a accepts its KZG opening.
- Aevo's newest game runs a VM that reads this contract and names a permissioned proposer ([game](https://etherscan.io/address/0x5a255e82a2c9f389173bbc605a5045e3b6b689a9#readContract)).
- Aevo's batcher posts its batches as calldata ([a batch before the block](https://etherscan.io/tx/0x994e2999b4fc337157a04760f85b2bd5e09d743c51e8d3d30b1a0427d7903191)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof). The VM's step reads the stored value through `readPreimage`, and the game's last
step settles on it. With the ceremony's secret an opening for any y verifies. Batches sent as calldata are read by
keccak preimages instead, so this path matters only while a chain's batcher posts blobs.

Aevo (chain 2999): factory 0x0c01...9cf8, portal 0x787a...e320, SystemConfig 0xf761...d9ca, batcher 0x889e...599d:
2,199 batches in the 90 days to the block, all type 2 (XATU), to 0x2538...1b28 (one to 0x9167...d984).

### Checks

- Block 26,588,000: the factory's newest game (`gameAtIndex(gameCount()-1)`), its `vm()` and the VM's `oracle()`, as
in #417's walk; this oracle serves one chain.
- Batch transactions from XATU's transaction table, 90 days to the block.
- The newest game resolved, unlike chain 2436000's: Aevo's fault-proof system is active, just reading no blob today.
- Code: Etherscan shows this oracle's source only as a Similar Match of 0x1e1d...a0e0, and the VM's of 0xacc0...cfa; both
pairs are byte for byte the same but for two immutable words each (the oracle's challenge period, 2 against 86,400
seconds; the VM's oracle address), shown by a masked code hash run on both, so the source checks read the twins.
- Rating (lead, #209, 21:04, under the 19:48 ruling on #5409): calldata today is not a fix; the loader has no off
switch, so the fix is an upgrade: MEDIUM.

### History

- 2026-12-09: filed from issue #630 (PQ-8 on the live OP-stack PreimageOracles) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract.
- 2026-12-09: second reading: re-read the game/VM/oracle chain, the recent batches (all type 2) and that the newest
game at the block had already resolved; rated LOW at step 1.
- 2026-12-25: re-read for #5394: the batcher's last blob transaction to the batch inbox was at block 23,682,510, and it has sent only calldata since (XATU, to block 26,700,000), so a forged opening takes nothing today and the value stays $0; chain 2999's $13.4M is on the PQ-22 card of this contract.
- 2026-12-25: LOW to MEDIUM at step 2 by the lead's 21:04 ruling on #209: no blobs posted is not a fix; ending the path takes an upgrade.
- 2026-12-25: code set to bytecode for #5394: Etherscan shows the source only as a Similar Match of 0x1e1d...a0e0 (the VM's of 0xacc0...cfa); the source checks read those twins, and masked code-hash checks show each pair runs the same code.
