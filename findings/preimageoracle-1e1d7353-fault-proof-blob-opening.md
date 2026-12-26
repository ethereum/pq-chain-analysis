---
id: preimageoracle-1e1d7353-fault-proof-blob-opening
format: 2
title: OP Stack fault proofs can be won on a forged blob opening while blobs post
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batcher key can still post a blob. Only a new fault-proof program ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  name: "PreimageOracle"
  project: optimism
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 642119335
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
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/extra/addresses/addresses.json#L16"
  says: "the Superchain Registry at this commit gives this address as chain 10's PreimageOracle (line 16)"
  for: [project]
- id: project-chain
  ref: "https://github.com/ethereum-optimism/superchain-registry/blob/0faa380d124eeaacbc0560d960ac72da3622cb03/superchain/configs/mainnet/op.toml#L1"
  says: "the same commit's op.toml gives chain 10 the name OP Mainnet (name at line 1, chain_id at line 8)"
  for: [project]
- id: loader
  selector: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [346, 362]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [374, 393]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  lines: [134, 147]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  file: src/cannon/libraries/MIPS64Syscalls.sol
  line: 286
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: vm-oracle
  call: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  fn: oracle()(address)
  is: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: vm-op-mainnet
  call: "0xb3f3f763189c06e82f5c1ca36423f9fa0172d7ce"
  fn: vm()(address)
  is: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  says: "OP Mainnet's game runs that VM"
  for: [what, evidence-2]
- id: permissionless-op-mainnet
  call: "0xb3f3f763189c06e82f5c1ca36423f9fa0172d7ce"
  fn: proposer()(address)
  reverts: true
  says: "OP Mainnet's game has no proposer role: anyone can play it"
  for: [justification, evidence-2]
- id: in-use-op-mainnet
  logs: "0xe5965ab5962edc7477c8520243a95517cd252fa9"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26431999
  to: 26438999
  min: 1
  says: "OP Mainnet's factory created dispute games in the day before the block"
  for: [justification, notes]
- id: batcher-op-mainnet
  call: "0x229047fed2591dbec1ef1118d64f7af3db9eb290"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000006887246668a3b87f54deb3b94ba47a6f63f32985"
  says: "OP Mainnet's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: blob-op-mainnet
  tx: "0x3e0c3f3c9e3f8e4a4b4978ad9c0445bf2564c177cd3017acfe51bb025e39cf9d"
  to: "0xff00000000000000000000000000000000000010"
  ok: true
  says: "a batch to OP Mainnet's inbox nine blocks before the block; sent by that batcher as a type-3 transaction with five blobs (linked page)"
  for: [evidence-3, what]
- id: vm-unichain
  call: "0xf9204353e40f98536c20150bfd265e59ea89eb53"
  fn: vm()(address)
  is: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  says: "Unichain's game runs that VM"
  for: [notes]
- id: permissionless-unichain
  call: "0xf9204353e40f98536c20150bfd265e59ea89eb53"
  fn: proposer()(address)
  reverts: true
  says: "Unichain's game has no proposer role: anyone can play it"
  for: [justification]
- id: batcher-unichain
  call: "0xc407398d063f942febbcc6f80a156b47f3f1bda6"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000009ef649e8746cc47a17708a5e86b2d66c7f6c00d1"
  says: "Unichain's SystemConfig names its batcher"
  for: [notes]
- id: blob-unichain
  tx: "0x9f183a2b1c64619db16666bbe9e41557ea5811237f3b57cad12c02e360b719d8"
  to: "0xff00000000000000000000000000000000000130"
  ok: true
  says: "a batch to Unichain's inbox, sent by that batcher as a type-3 transaction with one blob"
  for: [notes]
- id: vm-ink
  call: "0x2fa2fdf61f80467010d7345a9781d3498aa0466b"
  fn: vm()(address)
  is: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  says: "Ink's game runs that VM"
  for: [notes]
- id: permissionless-ink
  call: "0x2fa2fdf61f80467010d7345a9781d3498aa0466b"
  fn: proposer()(address)
  reverts: true
  says: "Ink's game has no proposer role: anyone can play it"
  for: [justification]
