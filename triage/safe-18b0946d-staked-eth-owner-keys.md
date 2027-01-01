---
id: safe-18b0946d-staked-eth-owner-keys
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
  address: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1962964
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
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "its six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xe553e0afffd47dde12883c54cfe0e86dac19451a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x351df491a901fc53c2b3a7766269c08d0e58cd9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x07d9d872eb5cf65f734a28307ee0d457d8daefae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x03e73c992444f4308602fb97d03f42a3028cad8d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "nonce()(uint256)"
  is: 1
  says: "it has run 1 transaction, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0x41675c099f32341bf84bfc5382af534df5c7461a"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/18b0946d.tsv"
  says: "its 40 validators with 1,280 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000018b0946d4b48c3fdee720093d336e4e52c0b7fd000000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c301878f1d629d6ba7e5036d3cccb39feaa74c6f1bd4b71831c7e0ca76b015070808158440bf508d9af08f320f7503d4b81c04f63563eeb7565ce573d92550ff791b050819e013756ce66efd5e637b8e80eeb25dd9a7c23358656d34a01baafaac474d6314ab7b990202432e0450dafeff254bf3b1f498dc3def01b5a0e9832ddec91c301b564e989e7333f316f3ccdd1950d39294200104ff847bbc2650853611878a01e1a75851e29e0483d46e5ab58fb923bbfe2e06b1c8bfc6ae7e5f57767601441b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd08fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000018b0946d4b48c3fdee720093d336e4e52c0b7fd000000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c301878f1d629d6ba7e5036d3cccb39feaa74c6f1bd4b71831c7e0ca76b015070808158440bf508d9af08f320f7503d4b81c04f63563eeb7565ce573d92550ff791b050819e013756ce66efd5e637b8e80eeb25dd9a7c23358656d34a01baafaac474d6314ab7b990202432e0450dafeff254bf3b1f498dc3def01b5a0e9832ddec91c301b564e989e7333f316f3ccdd1950d39294200104ff847bbc2650853611878a01e1a75851e29e0483d46e5ab58fb923bbfe2e06b1c8bfc6ae7e5f57767601441b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000018b0946d4b48c3fdee720093d336e4e52c0b7fd000000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008201878f1d629d6ba7e5036d3cccb39feaa74c6f1bd4b71831c7e0ca76b015070808158440bf508d9af08f320f7503d4b81c04f63563eeb7565ce573d92550ff791b050819e013756ce66efd5e637b8e80eeb25dd9a7c23358656d34a01baafaac474d6314ab7b990202432e0450dafeff254bf3b1f498dc3def01b5a0e9832ddec91c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000018b0946d4b48c3fdee720093d336e4e52c0b7fd00000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c39407f0325f989761ce5aff37ea2980faabfab526a7c10ef63ac9556a9e9c1020549c6d904c8e0f8ec87f804dd531962715243c294d3af9d89158db153b0ae8261c24f5e8474e66ce6dfad1aace39b889883317805fc8fdbd7fbf9ad768e7eef39a1ef371658a174ce97f9480721c7668c08ad1ec02855db9bcac1f30406bb591b91c03bbd5de8f483bf481c630a58662a479486bf1accc3f886ad4627061b7e9024543d48c8773cc5512aab317ba4244a72a8fa700b92b332d6882f153540ac675741c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd08fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000018b0946d4b48c3fdee720093d336e4e52c0b7fd00000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608fbd23c9e8a0ef356b24e11babd33c2e521b42433aa2ffc77993dfa53f96cd3292327eac914a84e27a5cbaab1c6600ae958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000829407f0325f989761ce5aff37ea2980faabfab526a7c10ef63ac9556a9e9c1020549c6d904c8e0f8ec87f804dd531962715243c294d3af9d89158db153b0ae8261c24f5e8474e66ce6dfad1aace39b889883317805fc8fdbd7fbf9ad768e7eef39a1ef371658a174ce97f9480721c7668c08ad1ec02855db9bcac1f30406bb591b91c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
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
  args: ["0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"]
  is: 11171949924000000000
  says: "the Safe holds 11.2 ETH"
  for: [what, notes]
- id: same-owners
  call: "0x36301dea4176d305060b3606701fc051230ea3bb"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "another Safe has the same owners"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 1,280 ETH from one account"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-36301dea-staked-eth-owner-keys, gnosissafe-6ca0337c-staked-eth-owner-keys, safe-73757504-staked-eth-owner-keys]
---

## What happens

This Safe is the withdrawal address of validators with 1,280 ETH staked. It obeys three of its six ECDSA keys. An attacker who derives three merges the stake into his own validators over weeks. It also holds $17,128. The same owners have twenty-three more such Safes: 29,412 ETH in all.

## Evidence

- [This Safe](https://etherscan.io/address/0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/18b0946d.tsv) lists its 40 validators with 1,280 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,280.38 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $17,128 at the block (11.2 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0x8e697774, not an owner, 1,280 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.
- The 23 other Safes with the same six owners are in the [list](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv); one is checked here.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
