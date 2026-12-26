---
id: onestepproverhostio-a07cd154-fault-proof-blob-opening
format: 2
title: Arbitrum One and Nova disputes can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batch poster's key can still post a blob. Only the owner's upgrade ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  name: "OneStepProverHostIo"
  project: arbitrum
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2689828922
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade each inbox to refuse blob batches, or the prover to read no blob, and let disputes over earlier blobs close first."
evidence_level: source
primitive: kzg
checks:
- id: project-repo
  ref: "https://github.com/OffchainLabs/nitro-contracts/blob/b60e33f44b839f3609da4004862970d12d914ffa/scripts/files/arb1DeployedContracts.json#L13"
  says: "Offchain Labs' own Arbitrum One deployment file names this address proverHostIo at line 13"
  for: [project]
- id: kzg-call
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [182, 192]
  has: "address(0x0A).staticcall(kzgProof)"
  says: "a claimed blob word is accepted only once the precompile accepts the KZG proof"
  for: [what, evidence-1]
- id: fixed-z
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [217, 219]
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the contract derives the evaluation point z from the requested offset and requires the proof to open at that z"
  for: [what, notes]
- id: extracted
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [217, 221]
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that z becomes the recovered word"
  for: [what, evidence-1]
- id: into-memory
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [227, 233]
  has: "mod.moduleMemory.merkleRoot = merkleProof.computeRootFromMemory(leafIdx, leafContents);"
  says: "the extracted word is written into the machine's memory"
  for: [what]
- id: one-rollup-cm
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: challengeManager()(address)
  is: "0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0"
  says: "One's rollup names its challenge manager"
  for: [evidence-2, notes]
- id: one-rollup-bridge
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: bridge()(address)
  is: "0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a"
  says: "One's rollup names its bridge"
  for: [notes]
- id: one-cm-ose
  call: "0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0"
  fn: oneStepProofEntry()(address)
  is: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  says: "One's challenge manager names its one-step-proof entry"
  for: [evidence-2, notes]
- id: ose-hostio
  call: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  fn: proverHostIo()(address)
  is: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  says: "the one-step-proof entry names this contract as its HostIo prover"
  for: [what, evidence-2]
- id: nova-rollup-cm
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: challengeManager()(address)
  is: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  says: "Nova's rollup names its challenge manager"
  for: [notes]
- id: nova-rollup-bridge
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: bridge()(address)
  is: "0xc1ebd02f738644983b6c4b2d440b8e77dde276bd"
  says: "Nova's rollup names its bridge"
  for: [notes]
- id: nova-cm-ose
  call: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  fn: oneStepProofEntry()(address)
  is: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  says: "Nova's challenge manager names the same entry as One"
  for: [notes]
- id: one-permissionless
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: validatorWhitelistDisabled()(bool)
  is: true
  says: "One's whitelist is disabled: anyone can post and confirm assertions"
  for: [justification, evidence-2]
- id: nova-permissioned
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "Nova's whitelist is not disabled: only whitelisted validators can"
  for: [notes]
- id: one-batch-poster
  call: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  fn: isBatchPoster(address)(bool)
  args: ["0xc1b634853cb333d3ad8663715b08f41a3aec47cc"]
  is: true
  says: "the sender of One's recent blob batch is an authorized batch poster"
  for: [evidence-3, what]
- id: one-blob
  tx: "0x188ec75d1dbd1aab6f1d4153c496e7048698c4091bb76958d04bdbd3bef0d5b0"
  to: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  ok: true
  says: "a batch to One's inbox before the block, type-3 with 3 blobs"
  for: [evidence-3, notes]
- id: nova-batch-poster
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: isBatchPoster(address)(bool)
  args: ["0x0c5911d57b24fcf1dc8b2608efbae57c7098e32d"]
  is: true
  says: "the sender of Nova's recent blob batch is an authorized batch poster"
  for: [notes]
