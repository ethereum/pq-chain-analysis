---
id: preimageoracle-5b9bef4d-fault-proof-blob-opening
format: 2
title: HashKey Chain's fault proofs can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batcher key can still post a blob. Only a new fault-proof program ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  name: "PreimageOracle"
  project: hashkey
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1282300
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
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/extra/addresses/addresses.json#L250"
  says: "the Superchain Registry at this commit gives this address as chain 177's PreimageOracle (line 250)"
  for: [project]
- id: project-chain
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/configs/mainnet/hashkeychain.toml#L1"
  says: "the same commit's hashkeychain.toml gives chain 177 the name HashKey Chain (name at line 1, chain_id at line 7)"
  for: [project]
- id: loader
  selector: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [291, 307]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [319, 338]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  file: src/cannon/PreimageOracle.sol
  lines: [111, 124]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0x7447b25b91336127042cc6899b2c15668a1ab8ba"
  file: src/cannon/libraries/MIPSSyscalls.sol
  line: 227
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: vm-oracle
  call: "0x7447b25b91336127042cc6899b2c15668a1ab8ba"
  fn: oracle()(address)
  is: "0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: game-vm
  call: "0x77908cb841e2a35f38f626efdf70ecef932304ac"
  fn: vm()(address)
  is: "0x7447b25b91336127042cc6899b2c15668a1ab8ba"
  says: "a game of HashKey Chain created before the block runs this VM"
  for: [what, evidence-2]
- id: permissioned
  call: "0x77908cb841e2a35f38f626efdf70ecef932304ac"
  fn: proposer()(address)
  is: "0xf660e0982b3720bc01692f9d10c647f688fd07ba"
  says: "HashKey Chain's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: in-use
  logs: "0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26431999
  to: 26438999
  min: 1
  says: "the factory of HashKey Chain created dispute games in the day before the block"
  for: [justification, notes]
- id: batcher
  call: "0x43f8defe3e9286d152e91bb16a248808e7247198"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000005e70713222faf60c9e9fb69240d06ae6d688563a"
  says: "HashKey Chain's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: blob
  tx: "0x65cd23d9df8908eb81efd634656cb2052560ec5bb821a6c0a2ac93542c65f223"
  to: "0x0004cb44c80b6fbf8ceb1d80af688c9f7c0b2ab5"
  ok: true
  says: "a batch to HashKey Chain's inbox before the block, sent by that batcher as a type-3 transaction with one blob"
  for: [evidence-3, what]
- id: team-line
  source: '0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b'
  file: src/cannon/PreimageOracle.sol
  line: 15
  has: contract PreimageOracle is IPreimageOracle, ISemver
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
- id: unpriced-hsk
  call: "0xe7c6bf469e97eeb0bfb74c8dbff5bd47d4c1c98a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe7aa79b59cac06f9706d896a047feb9d3bda8bd3"]
  at: 26700000
  is: "75832576323768558000170362"
  says: "at block 26,700,000 it holds 75,832,576.32 HSK"
  for: [notes]
- id: sell-hsk
  call: "0x52f0e24d1c21c8a0cb1e5a5dd6198556bd9e1203"
  data: "0xaa9d21cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e7c6bf469e97eeb0bfb74c8dbff5bd47d4c1c98a00000000000000000000000000000000000000000000000000000000000061a800000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017293b0a9e69fd9c00000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  is: "0x000000000000000000000000000000000000000000000000000000003a1eeeae000000000000000000000000000000000000000000000000000000000001da7d"
  says: "Uniswap v4's 2.5% USDC pool would pay 975 USDC for 28 million HSK"
  for: [notes]
