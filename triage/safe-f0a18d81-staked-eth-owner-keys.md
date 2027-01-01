---
id: safe-f0a18d81-staked-eth-owner-keys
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
  address: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0a18d81c9cb70751896407f1ce0a3a514bc9358#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1962538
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
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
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
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  fn: "nonce()(uint256)"
  is: 4
  says: "it has run 4 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f0a18d81.tsv"
  says: "its 40 validators with 1,280 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f0a18d81c9cb70751896407f1ce0a3a514bc935800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad61710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ef08aff5a5522ba387d293af46a78fe64b464487596fdefc9536a0f45697f589753f5df88ff1adf34666ff6629bb0d07b92ee7d2b5b906dd7a2dc15bde26ba0e1cb6193c14acd6c1b8dc17301e62902a7aa72a987dc10a5aa74e4ee4021f027efe12fe14366b2d24b66fa161f5d36d3eecab0af13aa086f52ee8e182ce667be5581b08759e5e22ba527490f542b0b7665e2066b4424fb1adae68f7033c380ec2c73d609046f3e06aa7513be94061fd05bc83bce90261e258f385ee45fe3f49dbe2b81b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad61710000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f0a18d81c9cb70751896407f1ce0a3a514bc935800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad61710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ef08aff5a5522ba387d293af46a78fe64b464487596fdefc9536a0f45697f589753f5df88ff1adf34666ff6629bb0d07b92ee7d2b5b906dd7a2dc15bde26ba0e1cb6193c14acd6c1b8dc17301e62902a7aa72a987dc10a5aa74e4ee4021f027efe12fe14366b2d24b66fa161f5d36d3eecab0af13aa086f52ee8e182ce667be5581b08759e5e22ba527490f542b0b7665e2066b4424fb1adae68f7033c380ec2c73d609046f3e06aa7513be94061fd05bc83bce90261e258f385ee45fe3f49dbe2b81b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f0a18d81c9cb70751896407f1ce0a3a514bc935800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad6171000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ef08aff5a5522ba387d293af46a78fe64b464487596fdefc9536a0f45697f589753f5df88ff1adf34666ff6629bb0d07b92ee7d2b5b906dd7a2dc15bde26ba0e1cb6193c14acd6c1b8dc17301e62902a7aa72a987dc10a5aa74e4ee4021f027efe12fe14366b2d24b66fa161f5d36d3eecab0af13aa086f52ee8e182ce667be5581b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f0a18d81c9cb70751896407f1ce0a3a514bc93580000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad6171958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c32e41f82dd466a31b72ae4dd405efa10f628739054a11d7eeffd2d721db4288e53ebbd4f915c9fb680f146601198eafc49d117aeb09885354aae9ff59abd3b0c21bd5eb874a25bf4ff9241903030e86330b0b51a59550610787461de5a249315d181ad48d9c44d898fc3d86758ec45cb9a0a1ffe0df2fd16f108ac1203cc982b7951b6d927e00d941dda473aa967cf23da3fcbb6dcafbeac0cc03fada9e95f290250e5760abb09a540dc9947f7306b940f9f0d3875d1e161bfb5c2f80ca14aba673ce1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad6171958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f0a18d81c9cb70751896407f1ce0a3a514bc93580000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a2a9ed5a6be106cbe4e279a80e9565e3198eb13e9528f89af336d53c7471dc780c7317ce1ebdeccf7f3dfee1d9ad6171958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000822e41f82dd466a31b72ae4dd405efa10f628739054a11d7eeffd2d721db4288e53ebbd4f915c9fb680f146601198eafc49d117aeb09885354aae9ff59abd3b0c21bd5eb874a25bf4ff9241903030e86330b0b51a59550610787461de5a249315d181ad48d9c44d898fc3d86758ec45cb9a0a1ffe0df2fd16f108ac1203cc982b7951b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358":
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
  args: ["0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"]
  is: 18945290109000000000
  says: "the Safe holds 18.9 ETH"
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

This Safe is the withdrawal address of validators with 1,280 ETH staked. It obeys three of its six ECDSA keys. An attacker who derives three merges the stake into his own validators over weeks. It also holds $29,045. The same owners have twenty-three more such Safes: 29,412 ETH in all.

## Evidence

- [This Safe](https://etherscan.io/address/0xf0a18d81c9cb70751896407f1ce0a3a514bc9358) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f0a18d81.tsv) lists its 40 validators with 1,280 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,280.10 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $29,045 at the block (18.9 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0x8e697774, not an owner, 1,280 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.
- The 23 other Safes with the same six owners are in the [list](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv); one is checked here.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
