---
id: gnosissafe-30a5066b-staked-eth-owner-keys
format: 2
title: "Three forged keys can send away the ETH this Safe has staked"
status: candidate
severity: MEDIUM
justification: "Three forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x30a5066b2c6efa86e48bb304172debbdb83fe01c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5300052
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "getOwners()(address[])"
  is: ["0xb38d24ef7234118adfaf663c6cd690520144c72c", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x7907e88eadeb927c372960ad92f412e24f6497ee", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  says: "its six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xb38d24ef7234118adfaf663c6cd690520144c72c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x95cedc6cae970e28c400ca280ba7e19d40f13be9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x7907e88eadeb927c372960ad92f412e24f6497ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "nonce()(uint256)"
  is: 13
  says: "it has run 13 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b38d24ef7234118adfaf663c6cd690520144c72c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b38d24ef7234118adfaf663c6cd690520144c72c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/30a5066b.tsv"
  says: "its 108 validators with 3,457 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000030a5066b2c6efa86e48bb304172debbdb83fe01c00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e210164c197f6316c058188ff30ef2c8139c6d022b96d96984a89d5487c909a12e0a898a8f743876eb20d815ddb13024b70cb91f55cd0c430711d89ef26741df1cf615c4138e906f32961bcf1c61514d3d0185c27a77ce06932feb52e42cb13b926e582eb44c48a4e9b263ffe718d5435f5646e8ac11ade39d53f071c83595c72b1c6ffb97394614b33e63883f43ee712c98536edf71bd0d4a33ae69de66353afd824d92a792a92942d39a71819dbd481549c78746e78e52cf8cde59f17d1f0f298a1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x30a5066b2c6efa86e48bb304172debbdb83fe01c":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x30a5066b2c6efa86e48bb304172debbdb83fe01cb86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000030a5066b2c6efa86e48bb304172debbdb83fe01c00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e210164c197f6316c058188ff30ef2c8139c6d022b96d96984a89d5487c909a12e0a898a8f743876eb20d815ddb13024b70cb91f55cd0c430711d89ef26741df1cf615c4138e906f32961bcf1c61514d3d0185c27a77ce06932feb52e42cb13b926e582eb44c48a4e9b263ffe718d5435f5646e8ac11ade39d53f071c83595c72b1c6ffb97394614b33e63883f43ee712c98536edf71bd0d4a33ae69de66353afd824d92a792a92942d39a71819dbd481549c78746e78e52cf8cde59f17d1f0f298a1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000030a5066b2c6efa86e48bb304172debbdb83fe01c00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e210164c197f6316c058188ff30ef2c8139c6d022b96d96984a89d5487c909a12e0a898a8f743876eb20d815ddb13024b70cb91f55cd0c430711d89ef26741df1cf615c4138e906f32961bcf1c61514d3d0185c27a77ce06932feb52e42cb13b926e582eb44c48a4e9b263ffe718d5435f5646e8ac11ade39d53f071c83595c72b1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x30a5066b2c6efa86e48bb304172debbdb83fe01c":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000030a5066b2c6efa86e48bb304172debbdb83fe01c0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3e6d0544c86e83da8be4df6d3e4ee4c227c30fb7d2c5b51671fd6514d9b787cbc4826a7ffc0790bce3e69a39f88b2feba15b72fce60eb7310a02c73090f3860d41c631cc374feac83fd40a9f78334c405b0f4d54685c4d0e99ed0a46491fe148e822a0c7b6b633f94df230753d54c8526bf49169ec71d8ae6ad03684d87d31020401b6467317389704a8d90f0e9157b1e4e55f89d916daa54abfa04d9e1249037e20a0f51c7b2d1d9721d571fc005c0ff412e19c7d1325311300692d01f43d5e6f89b1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x30a5066b2c6efa86e48bb304172debbdb83fe01c":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x30a5066b2c6efa86e48bb304172debbdb83fe01cb86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000030a5066b2c6efa86e48bb304172debbdb83fe01c0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b86882e574471b5881926515931fea6a74be52c21b8d1a8a75f7c3222c36a06f24c51b74f3c96eeec62f22a64932deef958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082e6d0544c86e83da8be4df6d3e4ee4c227c30fb7d2c5b51671fd6514d9b787cbc4826a7ffc0790bce3e69a39f88b2feba15b72fce60eb7310a02c73090f3860d41c631cc374feac83fd40a9f78334c405b0f4d54685c4d0e99ed0a46491fe148e822a0c7b6b633f94df230753d54c8526bf49169ec71d8ae6ad03684d87d31020401b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x30a5066b2c6efa86e48bb304172debbdb83fe01c":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: other-safe
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getOwners()(address[])"
  is: ["0xb2edbefc5571a4b8189b81ee93966278aca60e36", "0x368e10c83440f3d1e14bfb8a6af363473b963915", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  says: "another Safe has four of the same owners"
  for: [what, notes]
- id: other-safe-need
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three of them"
  for: [what, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x30a5066b2c6efa86e48bb304172debbdb83fe01c"]
  is: 350922914418533821308
  says: "the Safe holds 351 ETH"
  for: [what, notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-7dc3b586-owner-ecdsa-keys]
---

## What happens

This Safe is the withdrawal address of validators with 3,457 ETH staked. It obeys three of its six ECDSA keys. An attacker who derives three merges the stake into his own validators over weeks. It also holds $538,106 itself. Three keys it shares with another Safe empty that one too, $11.2 million.

## Evidence

- [This Safe](https://etherscan.io/address/0x30a5066b2c6efa86e48bb304172debbdb83fe01c) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/30a5066b.tsv) lists its 108 validators with 3,457 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 3,457.05 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $538,106 at the block (351 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- No deposit names this Safe: its validators got this withdrawal address later, so the deposits don't show who paid.
- Who paid for the validators staked today, matched by public key (stakers): 0x5efaefd5, never an owner, 3,456 ETH.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
