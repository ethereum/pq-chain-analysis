---
id: preimageoracle-1fb8cdfc-fault-proof-blob-opening
format: 2
title: 8 OP Stack chains' fault proofs can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batcher key can still post a blob. Only a new fault-proof program ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1fb8cdfc6831fc866ed9c51af8817da5c287add3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 695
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
- id: loader
  selector: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  file: src/cannon/PreimageOracle.sol
  lines: [346, 362]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  file: src/cannon/PreimageOracle.sol
  lines: [374, 393]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  file: src/cannon/PreimageOracle.sol
  lines: [134, 147]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0x6463dee3828677f6270d83d45408044fc5edb908"
  file: src/cannon/libraries/MIPS64Syscalls.sol
  line: 286
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "a VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: vm-oracle-1
  call: "0x6463dee3828677f6270d83d45408044fc5edb908"
  fn: oracle()(address)
  is: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: game-vm-8686
  call: "0xd46d9f54554900729f247892af2ee61cc4151e7a"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 8686's game runs that VM"
  for: [what, evidence-2]
- id: permissioned-8686
  call: "0xd46d9f54554900729f247892af2ee61cc4151e7a"
  fn: proposer()(address)
  is: "0x37c728c153eeb40ee907cb5b41b342d896878846"
  says: "chain 8686's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: batcher-8686
  call: "0x7988b4960a11f501a8e983a025d17941a67540f1"
  fn: batcherHash()(bytes32)
  is: "0x00000000000000000000000023920c97f74b2e41edd58d3be9964ed75883d2d8"
  says: "chain 8686's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: blob-8686
  tx: "0x00c383c9909604c71a7913912c8875d4d65c584cf98de8e0433da8e996b67d3a"
  to: "0x004793cde50c3cff1f4bbe5c6ec2821ae9121df8"
  ok: true
  says: "a batch to chain 8686's inbox before the block, sent by that batcher as a type-3 transaction with one blob"
  for: [evidence-3, what]
- id: in-use-8686
  logs: "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26431999
  to: 26438999
  min: 1
  says: "chain 8686's factory created dispute games in the day before the block"
  for: [justification, notes]
- id: game-vm-55531
  call: "0x0c47f8cb0a83cc22a25e2613bb7c9a6aa72c76fd"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 55531's game runs that VM"
  for: [notes]
- id: permissioned-55531
  call: "0x0c47f8cb0a83cc22a25e2613bb7c9a6aa72c76fd"
  fn: proposer()(address)
  is: "0x13773bb6791015db986ba36c26b5f748b04f15f4"
  says: "chain 55531's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-55531
  tx: "0x4ada0da2b249816231967be7c49923be5353600f4d793b2a4d40915a881928f5"
  to: "0x00bafeac59dd7fd22e6077ffbdcb49ce3a556e7a"
  ok: true
  says: "a batch to chain 55531's inbox before the block, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-100011
  call: "0x1a1fed6c74ebb0c4016703bf003a180c09102ff7"
  fn: vm()(address)
  is: "0x07babe08ee4d07dba236530183b24055535a7011"
  says: "chain 100011's game runs a VM"
  for: [notes]
- id: vm-oracle-100011
  call: "0x07babe08ee4d07dba236530183b24055535a7011"
  fn: oracle()(address)
  is: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  says: "that VM's oracle is this contract"
  for: [what, notes]
- id: permissioned-100011
  call: "0x1a1fed6c74ebb0c4016703bf003a180c09102ff7"
  fn: proposer()(address)
  is: "0xb5da0e6016ca504996a699ee6fa41bda9bbf2a4c"
  says: "chain 100011's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-100011
  tx: "0x4a29ba1921b7bae3dc3e50806a38ca90921a2d316ba8ae59f2facec168a79ddd"
  to: "0xa68295d77766d4e04854746e3c1873c891c1765e"
  ok: true
  says: "a batch to chain 100011's inbox, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-61111001
  call: "0x45a8c1582d57cf21ba624cbbb4ee848bfe52c548"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 61111001's game runs that VM"
  for: [notes]