- id: sell-hsk-all
  call: "0x52f0e24d1c21c8a0cb1e5a5dd6198556bd9e1203"
  data: "0xaa9d21cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e7c6bf469e97eeb0bfb74c8dbff5bd47d4c1c98a00000000000000000000000000000000000000000000000000000000000061a800000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003eba2c332422b4150a657a00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  reverts: true
  says: "and it cannot take all of the portal's HSK"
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
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:291-338 stores y once 0x0a accepts; HashKey game 0x77908cb8 -> VM 0x7447b25b -> this oracle; cited batch is type-3 from the batcherHash address"
  claims: "cf5c2aef1752cbf062a48baeb66a33a69c92b39c7a047fad781c066ddc02f9f7"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:291-338 stores y once 0x0a accepts; HashKey game 0x77908cb8 -> VM 0x7447b25b -> this oracle; cited batch is type-3 from the batcherHash address"
  claims: "a1514229e39b851845441174bb20d61cbd8098126dd1e44a9dd953e738b1b5e6"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:291-338 stores y once 0x0a accepts; HashKey game 0x77908cb8 -> VM 0x7447b25b -> this oracle; cited batch is type-3 from the batcherHash address"
  claims: "6c6a29ecd2e3e46178321804a3a63b6a1f066fda053f627b5c399b494b98f93f"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the superchain-registry lists this address as the PreimageOracle of chain 177, which its configs/mainnet/hashk"
  claims: "7f7ce2672efadc8986ba35c6c5835ff0dd7c4de78e1bd07258be22e5530be3ec"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: the Superchain Registry gives this address as chain 177's PreimageOracle and hashkeychain.toml names chain 177 HashKey Chain; the other checks re-run at the block."
  claims: "97ee28d2b3b4d5cfcdc3b0cd09e24635a8164e88c6b0f77f11bc8e81b5f408c0"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the oracle stores a blob opening once 0x0a accepts it; the OP Stack source names no team, so the project is emptied and the registry refs stay written records"
  claims: "9aff507f83e5608e91f1d9879377b4d475519af63ddfc54f1fb6114b343c9ef2"
- who: "CPerezz:01a25b21 (a fresh Claude reader), Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: 0x0a-gated store at PreimageOracle.sol:291-338, HashKey game->VM->this oracle; registry addresses.json:250 lists it as chain 177 (hashkeychain.toml: HashKey Chain)"
  claims: "074f4bec04df221bc0a535953745df29ba356a3b73776fa1bf111996f3163102"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated MEDIUM by the 19:48 ruling: op-node reads any blob the batcher's account sends to the inbox, tested after a calldata batch; the fix is a new fault-proof program."
  claims: "ab10c99643b1c34db7496cc42b14b661d764c5ed876f2221e38f2e0deb044f6b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; the portal holds 75,832,576 HSK at block 26,700,000. Value and rating unchanged; the quote and the pool depth agree with the study's price files."
  claims: "c1ea660ba8521cd0e2f2bc7f89597a1bfd579d53e25275dbc5995d18c1cbf3c5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The v4 quoter pays 975 USDC for 28 million HSK and refuses all 75.8 million. The amount matches the balance check. Rest unchanged since my last reading."
  claims: "f4e5303a76004cac6155a2f0b331eecc1610e0fcfae670d2f94992ce160a6975"
related: [preimageoracle-5b9bef4d-fault-proof-precompile]
---

## What happens

HashKey Chain's fault proofs read L1 blob data from this contract, which stores a value once the KZG precompile accepts its opening. Whoever holds the setup's secret can store a false value for a posted blob. Switching to calldata doesn't end this: a stolen batcher key can still add a blob.

## Evidence

- Lines 251-338 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b) store the claimed value once precompile 0x0a accepts its KZG opening.
- HashKey Chain's game runs a VM that reads this contract, and names a permissioned proposer ([game](https://etherscan.io/address/0x77908cb841e2a35f38f626efdf70ecef932304ac#readContract)).
- HashKey Chain's batcher posts its batches as blobs ([a batch before the block](https://etherscan.io/tx/0x65cd23d9df8908eb81efd634656cb2052560ec5bb821a6c0a2ac93542c65f223)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5 key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the opening (commitment, z, y, proof); nothing else checks y. The MIPS VM's step reads the stored value through `readPreimage`, and the game's last step settles on it. With the ceremony's secret, an opening for any y verifies, so a player can make the program see fabricated blob data and defend a false output root or counter an honest one, on a path that releases the portal's funds. Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch.

### Checks

- Chain read from the study's [consumers](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/consumers-at-block.json): HashKey Chain's game uses this oracle, names a proposer (permissioned, not open to anyone).
- Value: HashKey Chain's portal and bridge holdings from the study's [values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json).
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Dispute window: a blob the chain itself posted stays open to a forged opening, with no batcher key needed, until its window closes.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). No chain's own node was run.
- HashKey Chain's portal also holds 75.8 million HSK, which has no approved price and is not in the value. Uniswap v4's 2.5% USDC pool would have paid 975 USDC for 28 million and couldn't take all of it; other pools aren't counted.

### History

- 2026-12-09: `contract.project` emptied for #926 (no source line names the team); 2026-12-10: restored to `hashkey`, which
  the Superchain Registry refs `project-registry` and `project-chain` back (#934's brief allowed no `ref`).
- 2026-12-09: reported (KZG openings in fault proofs).
- 2026-12-09: team name checked for #582.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
