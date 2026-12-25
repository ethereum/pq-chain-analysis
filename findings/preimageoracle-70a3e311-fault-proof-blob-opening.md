---
id: preimageoracle-70a3e311-fault-proof-blob-opening
format: 2
title: BOB's standard fault proofs can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batcher key can still post a blob. Only a new fault-proof program ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  name: "PreimageOracle"
  project: bob
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70a3e3112467e177585ef070b63521c9368f9aa1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1731881
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ship a node and fault-proof program that read no blob, and set the new prestate on the games, before KZG can be broken."
evidence_level: source
primitive: kzg
checks:
- id: project-registry
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/extra/addresses/addresses.json#L928"
  says: "the Superchain Registry at this commit gives this address as chain 60808's PreimageOracle (line 928)"
  for: [project]
- id: project-chain
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/configs/mainnet/bob.toml#L1"
  says: "the same commit's bob.toml gives chain 60808 the name BOB (name at line 1, chain_id at line 7)"
  for: [project]
- id: loader
  selector: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  file: src/cannon/PreimageOracle.sol
  lines: [346, 362]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  file: src/cannon/PreimageOracle.sol
  lines: [374, 393]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  file: src/cannon/PreimageOracle.sol
  lines: [134, 147]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0xb6b6342ff75b4213cbf101c135f1fc33695acc13"
  file: src/cannon/libraries/MIPS64Syscalls.sol
  line: 286
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: vm-oracle
  call: "0xb6b6342ff75b4213cbf101c135f1fc33695acc13"
  fn: oracle()(address)
  is: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: game-vm
  call: "0x8220ce00471974d924e4914a849266b0daf8ed67"
  fn: vm()(address)
  is: "0xb6b6342ff75b4213cbf101c135f1fc33695acc13"
  says: "BOB's game created before the block runs this VM"
  for: [what, evidence-2]
- id: permissioned
  call: "0x8220ce00471974d924e4914a849266b0daf8ed67"
  fn: proposer()(address)
  is: "0x7cb1022d30b9860c36b243e7b181a1d46f618c69"
  says: "BOB's standard Cannon game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: respectedGameType()(uint32)
  is: 1
  says: "BOB's portal currently trusts game type 1, the standard Cannon game that uses this oracle"
  for: [justification, notes]
- id: in-use
  logs: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26431999
  to: 26438999
  min: 1
  says: "BOB's factory created dispute games in the day before the block"
  for: [justification, notes]
- id: batcher
  call: "0xacb886b75d76d1c8d9248cfddfa09b70c71c5393"
  fn: batcherHash()(bytes32)
  is: "0x00000000000000000000000008f9f14ff43e112b18c96f0986f28cb1878f1d11"
  says: "BOB's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: blob
  tx: "0xc3498730248adebf4f6308ca17d3d89be28f9f52921d645f30266ebe157061bd"
  to: "0x3a75346f81302aac0333fb5dcdd407e12a6cfa83"
  ok: true
  says: "a batch to BOB's inbox before the block, sent by that batcher as a type-3 transaction with one blob"
  for: [evidence-3, what]
