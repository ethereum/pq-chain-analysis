---
id: safe-cd35671d-admin-owner-keys
format: 2
title: "Five forged keys can take over the timelock behind Ondo's stock tokens"
status: confirmed
severity: MEDIUM
justification: "Five forged keys take over the tokens after two hours; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  name: "Safe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcd35671dcab88d05ee29dc4d360181529390b17f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 698929661
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 172
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 203
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  fn: "getOwners()(address[])"
  is: ["0x58417f57f29c6b03114129e0eb59a174b1f41504", "0x189d409b807ac1949fe82c143270992fe9457607", "0x60f030d621a4ab27dff024a8e43eb36e2d95fb02", "0xaa1e4eef723ceadd137b3ad39ea540da4b092f8e", "0xece6bc29f718085a30b7bc14162b0fad4737e5d0", "0x020679ff2bc53758bebad1bbe0ab0cf7c1bed241", "0x6a95a204ad4a6842b2f0ae3bbb59f35e85594f46", "0x74a4c329aa5a6bfa16bd32baf37209f4c632173d", "0x81961c315e38badc02c014a13dd1d4b3dab81d15"]
  says: "its nine owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x58417f57f29c6b03114129e0eb59a174b1f41504"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x189d409b807ac1949fe82c143270992fe9457607"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x60f030d621a4ab27dff024a8e43eb36e2d95fb02"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xaa1e4eef723ceadd137b3ad39ea540da4b092f8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xece6bc29f718085a30b7bc14162b0fad4737e5d0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x020679ff2bc53758bebad1bbe0ab0cf7c1bed241"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x6a95a204ad4a6842b2f0ae3bbb59f35e85594f46"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x74a4c329aa5a6bfa16bd32baf37209f4c632173d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x81961c315e38badc02c014a13dd1d4b3dab81d15"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  fn: "nonce()(uint256)"
  is: 3
  says: "it has run 3 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000058417f57f29c6b03114129e0eb59a174b1f41504000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000058417f57f29c6b03114129e0eb59a174b1f41504000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: beacon-owner
  call: "0x985462c9aa4d6c3ad59ae6e1e9c0c11347ed1598"
  fn: "owner()(address)"
  is: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  says: "the timelock owns the contract that names the code of 68 of Ondo's stock tokens"
  for: [what, evidence-2, justification, notes]
- id: beacon-owner-2
  call: "0x4599aa6779223849e5058f917ed89c83da0864cd"
  fn: "owner()(address)"
  is: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  says: "and the one for nine more"
  for: [what, evidence-2, notes]
- id: usdon-admin
  call: "0xace8e719899f6e91831b18ae746c9a965c2119f1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"]
  is: true
  says: "the timelock is also the admin of USDon"
  for: [what, notes]
- id: usdon-proxy
  storage: "0xace8e719899f6e91831b18ae746c9a965c2119f1"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000005244a3d8e6534d253c11b9459a4c4c6d3b2361dd"
  says: "this proxy admin can replace USDon's code"
  for: [what, notes]
- id: usdon-proxy-owner
  call: "0x5244a3d8e6534d253c11b9459a4c4c6d3b2361dd"
  fn: "owner()(address)"
  is: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  says: "and obeys the timelock"
  for: [what, notes]
- id: wait
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  fn: "getMinDelay()(uint256)"
  is: 7200
  says: "an order waits two hours, in seconds"
  for: [what, evidence-3, justification, notes]
- id: new-code
  call: "0x985462c9aa4d6c3ad59ae6e1e9c0c11347ed1598"
  data: "0x3659cfe6000000000000000000000000ebbcb2cee51c2fee4062c9c1270dcb98b0b22250"
  from: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  is: "0x"
  says: "the timelock can change the tokens' code (here to the code they have)"
  for: [what, evidence-2, justification, notes]
- id: new-code-stranger
  call: "0x985462c9aa4d6c3ad59ae6e1e9c0c11347ed1598"
  data: "0x3659cfe6000000000000000000000000ebbcb2cee51c2fee4062c9c1270dcb98b0b22250"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: tokens
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5563483dc3629b82399e66ae6904f6d845c1cea3/multisig-power/fork/ondo-tokens.tsv"
  says: "the 78 tokens with their supply and price, $698.9 million in all"
  for: [what, notes]
- id: admin
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xcd35671dcab88d05ee29dc4d360181529390b17f"]
  is: true
  says: "this Safe is the admin of the timelock"
  for: [what, evidence-2, justification]
- id: power-1
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0x2f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc100000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  is: "0x"
  says: "the Safe can let any account order calls in the timelock"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0x2f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc100000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: power-2
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0x2f2ff15dd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e6300000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  is: "0x"
  says: "and run them"
  for: [what, evidence-2, justification, notes]