- id: permissioned-61111001
  call: "0x45a8c1582d57cf21ba624cbbb4ee848bfe52c548"
  fn: proposer()(address)
  is: "0x1df5bc985bc174f193880e11cc691e7f598c0dd2"
  says: "chain 61111001's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-61111001
  tx: "0x96a46e3d07e91a7ca4c6e695bbafdffe2fb1279a46558bd18dac1d6ca57b3bf1"
  to: "0x00adab684e5a2732c1e2f1ca2cfb44f1b41b6e1d"
  ok: true
  says: "a batch to chain 61111001's inbox, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-6122
  call: "0xa5447667f20ff67b8cce5cfdb52c75eb2b6ed294"
  fn: vm()(address)
  is: "0x969e7a548b4e1ea6f44b101535318a7d1a469f8a"
  says: "chain 6122's game runs a VM"
  for: [notes]
- id: vm-oracle-6122
  call: "0x969e7a548b4e1ea6f44b101535318a7d1a469f8a"
  fn: oracle()(address)
  is: "0x1fb8cdfc6831fc866ed9c51af8817da5c287add3"
  says: "that VM's oracle is this contract"
  for: [what, notes]
- id: permissioned-6122
  call: "0xa5447667f20ff67b8cce5cfdb52c75eb2b6ed294"
  fn: proposer()(address)
  is: "0xa8ff8138ea7f35e4f1097e824826003bc1a56240"
  says: "chain 6122's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-6122
  tx: "0xa62133ecd3cdbdac4e3312d84072a0a0b69cfc1eb6a4f1457c943f69ecc62e37"
  to: "0x00e8008e38598eb5b33e0b67f72be074122fafcd"
  ok: true
  says: "a batch to chain 6122's inbox, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-787878
  call: "0x7e73e99f84fae437981287761f0720f832e349b5"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 787878's game runs that VM"
  for: [notes]
- id: permissioned-787878
  call: "0x7e73e99f84fae437981287761f0720f832e349b5"
  fn: proposer()(address)
  is: "0x08339634e0a99f4216ed8878c20a3b19c7b0f1af"
  says: "chain 787878's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-787878
  tx: "0x536202c49cc507747df7d572f0a6614bb38941f294d98340da660e04b80076d4"
  to: "0x00775ef4e086ced39cfd7d62543ea95fd78ad429"
  ok: true
  says: "a batch to chain 787878's inbox, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-30303
  call: "0x2823c63e54146115b3b1a04b5a49bc87118f009c"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 30303's game runs that VM"
  for: [notes]
- id: permissioned-30303
  call: "0x2823c63e54146115b3b1a04b5a49bc87118f009c"
  fn: proposer()(address)
  is: "0x6f7ed8e91e03a9418942f24ab0cf61ae03cd8f75"
  says: "chain 30303's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-30303
  tx: "0x740c0b0082a2f76cfa1313ba40dd74168db82068d28b38784744393e9dc67fb2"
  to: "0x0065929a5da79a699cf4631480ad2739de13cad9"
  ok: true
  says: "a batch to chain 30303's inbox, sent as a type-3 transaction with one blob"
  for: [notes]
- id: game-vm-3111
  call: "0x7c836faedb7c11270cef64767e8a2a6f4e9810d5"
  fn: vm()(address)
  is: "0x6463dee3828677f6270d83d45408044fc5edb908"
  says: "chain 3111's game runs that VM"
  for: [notes]