- id: nova-blob
  tx: "0xa5426cc50d8017ad7a0ef4a2fca2073b30bf7cab51b0fc1bf754ca3363c518ed"
  to: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  ok: true
  says: "a batch to Nova's inbox before the block, type-3 with 1 blob"
  for: [notes]
- id: one-inbox-impl
  storage: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000098a58adab0f8a66a1bf4544d804bc0475dff32c7"
  says: One's SequencerInbox runs the implementation at 0x98a58ada
  for: [action, justification]
- id: nova-inbox-impl
  storage: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000098a58adab0f8a66a1bf4544d804bc0475dff32c7"
  says: Nova's SequencerInbox runs the same implementation
  for: [action, justification]
- id: calldata-path
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: src/bridge/SequencerInbox.sol
  lines: [330, 342]
  has: "addSequencerL2BatchFromCalldataImpl("
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: team
  source: '0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf'
  file: src/osp/OneStepProverHostIo.sol
  line: 1
  has: // Copyright 2021-2024, Offchain Labs, Inc.
  says: the source is copyright Offchain Labs
  for:
  - notes
- id: team-line
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/bridge/DelayBufferTypes.sol
  line: 1
  has: "// Copyright 2021-2022, Offchain Labs, Inc."
  says: the verified source carries Offchain Labs' copyright, the team behind Arbitrum
  for: [project]
- id: blob-gate
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: src/bridge/SequencerInbox.sol
  line: 355
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: src/bridge/SequencerInbox.sol
  line: 130
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: src/bridge/SequencerInbox.sol
  line: 788
  has: "function setIsBatchPoster("
  says: "a batch poster can be removed, which stops its calldata batches too"
  for: [notes]
- id: susds-pays
  call: '0x84b9700e28b23f873b82c1beb23d86c091b6079e'
  data: '0x2e567b36000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000016133ccc29d257a8990c4ed00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7313f7f24ca959359a4d710d32c715d4bce273c7935f5260205ff3'
  is: 0x
  says: on a message Arbitrum's bridge reports as sent by the gateway's Arbitrum side, Sky's sUSDS gateway pays out all the sUSDS in its escrow
  for:
  - notes
  - whose
- id: susds-more
  call: '0x84b9700e28b23f873b82c1beb23d86c091b6079e'
  data: '0x2e567b36000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000016133ccc29d257a8990c4ee00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7313f7f24ca959359a4d710d32c715d4bce273c7935f5260205ff3'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001a53557364732f696e73756666696369656e742d62616c616e6365000000000000'
  says: one unit more is refused
  for:
  - notes
- id: susds-other
  call: '0x84b9700e28b23f873b82c1beb23d86c091b6079e'
  data: '0x2e567b36000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000016133ccc29d257a8990c4ed00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7311111111111111111111111111111111111111115f5260205ff3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000274c31546f6b656e476174657761792f6f6e6c792d636f756e746572706172742d6761746577617900000000000000000000000000000000000000000000000000'
  says: from another Arbitrum sender it is refused
  for:
  - notes
- id: dai-pays
  call: '0xd3b5b60020504bc3489d6949d545893982ba3011'
  data: '0x2e567b360000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000c18ffcf4bcd26c30bc13100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x73467194771dae2967aef3ecbedd3bf9a310c76c655f5260205ff3'
  is: 0x
  says: on a message Arbitrum's bridge reports as sent by the gateway's Arbitrum side, Sky's DAI gateway pays out all the DAI in the same escrow
  for:
  - notes
  - whose
- id: dai-more
  call: '0xd3b5b60020504bc3489d6949d545893982ba3011'
  data: '0x2e567b360000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000c18ffcf4bcd26c30bc13200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x73467194771dae2967aef3ecbedd3bf9a310c76c655f5260205ff3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000184461692f696e73756666696369656e742d62616c616e63650000000000000000'
  says: one unit more is refused
  for:
  - notes