- id: batcher-ink
  call: "0x62c0a111929fa32cec2f76adba54c16afb6e8364"
  fn: batcherHash()(bytes32)
  is: "0x0000000000000000000000006db6161fc5662450e801398bad62dd9921216b98"
  says: "Ink's SystemConfig names its batcher"
  for: [notes]
- id: blob-ink
  tx: "0xbe48512a5fc7f9f5d4ef8f2a915e658b97aeaf2e93f8c205ae8fe0fde21215f8"
  to: "0x005969bf0ecbf6edb6c47e5e94693b1c3651be97"
  ok: true
  says: "a batch to Ink's inbox, sent by that batcher as a type-3 transaction with three blobs"
  for: [notes]
- id: program-go
  ref: "https://github.com/ethereum-optimism/optimism/blob/a0c621361db5b5a6dcb60fd8943d485672a076b0/op-program/client/l1/oracle.go#L102-L118"
  says: "op-program v1.9.0 rebuilds each blob from 4,096 values asked by their blob key (commitment and point); nothing else checks them"
  for: [what, notes]
- id: program-kona
  ref: "https://github.com/op-rs/kona/blob/2586fc56ea0b0f17a8b47c44196012e33a321ea7/crates/proof/proof/src/l1/blob_provider.rs#L58-L84"
  says: "kona's client rebuilds each blob the same way and returns it unchecked"
  for: [notes]
- id: team-line
  source: '0x1e1d73536a081ef2f355d29794547a9770aeb1e0'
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
- id: unpriced-wld
  call: "0x163f8c2467924be0ae7b5347228cabf260318753"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99c9fc46f92e8a1c0dec1b1747d010903e884be1"]
  at: 26700000
  is: "514370607362811734154857740"
  says: "at block 26,700,000 it holds 514,370,607.36 WLD"
  for: [notes]
- id: unpriced-pt
  call: "0xbbb32f99e6f2cb29337eebaa43c5069386de6e6c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99c9fc46f92e8a1c0dec1b1747d010903e884be1"]
  at: 26700000
  is: "152000000000000000000000000"
  says: "at block 26,700,000 it holds 152,000,000.00 PT"
  for: [notes]
- id: sell-wld
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x163f8c2467924be0ae7b5347228cabf260318753", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 10000, "514370607362811734154857740", 0]
  at: 26700000
  is: "42017703008517118273"
  says: "Uniswap v3's 1% pool 0x841820459769cd629b10a36fd12e603938cc2679 would pay 42.0 WETH for all of that WLD"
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
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; OP Mainnet game -> VM -> this oracle, permissionless, batcher posts type-3; op-node reads non-blob batcher txs as calldata"
  claims: "d74b33cba2dbe58cb9b23c352acb44650f11786d09ef60e805afca69239a78de"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; OP Mainnet game -> VM -> this oracle, permissionless, batcher posts type-3; op-node reads non-blob batcher txs as calldata"
  claims: "90614e29a0841104eece9d566f82c9c21b8c27572c06021c615454a5639f389c"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; OP Mainnet game -> VM -> this oracle, permissionless, batcher posts type-3; op-node reads non-blob batcher txs as calldata"
  claims: "ec66dea4eb2d7d8e8b1432f8ee0d405bd5c4f4e4bbb5cb1e36cd4ac887ce2398"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Optimism's superchain-registry lists this address as the PreimageOracle of OP Mainnet (chain 10, line 16) and"
  claims: "13e327678e59a4e6a7e532a68bdada8b11b2dd65bb2fa271127ca5edede183ec"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: the Superchain Registry gives this address as chain 10's PreimageOracle and its config names chain 10 OP Mainnet; the oracle's other checks re-run at the block."
  claims: "5f44d717a01c429f0029b31463d3f1821261d8f7a146384f353a537aa374cabf"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the oracle stores a blob opening once 0x0a accepts it; the OP Stack source names no team, so the project is emptied and the registry refs stay written records"
  claims: "9c60183ae3653fd99249af985f70886e2f2ef24f3f9fa3d51b87478a56e7b49e"