- id: permissioned-3111
  call: "0x7c836faedb7c11270cef64767e8a2a6f4e9810d5"
  fn: proposer()(address)
  is: "0x112281bf7f21e07563cd543af7cbbc55b702f40a"
  says: "chain 3111's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: blob-3111
  tx: "0xe0ec52871cabb4c92745a998afcab8b0a594c67a01e14e8b2a4253891230df9f"
  to: "0x00c2bdb995acf5a2b3db3b9340861b4d564c3c72"
  ok: true
  says: "a batch to chain 3111's inbox, sent as a type-3 transaction with one blob"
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
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; all 8 chains game -> VM -> this oracle checked; batcherHash senders of the cited txs match, each tx type-3 (node read)"
  claims: "8fe2b71ce7942586379ca09990508f053bddd42debcc94111fd43340308ccd67"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; all 8 chains game -> VM -> this oracle checked; batcherHash senders of the cited txs match, each tx type-3 (node read)"
  claims: "2e4e7da0733d0a39916d85ef97e8cbd83fe7e6023952d79a738c5444d087acb3"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreimageOracle.sol:346-393 stores y once 0x0a accepts; all 8 chains game -> VM -> this oracle checked; batcherHash senders of the cited txs match, each tx type-3 (node read)"
  claims: "a3e43aa2bff54081153c6853e7bd8f519afec8578847d25c3dcd068328f5ab2a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated MEDIUM by the 19:48 ruling: op-node reads any blob the batcher's account sends to the inbox, tested after a calldata batch; the fix is a new fault-proof program."
  claims: "e44dbec69c3c5258edcc73e321c7fae861a40efe80475eaeb94f9a2dd0363505"
related: [preimageoracle-1fb8cdfc-fault-proof-precompile]
---

## What happens

Fault proofs of 8 OP Stack chains that post blobs read them from this contract, which stores a value once the KZG precompile accepts its opening. Whoever holds the setup's secret can store a false value for a posted blob. Calldata doesn't end this: a stolen batcher key can still add a blob.

## Evidence

- Lines 306-393 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x1fb8cdfc6831fc866ed9c51af8817da5c287add3) store the claimed value once precompile 0x0a accepts its KZG opening.
- Chain 8686's game runs a VM that reads this contract and names a permissioned proposer ([game](https://etherscan.io/address/0xd46d9f54554900729f247892af2ee61cc4151e7a#readContract)).
- Chain 8686's batcher posts its batches as blobs ([a batch before the block](https://etherscan.io/tx/0x00c383c9909604c71a7913912c8875d4d65c584cf98de8e0433da8e996b67d3a)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5 key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the opening (commitment, z, y, proof); nothing else checks y. Each chain's VM step reads the stored value through `readPreimage`, and the game's last step settles on it. With the ceremony's secret, an opening for any y verifies, so a player can make the program see fabricated blob data. Guards: a forger who needs a new blob needs the batcher's key, and only the permissioned proposer and challenger play. No setting refuses only blobs: after Ecotone the node reads every blob the batcher's account sends to the inbox; setBatcherHash stops every batch.

### Checks

Separate root issue from [[preimageoracle-1fb8cdfc-fault-proof-precompile]]: that card is the stored ecrecover answer (an L1 signer check); this one is the KZG opening of blob values, a different call on this same contract.

- 10 chains in the study's [consumers](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/consumers-at-block.json) use this oracle; each batcher's last 50 transactions before the block were read on Blockscout: 8 post type-3 blob batches (all permissioned proposers, read above), 2 post calldata or have no identified batcher (not listed here; there a forger needs the batcher's key first).
- Value: the 8 blob chains' portal and bridge holdings from the study's [values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json), each small; combined $695.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest batcher doesn't stop a blob from its stolen key, and no setting refuses only blobs, so the fix is a new fault-proof program and prestate, set by the chain's administration.
- Dispute window: a blob the chain itself posted stays open to a forged opening, with no batcher key needed, until its window closes.
- Tested for #5409 on op-node at commit a0c62136: its test TestEIP4844DataAvailabilitySwitch passes (one batcher key posts calldata, then a blob; the node derives both). No chain's own node was run.

### History

- 2026-12-09: reported (KZG openings in fault proofs, a root issue separate from the ecrecover card on the same contract).
- 2026-12-25: #5409: LOW to MEDIUM by the lead's ruling of 19:48 UTC: posting calldata is not a fix. The batcher's key is named as a guard; a blob after calldata was tested on op-node.
