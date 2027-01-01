---
id: safe-e1fdf98f-staked-eth-owner-keys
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
  address: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1fdf98f0dc1695af061692346e53a622e0a599f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1325006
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
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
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
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  fn: "nonce()(uint256)"
  is: 4
  says: "it has run 4 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/e1fdf98f.tsv"
  says: "its 40 validators with 1,280 ETH; 864 ETH in 27 of them can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000e1fdf98f0dc1695af061692346e53a622e0a599f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32b09f22c26e8bbb40b9efe692989802876882613cdb5140a0b208b87b22789fb7ac5ae9f28672eb05939f4ae5afdee56a14fd87ba73395e56aa3441d73b52d781b72394da3330f9684f78991b1f77ced67fdaa4766e72e1e081ca8346f3cd7d208670fa60faf1679bd2bf537268ee59cd81fcc48faaa90e49ef56454a853148c721b0ce6bf69e5cca95157e72447c80a4192906b8debf5d0e0417e27118dcefd171346e205aecd2d884db93ba839c813415c6b0d92496b537b8f99bb562f9aa009531b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xe1fdf98f0dc1695af061692346e53a622e0a599f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xe1fdf98f0dc1695af061692346e53a622e0a599fb63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000e1fdf98f0dc1695af061692346e53a622e0a599f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32b09f22c26e8bbb40b9efe692989802876882613cdb5140a0b208b87b22789fb7ac5ae9f28672eb05939f4ae5afdee56a14fd87ba73395e56aa3441d73b52d781b72394da3330f9684f78991b1f77ced67fdaa4766e72e1e081ca8346f3cd7d208670fa60faf1679bd2bf537268ee59cd81fcc48faaa90e49ef56454a853148c721b0ce6bf69e5cca95157e72447c80a4192906b8debf5d0e0417e27118dcefd171346e205aecd2d884db93ba839c813415c6b0d92496b537b8f99bb562f9aa009531b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000e1fdf98f0dc1695af061692346e53a622e0a599f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822b09f22c26e8bbb40b9efe692989802876882613cdb5140a0b208b87b22789fb7ac5ae9f28672eb05939f4ae5afdee56a14fd87ba73395e56aa3441d73b52d781b72394da3330f9684f78991b1f77ced67fdaa4766e72e1e081ca8346f3cd7d208670fa60faf1679bd2bf537268ee59cd81fcc48faaa90e49ef56454a853148c721b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xe1fdf98f0dc1695af061692346e53a622e0a599f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000e1fdf98f0dc1695af061692346e53a622e0a599f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c31616778a5060d37e1d1d7999780124651aff7bafece0eec7250615046f46d70a653c1733ca95e48396a7a558e474f52bdb47ebd8a0da9beced909a62df7c62a41c8022dec2d19dc66aa208e7241dacf27a9c96f1b3b3c113998dbb0ca81997e4733109d12d1508e34ad521dd7f73c27c20d769057eb3d3869c0767c113d86d8be51bd88d82e2ea45a811fa6bfeacb45a1090f4f4542939db6dfff3cc8c8da565c8b56da7c016ab662babb90107369a4151ebe0a4a1bc0342787b233b737a441f2b401b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xe1fdf98f0dc1695af061692346e53a622e0a599f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xe1fdf98f0dc1695af061692346e53a622e0a599fb63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000e1fdf98f0dc1695af061692346e53a622e0a599f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b63407d3f2bfd4cacf79d55df70e84299a5338c55b3ed1e5e7ebc7345549faa343006ad18a15249e3cbcce4886435eaa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000821616778a5060d37e1d1d7999780124651aff7bafece0eec7250615046f46d70a653c1733ca95e48396a7a558e474f52bdb47ebd8a0da9beced909a62df7c62a41c8022dec2d19dc66aa208e7241dacf27a9c96f1b3b3c113998dbb0ca81997e4733109d12d1508e34ad521dd7f73c27c20d769057eb3d3869c0767c113d86d8be51b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xe1fdf98f0dc1695af061692346e53a622e0a599f":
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
  args: ["0xe1fdf98f0dc1695af061692346e53a622e0a599f"]
  is: 4273913394000000000
  says: "the Safe holds 4.3 ETH"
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

This Safe is the withdrawal address of validators with 864 ETH that can still be ordered out. It obeys three of its six ECDSA keys. Whoever derives three merges it into his own validators over weeks. It also holds $6,552. The same owners have twenty-three more such Safes: 29,412 ETH in all.

## Evidence

- [This Safe](https://etherscan.io/address/0xe1fdf98f0dc1695af061692346e53a622e0a599f) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/e1fdf98f.tsv) lists its 40 validators with 1,280 ETH; 27 are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 864.26 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $6,552 at the block (4.3 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Not counted: 416 ETH in 13 validators that already exit or can't take an order yet. What exits arrives in the Safe.
- Who paid the stake's deposits: 0x5a436013, not an owner, 1,280 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.
- The 23 other Safes with the same six owners are in the [list](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv); one is checked here.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