- id: dai-other
  call: '0xd3b5b60020504bc3489d6949d545893982ba3011'
  data: '0x2e567b360000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000c18ffcf4bcd26c30bc13100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7311111111111111111111111111111111111111115f5260205ff3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000184f4e4c595f434f554e544552504152545f474154455741590000000000000000'
  says: from another Arbitrum sender it is refused
  for:
  - notes
- id: wsteth-pays
  call: '0x0f25c1dc2a9922304f2eac71dca9b07e310e8e5a'
  data: '0x2e567b360000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000acd4a944b83169dd6ef00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7307d4692291b9e30e326fd31706f686f83f331b825f5260205ff3'
  is: 0x
  says: on a message Arbitrum's bridge reports as sent by the gateway's Arbitrum side, Lido's gateway pays out all its wstETH
  for:
  - notes
  - whose
- id: wsteth-more
  call: '0x0f25c1dc2a9922304f2eac71dca9b07e310e8e5a'
  data: '0x2e567b360000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000acd4a944b83169dd6f000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7307d4692291b9e30e326fd31706f686f83f331b825f5260205ff3'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002645524332303a207472616e7366657220616d6f756e7420657863656564732062616c616e63650000000000000000000000000000000000000000000000000000'
  says: one unit more is refused
  for:
  - notes
- id: wsteth-other
  call: '0x0f25c1dc2a9922304f2eac71dca9b07e310e8e5a'
  data: '0x2e567b360000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000acd4a944b83169dd6ef00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7311111111111111111111111111111111111111115f5260205ff3'
  reverts_with: '0xe36e2eb2'
  says: from another Arbitrum sender it is refused
  for:
  - notes
- id: usdc-pays
  call: '0xcee284f754e854890e311e3280b767f80797180d'
  data: '0x2e567b36000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000002afc514a48eb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x73096760f208390250649e3e8763348e783aef55625f5260205ff3'
  is: 0x
  says: on a message Arbitrum's bridge reports as sent by the gateway's Arbitrum side, the USDC gateway pays out all its USDC
  for:
  - notes
  - whose
- id: usdc-more
  call: '0xcee284f754e854890e311e3280b767f80797180d'
  data: '0x2e567b36000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000002afc514a48ec00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x73096760f208390250649e3e8763348e783aef55625f5260205ff3'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002645524332303a207472616e7366657220616d6f756e7420657863656564732062616c616e63650000000000000000000000000000000000000000000000000000'
  says: one unit more is refused
  for:
  - notes
- id: usdc-other
  call: '0xcee284f754e854890e311e3280b767f80797180d'
  data: '0x2e567b36000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000002afc514a48eb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a'
  override:
    '0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x7311111111111111111111111111111111111111115f5260205ff3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000184f4e4c595f434f554e544552504152545f474154455741590000000000000000'
  says: from another Arbitrum sender it is refused
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "12732c3090480d756681b660a49240fc7e3a273632b36ab2041fd7b34e1faa6b"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "250d229106109aa84d3aa8f72271b63e006190f6a84bf43ef3883bc0ad5c5ce9"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "11233f2c30c8f390da3a73087724f1ff3bc9db6e17389d87145968df40d9b9fd"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Offchain Labs lists this address as Arbitrum One's proverHostIo (OffchainLabs/nitro-contracts, scripts/files/a"
  claims: "32f4516bd95e824be9835f2ac24c762954a7f72738a7b8d85311933848147ce9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: Offchain Labs' own Arbitrum One deployment file names this address proverHostIo at a full commit; the KZG, rollup and batcher checks re-run at the block."
  claims: "e6c104d73ca6dc9013e51fb609cd1fde39be0ef7514082a4a574a59ac722a0ef"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readBlobPreimagePart stores a value once precompile 0x0a accepts the opening; the verified source carries Offchain Labs' copyright for Arbitrum"
  claims: "5ba358e9e626fd7494b7c8b6fe37f3a333e0aa3c4fff5ae261538bbfa8d42009"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated MEDIUM by the 19:48 ruling: the inbox takes a blob batch from any batch poster (line 355), its blob switch is immutable, and no setter refuses only blobs."
  claims: "247a66bfa765958fe08ea42500a2cb21992c9baf5f2dd7edbcdf55f494d151b0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SequencerInbox.sol:355 takes blobs from any batch poster and no owner setter refuses only blobs; the four custom gateways pay in full on the bridge's word, amounts and prices re-read: $653,157,210 added."
  claims: "2c0a6ea5f2aa6e7094f09a9af74722ea9405206450ffdea48fa94d3916c5b623"