- id: power-2-stranger
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0x2f2ff15dd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e6300000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  data: "0x6a7612020000000000000000000000003715b2154d2ff4c5b027c7a1f734b53f27bc34f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc100000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145c1db91dd6c02e8213af08007fa4a97ac5c5457fba0e2339047c3561e8c54e7b64a46d53ed440106470bc0a502822ca732163b7cd23d071109947fdbb606696f41b950bc27d70ffa5857fd18e968360f8110065ce076a615a67e3dda5f506dfae7520a8bc544af9b5c7d759bd522cc940bd3ed03b78e28fdd72038375c0dfcbb5a31cb5989270ae258b119ee36942ae488d146175f88fb702da73eeffa987cfe4424138974bc75f9cd30f5f3e6663ca7a6b1d226f21920d3b3368d7a05f66eaa11c431c28ca6f9725f66273eea4a3950fca5535b273da1b4fcb83bf949cc0a41abe1b812bf77f7cc7aac2cb254fb84f9249c478a1c2428d65f326a7432eb947eb196bd51cc282364685deb35f22b93aca665fedef986101b099e1267e4ee3915d7fcdf0bc18b26fe3dbac782bf6932a6eda201a5b140f514c00aa65afe81a434c6e810c951c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcd35671dcab88d05ee29dc4d360181529390b17f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  data: "0x6a7612020000000000000000000000003715b2154d2ff4c5b027c7a1f734b53f27bc34f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc100000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145c1db91dd6c02e8213af08007fa4a97ac5c5457fba0e2339047c3561e8c54e7b64a46d53ed440106470bc0a502822ca732163b7cd23d071109947fdbb606696f41b950bc27d70ffa5857fd18e968360f8110065ce076a615a67e3dda5f506dfae7520a8bc544af9b5c7d759bd522cc940bd3ed03b78e28fdd72038375c0dfcbb5a31cb5989270ae258b119ee36942ae488d146175f88fb702da73eeffa987cfe4424138974bc75f9cd30f5f3e6663ca7a6b1d226f21920d3b3368d7a05f66eaa11c431c28ca6f9725f66273eea4a3950fca5535b273da1b4fcb83bf949cc0a41abe1b812bf77f7cc7aac2cb254fb84f9249c478a1c2428d65f326a7432eb947eb196bd51cc282364685deb35f22b93aca665fedef986101b099e1267e4ee3915d7fcdf0bc18b26fe3dbac782bf6932a6eda201a5b140f514c00aa65afe81a434c6e810c951c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  data: "0x6a7612020000000000000000000000003715b2154d2ff4c5b027c7a1f734b53f27bc34f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc100000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c1db91dd6c02e8213af08007fa4a97ac5c5457fba0e2339047c3561e8c54e7b64a46d53ed440106470bc0a502822ca732163b7cd23d071109947fdbb606696f41b950bc27d70ffa5857fd18e968360f8110065ce076a615a67e3dda5f506dfae7520a8bc544af9b5c7d759bd522cc940bd3ed03b78e28fdd72038375c0dfcbb5a31cb5989270ae258b119ee36942ae488d146175f88fb702da73eeffa987cfe4424138974bc75f9cd30f5f3e6663ca7a6b1d226f21920d3b3368d7a05f66eaa11c431c28ca6f9725f66273eea4a3950fca5535b273da1b4fcb83bf949cc0a41abe1b812bf77f7cc7aac2cb254fb84f9249c478a1c2428d65f326a7432eb947eb196bd51c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcd35671dcab88d05ee29dc4d360181529390b17f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5563483dc3629b82399e66ae6904f6d845c1cea3/multisig-power/fork/ondo-timelock.txt"
  says: "the run on a fork: five keys, and what leaves; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-cd35-1-seen
  tx: "0xa4d7560a031676fb19d4fbf3b16ee67b7f8fcffba4dd576197cf870b9f7800b2"
  to: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-cd35-2-seen
  tx: "0xa4d7560a031676fb19d4fbf3b16ee67b7f8fcffba4dd576197cf870b9f7800b2"
  to: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-cd35-3-seen
  tx: "0xa4d7560a031676fb19d4fbf3b16ee67b7f8fcffba4dd576197cf870b9f7800b2"
  to: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-cd35-4-seen
  tx: "0x6eeefddce4e17b57bd51b62bcf0ffef36c2342b7e8824ca6d8c8a56f85eb9903"
  to: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-cd35-5-seen
  tx: "0xa4d7560a031676fb19d4fbf3b16ee67b7f8fcffba4dd576197cf870b9f7800b2"
  to: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: usdc-keeper
  call: "0x95fecdd21d48426d3bad195c6a3f0686e6b4d635"
  fn: "withdrawAddress()(address)"
  is: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  says: "an Ondo contract takes USDC from another Ondo Safe"
  for: [whose, notes]