- who: "CPerezz:01a25b21 (a fresh Claude reader), Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: 0x0a-gated store at PreimageOracle.sol:346-393, OP Mainnet game->VM->this oracle; registry addresses.json:16 lists it as chain 10 (op.toml: OP Mainnet, chain_id line 8)"
  claims: "77f55b140e0f984e785b4dc3b84c49d4368eb41d04da278a465dca905f67aece"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated MEDIUM by the 19:48 ruling: op-node reads any blob the batcher's account sends to the inbox, tested after a calldata batch; the fix is a new fault-proof program."
  claims: "24cfe27c37eb726d5c479e86e4ae46a946707381c2d9412d3bfbb0b12814cbe2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: op-node data_source.go:70-119 reads blobs from the batcher's account after Ecotone with no option to refuse them; PreimageOracle stores y once 0x0a accepts; the three chains' amounts sum to $642,119,335."
  claims: "444f1f21f7db4bb8dcf1433dd5f246718a82bbd57f0d6409b50ca99c20984335"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; the bridge's WLD and PT at block 26,700,000 are as stated. Value and rating unchanged; the removed notes repeated other parts of the card. Quotes and pool depths agree with the study's price files."
  claims: "6c13263e6b4bbdf4bb2d58657a02742d30bbbd360531423c63066545eac9d193"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The quoter pays 42.0 WETH for all the bridge's WLD. Same amount as the balance check; the pool is the factory's for that pair and fee. Rest unchanged since my last reading."
  claims: "b08e300d7a3c24a1cb120af1ee2caeb9a3dabbf94110f2b9a790e16d2dbc6617"
related: [preimageoracle-1e1d7353-fault-proof-precompile]
---

## What happens

Fault proofs of OP Mainnet, Unichain, Ink and 21 more chains read L1 blob data here, which is stored once the KZG precompile accepts its opening. Whoever holds the setup's secret can store a false value for a posted blob. Calldata batches don't end this: a stolen batcher key can add a blob.

## Evidence

- Lines 306-393 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x1e1d73536a081ef2f355d29794547a9770aeb1e0) store the claimed value once precompile 0x0a accepts its KZG opening.
- OP Mainnet's games run a VM that reads this contract, and anyone can play them ([game](https://etherscan.io/address/0xb3f3f763189c06e82f5c1ca36423f9fa0172d7ce#readContract)).
- OP Mainnet's batcher posts its batches as blobs ([a batch at the block](https://etherscan.io/tx/0x3e0c3f3c9e3f8e4a4b4978ad9c0445bf2564c177cd3017acfe51bb025e39cf9d)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5 key. `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the opening (commitment, z, y, proof); nothing else checks y. The MIPS64 VM's step reads the stored value through `readPreimage`, and the game's last step settles on it. With the ceremony's secret, an opening for any y verifies, so a player can fabricate blob data and defend a false output root, on a path that releases portal funds. Guards: a forger who needs a new blob needs the batcher's key. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch.

### Checks

- Chains read from the study's [consumers](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/consumers-at-block.json): 24 chains' games use this oracle. Each batcher (SystemConfig `batcherHash`) had its last 50 transactions read on Blockscout: 15 chains post type-3 blob batches (OP Mainnet, Unichain and Ink permissionless, 12 more permissioned), 9 post type-2 calldata.
- Value: OP Mainnet, Unichain and Ink's portal, lockbox and bridge holdings alone, from the study's [values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json): $565,297,877 + $35,156,386 + $41,665,072; the 12 permissioned chains add roughly $14M more, not summed here.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Dispute window: a blob a chain itself posted stays open to a forged opening, with no batcher key needed, until its window closes.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). No chain's own node was run.
- Not in the value, without an approved price: OP Mainnet's bridge holds 514.4 million WLD and 152.0 million PT. Uniswap's pool 0x84182045 would have paid 42.0 WETH for all of the WLD; other pools aren't counted.

### History

- 2026-12-09: `contract.project` emptied for #926 (no source line names the team); 2026-12-10: restored to `optimism`, backed
  by the Superchain Registry refs `project-registry` and `project-chain`.
- 2026-12-09: reported (KZG openings in fault proofs).
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): posting calldata is not a fix. The batcher's key is named as a guard; tested on op-node.
- 2026-12-26: Unichain's amount corrected; the total had it.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