related: []
---

## What happens

Arbitrum One and Nova's fraud proofs read L1 blob data here. A word is accepted once the KZG precompile accepts its proof, so whoever holds the setup's secret can forge it for a posted blob, and the dispute follows it. Calldata batches don't end this: a stolen batch poster's key can add a blob.

## Evidence

- Lines 174-192 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf) accept a word once precompile 0x0a accepts its KZG proof.
- One's challenge manager and Nova's both chain to this contract as their one-step-proof entry's HostIo prover ([One's manager](https://etherscan.io/address/0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0#readContract), [Nova's](https://etherscan.io/address/0xfe66b18ef1b943f8594a2710376af4b01acfa688#readContract)).
- One's sequencer posts its batches as blobs ([a batch before the block](https://etherscan.io/tx/0x188ec75d1dbd1aab6f1d4153c496e7048698c4091bb76958d04bdbd3bef0d5b0)).

## Reviewer notes

### Mechanism

`executeReadPreImage` is one step of the one-step proof: for an instruction asking for an Ethereum versioned-hash preimage (`argumentData == 2`), the prover supplies a KZG proof whose first 32 bytes equal the leaf's claimed hash, and precompile 0x0a must accept it. The point z is fixed by the requested offset (lines 195-219); the value the proof claims at z becomes the answer and is written into the machine's memory. The leaf comes from the real blob transaction, fixed before the dispute; the ceremony's secret lets a prover open that commitment at that z to any value. Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 355); on Nova, also a validator's. No setting refuses only blobs: the owner's setters (lines 779-850) cover time limits, posters, keysets, sequencers and the poster manager, and the delay buffer; the switch for blobs, hostChainIsArbitrum (line 130), is immutable; setIsBatchPoster(poster, false) stops calldata too.

### Checks

- Value: One's `Bridge` held $1,402,047,097; One's `L1ERC20Gateway` held $626,988,114; Nova's `Bridge` held $7,348,710; Nova's `L1ERC20Gateway` held $287,792. Four custom gateways of One also pay on its bridge's word, each run in full: 426,995,432 sUSDS ($476,826,560) and 14,625,165 DAI ($14,618,043) from Sky's L1Escrow `0xa10c7ce4`, 51,011 wstETH ($114,461,393), 47,263,184 USDC ($47,251,214). Sum $2,689,828,922; no others were read.
- `proverHostIo()` names this contract, chained from each rollup: One's `rollup -> challengeManager -> oneStepProofEntry -> proverHostIo`; Nova's chain reaches the same `oneStepProofEntry` and the same `proverHostIo`. Both chains share one deployment.
- One lets anyone validate; Nova only whitelisted validators.
- One's and Nova's sequencer inboxes each took a type-3 batch from an authorized poster before the block (3 and 1 blobs).
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.
- Dispute window: a blob the chain itself posted stays open to a forged opening, with no poster's key needed, until its window closes.
- Team: Offchain Labs lists this address as Arbitrum One's proverHostIo (OffchainLabs/nitro-contracts, scripts/files/arb1DeployedContracts.json line 13 at b60e33f4), and line 1 of the source is copyright Offchain Labs.

### History

- 2026-12-09: reported (KZG openings of blob preimages in Arbitrum's interactive fraud proofs).
- 2026-12-09: second reading (#338): notes corrected on z, which the offset fixes; LOW unchanged.
- 2026-12-09: team name checked for #582.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
- 2026-12-26: value from $2,036,671,712 to $2,689,828,922: four custom gateways added.