- id: own-usdon
  call: "0xace8e719899f6e91831b18ae746c9a965c2119f1"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"]
  is: 30902785295754174208707131
  says: "Ondo's own Safe holds 30,902,785 USDon, 4.4% of the $698.9 million"
  for: [whose, notes]
- id: redeem
  source: "0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c"
  file: "contracts/globalMarkets/tokenManager/GMTokenManager.sol"
  line: 277
  has: "IERC20(quote.asset).safeTransferFrom("
  says: "Ondo's token manager takes a holder's stock tokens back"
  for: [whose, notes]
- id: redeem-pays
  source: "0x2c158bc456e027b2affccadf1bdbd9f5fc4c5c8c"
  file: "contracts/globalMarkets/tokenManager/GMTokenManager.sol"
  line: 311
  has: "IERC20(receiveToken).safeTransfer(_msgSender(), receiveAmount);"
  says: "and pays the holder for them"
  for: [whose, notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/266b93169c240c3c176030a04571591c8a4d8c53/pool-money/README.md"
  says: "25,516 accounts hold the 78 tokens, the largest 6.3%"
  for: [whose, notes]
- id: second-cancels
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0x2e55b738f5969eea10fb67e326bee5e2fa15a2cc"]
  is: true
  says: "the second Safe may cancel an order in the timelock"
  for: [notes]
- id: other-cancels
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xff1621ee754512b34a6bd62a941cc4d5e4d0b85b"]
  is: true
  says: "this account may cancel an order in the timelock"
  for: [notes]
- id: strike-second
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0xd547741ffd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f7830000000000000000000000002e55b738f5969eea10fb67e326bee5e2fa15a2cc"
  from: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  is: "0x"
  says: "this Safe can take the right to cancel from the second Safe, with no wait"
  for: [notes]
- id: strike-other
  call: "0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1"
  data: "0xd547741ffd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783000000000000000000000000ff1621ee754512b34a6bd62a941cc4d5e4d0b85b"
  from: "0xcd35671dcab88d05ee29dc4d360181529390b17f"
  is: "0x"
  says: "this Safe can take the right to cancel from the other account, with no wait"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Timelock admin, five of nine EOA keys (7 seen), 2h delay and 78 tokens' control hold; revokeRole of 2e55b738 and ff1621ee works at once from this Safe, so 'nobody can stop it' is backed."
  claims: "ade3580996a89d60e3bf3997be1147b7ef5977b923c59c95d4d5ea44d59c71a0"
related: [safe-71a4d411-admin-owner-keys]
---

## What happens

This Safe is the admin of the timelock that can replace the code of 77 of Ondo's stock tokens and of USDon. It obeys five of its nine ECDSA keys. A quantum attacker who derives five gives himself the rights to order and run calls, and rewrites the tokens two hours later.

## Evidence

- [This Safe](https://etherscan.io/address/0xcd35671dcab88d05ee29dc4d360181529390b17f) needs five of its nine owners, all ECDSA keys. It has no guard or module.
- It is the admin of [the timelock](https://etherscan.io/address/0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1), which owns [the code of most tokens](https://etherscan.io/address/0x985462c9aa4d6c3ad59ae6e1e9c0c11347ed1598), and can give any account the rights to order and run calls there, with no wait.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5563483dc3629b82399e66ae6904f6d845c1cea3/multisig-power/fork/ondo-timelock.txt), five forged keys take over the timelock and the tokens. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The Safe gives the attacker the timelock's rights to order and to run calls. He orders new code for the tokens and runs it himself after two hours. The timelock is also the admin of every token, so it can give out the right to mint.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the market value of 78 tokens, their supply at DefiLlama's prices, an upper bound: nobody could sell them all. The largest are IVVon ($63.4 million) and SPYon ($48.2 million).
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- Who can stop it in the two hours: nobody. The Safe `0x2e55b738` and the account `0xff1621ee` can cancel an order, but this Safe can take that right from both first, with no wait (strike-second, strike-other).
- The run changes the code of 68 tokens; the other nine and USDon obey the same timelock.
- Four keys of `0x71a4d411` can do the same.
- Each key-seen check names a transaction whose signatures show an owner's public key.
- Whose money: mixed. Ondo's own Safe `0x3312cc37` holds 4.4% of it, 30.9 million USDon. 25,515 other accounts hold the rest, none above 6.3%; who owns the largest isn't known. Holders can sell the tokens back to Ondo.
- `0x71a4d411`'s card counts the same $698.9 million. Don't add them.

### History

- 2026-12-31: found by reading who holds the rights to move what contracts hold (#209).
- 2027-01-01: whose money it is, read from the tokens' holders (#7105).
- 2027-01-01: the card counted on two others to cancel. This Safe can take that right from them first, now shown by checks (#6869).