- id: team-line
  source: '0x70a3e3112467e177585ef070b63521c9368f9aa1'
  file: src/cannon/PreimageOracle.sol
  line: 34
  has: contract PreimageOracle is ISemver
  says: the verified source is the OP Stack PreimageOracle
  for:
  - notes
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
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; BOB respectedGameType 1 game -> VM 0xb6b6342f -> this oracle; cited batch is type-3 from BOB's batcher"
  claims: "1648f0c870ef536ae46aeaf0fd50478e1f4b23c79aaa4134e9194843d362c698"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; BOB respectedGameType 1 game -> VM 0xb6b6342f -> this oracle; cited batch is type-3 from BOB's batcher"
  claims: "e0077b1e8160b0dfb038e98c991eb50328d5898bb9a249824784a6df44573729"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; BOB respectedGameType 1 game -> VM 0xb6b6342f -> this oracle; cited batch is type-3 from BOB's batcher"
  claims: "db9fb75d9e0cc4dbaa7e1557ca978f0ca1621bdbd0e5aa567223965b40bdc4f0"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the superchain-registry lists this address as the PreimageOracle of chain 60808, which its configs/mainnet/bob"
  claims: "949acd4ca22d196346511e998043a32e51cd9506825002d00388d5f0c07ab8a9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: the Superchain Registry gives this address as chain 60808's PreimageOracle and bob.toml names chain 60808 BOB; the oracle's other checks re-run at the block."
  claims: "2986c2b13ebd042abae1f64096aad24e9548be6ca469f21cf348dfe5ca763164"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the oracle stores a blob opening once 0x0a accepts it; the OP Stack source names no team, so the project is emptied and the registry refs stay written records"
  claims: "9b1865e57c2281849c76b2602581adf5424d10eef30babed5f984ca78efcc69c"
- who: "CPerezz:01a25b21 (a fresh Claude reader), Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: 0x0a-gated store at PreimageOracle.sol:346-393, BOB respected game->VM->this oracle; registry addresses.json:928 lists it as chain 60808 (bob.toml: BOB)"
  claims: "7cdc0e7afc7734314a03d7de9ad258b1da0c0cc6eff63df8f9d5ec871af67e1d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated MEDIUM by the 19:48 ruling: op-node reads any blob the batcher's account sends to the inbox, tested after a calldata batch; the fix is a new fault-proof program."
  claims: "c9c8a6ffdacfb884a84cab0f82bda1bb58c608361c32c642ee1be7f5df0d4d9c"
related: [preimageoracle-70a3e311-fault-proof-precompile]
---

## What happens

BOB's fault proofs read L1 blob data from this contract, which stores a value once the KZG precompile accepts its opening. Whoever holds the setup's secret can store a false value for a posted blob. Switching to calldata doesn't end this: a stolen batcher key can still add a blob.

## Evidence

- Lines 306-393 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x70a3e3112467e177585ef070b63521c9368f9aa1) store the claimed value once precompile 0x0a accepts its KZG opening.
- BOB's standard game runs a VM that reads this contract and names a permissioned proposer ([game](https://etherscan.io/address/0x8220ce00471974d924e4914a849266b0daf8ed67#readContract)).
- BOB's batcher posts its batches as blobs ([a batch before the block](https://etherscan.io/tx/0xc3498730248adebf4f6308ca17d3d89be28f9f52921d645f30266ebe157061bd)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5 key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the opening (commitment, z, y, proof); nothing else checks y. The MIPS64 VM's step reads the stored value through `readPreimage`, and the game's last step settles on it. With the ceremony's secret, an opening for any y verifies, so a player can make the program see fabricated blob data. Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch.

### Checks

Separate root issue from [[preimageoracle-70a3e311-fault-proof-precompile]]: that card is the stored ecrecover answer (an L1 signer check); this one is the KZG opening of blob values, a different call on this same contract. BOB's dispute game factory also registers a KZG-based game implementation (`KailuaGame`); the portal's `respectedGameType()` names type 1, this standard Cannon game, not the Kailua type.

- BOB's portal and bridge holdings from the study's [values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json).
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Dispute window: a blob the chain itself posted stays open to a forged opening, with no batcher key needed, until its window closes.
- Team: the superchain-registry lists this address as chain 60808's PreimageOracle; its refs back `project`. No
  source line or call names a team.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). No chain's own node was run.

### History

- 2026-12-09: `contract.project` emptied for #926 (no source line names the team); 2026-12-10: restored to `bob`, which
  the Superchain Registry refs `project-registry` and `project-chain` back (#934's brief allowed no `ref`).
- 2026-12-09: reported (KZG openings in fault proofs, a root issue separate from the ecrecover card on the same contract).
- 2026-12-09: team name checked for #582.
- 2026-12-25: #5409: LOW to MEDIUM by the lead's ruling of 19:48 UTC: posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
