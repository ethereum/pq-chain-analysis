---
id: gnosissafe-d861f721-staked-eth-owner-keys
format: 2
title: "Three forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Three forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd861f72137c15476c5d14f448e1a3d1de354f2d2#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 9826660
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer that answers isValidSignature(bytes,bytes), and the recovery key too."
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
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  fn: "getOwners()(address[])"
  is: ["0x17c753e24cc81512b28fd8f10be7a6c788ed8cb1", "0x54e1dc2172b0bae0163d70f1910bef25b26f47e9", "0xa7d8b307f73d243263bc6d5f9a2139dcffdc6c28", "0xc5f62672c3884b02b03da7df152871fb22342129", "0xa83e704c9756705f152cdfd9fc640aa8f94e1ea6"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x17c753e24cc81512b28fd8f10be7a6c788ed8cb1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x54e1dc2172b0bae0163d70f1910bef25b26f47e9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa7d8b307f73d243263bc6d5f9a2139dcffdc6c28"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xc5f62672c3884b02b03da7df152871fb22342129"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xa83e704c9756705f152cdfd9fc640aa8f94e1ea6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  fn: "nonce()(uint256)"
  is: 220
  says: "it has run 220 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x6385c1892977c24ed1a2aeed6993dbb182247bfc"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000017c753e24cc81512b28fd8f10be7a6c788ed8cb1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000017c753e24cc81512b28fd8f10be7a6c788ed8cb1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/d861f721.tsv"
  says: "its 4 validators with 6,410 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d861f72137c15476c5d14f448e1a3d1de354f2d200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a47600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d0057b1c4a61a4c57220635940efa32519ebb18dbc7b0473bbbd9d35d7092d0f1ad56a744900a612a1909b90784e8e21405b8b0d45ac1683db6020d91893a4731cc854221b81da3a1f10f8263356f3a559485072a708dec73532ffd6c23a8eb5d4259ce7e057bdc4ada45fc9513bc3ff5df508e9b70d9ff9481049533308c81b931b11e4403c45f55627ae03237e71783e0ad5e52b113a02fe518df79c6ac298f4a37dbbb45753c805a0193b3482739cfc2d75adea15edda479544dad01f9b2374fe1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd861f72137c15476c5d14f448e1a3d1de354f2d2":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a47600000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d861f72137c15476c5d14f448e1a3d1de354f2d200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a47600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d0057b1c4a61a4c57220635940efa32519ebb18dbc7b0473bbbd9d35d7092d0f1ad56a744900a612a1909b90784e8e21405b8b0d45ac1683db6020d91893a4731cc854221b81da3a1f10f8263356f3a559485072a708dec73532ffd6c23a8eb5d4259ce7e057bdc4ada45fc9513bc3ff5df508e9b70d9ff9481049533308c81b931b11e4403c45f55627ae03237e71783e0ad5e52b113a02fe518df79c6ac298f4a37dbbb45753c805a0193b3482739cfc2d75adea15edda479544dad01f9b2374fe1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d861f72137c15476c5d14f448e1a3d1de354f2d200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a4760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d0057b1c4a61a4c57220635940efa32519ebb18dbc7b0473bbbd9d35d7092d0f1ad56a744900a612a1909b90784e8e21405b8b0d45ac1683db6020d91893a4731cc854221b81da3a1f10f8263356f3a559485072a708dec73532ffd6c23a8eb5d4259ce7e057bdc4ada45fc9513bc3ff5df508e9b70d9ff9481049533308c81b931b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd861f72137c15476c5d14f448e1a3d1de354f2d2":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d861f72137c15476c5d14f448e1a3d1de354f2d20000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a4760958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3191dd83bda29560e150cdcedcf26137e153110132c84ea8a8d195afca5707d293614263845dfd20c18685931559a25c0f47dd07d386f64133274cc71fad80bdb1c483901983d355671a18d4a5d0fd8b55f1a56bee560609a39a728694118b65688741962b81c937a4e071843f8171505f022aae971e4f69b8b28fa8ba3ea45dc6d1bc170ba94d1d777cd1127bcb1b69381c1b6afffd17f22d3286fc2ade6efa97b9232fe93a21df20cc4a2474d7b5cf16ba39eb03f73fa5813eecd74f24ef021874d1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd861f72137c15476c5d14f448e1a3d1de354f2d2":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a4760958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d861f72137c15476c5d14f448e1a3d1de354f2d20000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b7097f30e4939fee9e56fb15a28d54a967fc6026b87b3e00eb3b30d140d5f67c90afb6c3f88c528af2edf214077a4760958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082191dd83bda29560e150cdcedcf26137e153110132c84ea8a8d195afca5707d293614263845dfd20c18685931559a25c0f47dd07d386f64133274cc71fad80bdb1c483901983d355671a18d4a5d0fd8b55f1a56bee560609a39a728694118b65688741962b81c937a4e071843f8171505f022aae971e4f69b8b28fa8ba3ea45dc6d1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd861f72137c15476c5d14f448e1a3d1de354f2d2":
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
  args: ["0xd861f72137c15476c5d14f448e1a3d1de354f2d2"]
  is: 69039328420915871271
  says: "the Safe holds 69.0 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 6,400 ETH from three accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: paid-be093180-6c26a07c
  tx: "0x17d9e31f5162bcc51c490cb6d0eac2fbc6e97e3b50d7a9f679a0454001d49552"
  to: "0xbe0931809781cf91e691497356ac005001a2d4d3"
  ok: true
  says: "the owner's payment to the account that staked: 630 ETH, block 17,418,713"
  for: [whose, notes]
- id: owner-then
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  fn: "isOwner(address)(bool)"
  args: ["0x6c26a07ccff2783577ee911d4c6907cf59775554"]
  at: 17418713
  is: true
  says: "0x6c26a07c was an owner when it paid"
  for: [whose, notes]
- id: recovery-key
  call: "0x6385c1892977c24ed1a2aeed6993dbb182247bfc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0xd4215b7de94ebcfba893ccbb623060d6d15047bf"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x6385c1892977c24ed1a2aeed6993dbb182247bfc"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "they run after 28 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x6385c1892977c24ed1a2aeed6993dbb182247bfc"
  has: "d54895b1121a2ee3f37b502f507631fa1331bed6"
  says: "the module is a clone of Zodiac's Delay code"
  for: [notes]
- id: recovery-skip
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: "contracts/Delay.sol"
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the owner of the Delay module can skip a queued order"
  for: [what, notes]
- id: recovery-owner
  call: "0x6385c1892977c24ed1a2aeed6993dbb182247bfc"
  fn: "owner()(address)"
  is: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006385c1892977c24ed1a2aeed6993dbb182247bfc"
  from: "0xd861f72137c15476c5d14f448e1a3d1de354f2d2"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0xd4215b7de94ebcfba893ccbb623060d6d15047bf"
  is: 0
  says: "the recovery key has sent 0 transactions"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 37 checks re-ran ok: former owner 0x6c26a07c is behind about 10% of the 6,400 ETH deposited, Safe 0x651bbd82 behind the rest."
  claims: "3630f4d419a934e899b3bb64cd0ab9786e6f360ac18086559462463898e28734"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 6,410 ETH staked. It obeys three of its five ECDSA keys. Whoever derives three merges it away over weeks. It also holds $105,845. A recovery key could do it alone after 28 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0xd861f72137c15476c5d14f448e1a3d1de354f2d2) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/d861f721.tsv) lists its 4 validators with 6,410 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 6,409.61 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $105,845 at the block (69.0 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0xbe093180, not an owner, 3,200 ETH; 0xd2f35fc3, not an owner, 1,600 ETH; 0xd21b3247, not an owner, 1,600 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: partly an owner's. `0x6c26a07c`, an owner then, sent `0xbe093180` 630 ETH just before it staked, 400 of it borrowed on Liquity the same hour. The rest came from Safe `0x651bbd82`, which nothing ties to an owner. The owner's part is 10% of the stake. Read for the stake, not for what the Safe holds.
- The module 0x6385c189 is a Zodiac Delay: a recovery key, 0xd4215b7d, may queue any order, which runs after 28 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 8,448 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
