---
id: gnosissafe-2456634f-staked-eth-owner-keys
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
  address: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2456634f6933d0433aa9d2ecd6b823425c541ba8#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 12321562
  whose:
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
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  fn: "getOwners()(address[])"
  is: ["0x66a97e2cffe4fe03333892d707acc8cdac4a0685", "0x6065a74076ae06b6fcbaaaf035c8673fcb94f878", "0x891926d9b5772778fa0d079b491be0b94dd0e605", "0xa702ce08a016afcdba0e8803022e482df6ba2680", "0x5fa4eee4bb4154080112910df2017bc45ac99738"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x66a97e2cffe4fe03333892d707acc8cdac4a0685"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x6065a74076ae06b6fcbaaaf035c8673fcb94f878"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x891926d9b5772778fa0d079b491be0b94dd0e605"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xa702ce08a016afcdba0e8803022e482df6ba2680"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x5fa4eee4bb4154080112910df2017bc45ac99738"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  fn: "nonce()(uint256)"
  is: 305
  says: "it has run 305 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x9c7551232dfe08ff7e6bb3b30a28cf53ff882433"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066a97e2cffe4fe03333892d707acc8cdac4a0685000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066a97e2cffe4fe03333892d707acc8cdac4a0685000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2456634f.tsv"
  says: "its 4 validators with 8,037 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002456634f6933d0433aa9d2ecd6b823425c541ba800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f3b7c33e9af5dcd2fc5331159b30a2be9404dca006e272d83f72b3c918bb942d58a119783b26bd386c4914cfb5fd0f0db3f1023b1ec071c198a405f32dc183771c113ab16f08c6674a9aa711749eed151115f8dcfd93eff9ab0e5bb19c2563f38905da8836380b22dc860b82bcaa50dba5d4d80825e72d1f49c35a681ee2aad4911c8d1f0bf14404d48eaa3df405d07b8fbb1fcb7c89592abac701a0bf690220d16a01840c1c9f77fb90293319f3914a4dd8975f624da1a6485e9198747e1e8577451c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2456634f6933d0433aa9d2ecd6b823425c541ba8":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb900000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002456634f6933d0433aa9d2ecd6b823425c541ba800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f3b7c33e9af5dcd2fc5331159b30a2be9404dca006e272d83f72b3c918bb942d58a119783b26bd386c4914cfb5fd0f0db3f1023b1ec071c198a405f32dc183771c113ab16f08c6674a9aa711749eed151115f8dcfd93eff9ab0e5bb19c2563f38905da8836380b22dc860b82bcaa50dba5d4d80825e72d1f49c35a681ee2aad4911c8d1f0bf14404d48eaa3df405d07b8fbb1fcb7c89592abac701a0bf690220d16a01840c1c9f77fb90293319f3914a4dd8975f624da1a6485e9198747e1e8577451c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002456634f6933d0433aa9d2ecd6b823425c541ba800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f3b7c33e9af5dcd2fc5331159b30a2be9404dca006e272d83f72b3c918bb942d58a119783b26bd386c4914cfb5fd0f0db3f1023b1ec071c198a405f32dc183771c113ab16f08c6674a9aa711749eed151115f8dcfd93eff9ab0e5bb19c2563f38905da8836380b22dc860b82bcaa50dba5d4d80825e72d1f49c35a681ee2aad4911c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2456634f6933d0433aa9d2ecd6b823425c541ba8":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002456634f6933d0433aa9d2ecd6b823425c541ba80000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb90958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c39740e1444f2857cf04b52a3bc257aae96e3fc85f28f70fdcc63eec2ee72415ae6eaa367503c248f101974ca39f3ffe9953689f6c3cbeb0de1c24c615957160471bd8eaef9bdf50383fc66c4ac7283dc5933fe74766b661a16a9a9d522640cb9da33315c910e5a8486342a0998affc59b21a2f5be8a3e8cfdceb759096277aa0dae1c39840a60e7b1f9bbaca0cdedbef672f21017018d0fc0242def8bc605c5335ff37d937623a48661304f66a0c6a9630f3fd122fc4049bbe8d9d564158fcc7fe7441b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2456634f6933d0433aa9d2ecd6b823425c541ba8":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb90958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002456634f6933d0433aa9d2ecd6b823425c541ba80000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060906236491af3fc6bee3f4131def20d8339f07dfad5fa95b839aace9aaa464c068333fca033622ea66c46126c9deedb90958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000829740e1444f2857cf04b52a3bc257aae96e3fc85f28f70fdcc63eec2ee72415ae6eaa367503c248f101974ca39f3ffe9953689f6c3cbeb0de1c24c615957160471bd8eaef9bdf50383fc66c4ac7283dc5933fe74766b661a16a9a9d522640cb9da33315c910e5a8486342a0998affc59b21a2f5be8a3e8cfdceb759096277aa0dae1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2456634f6933d0433aa9d2ecd6b823425c541ba8":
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
  args: ["0x2456634f6933d0433aa9d2ecd6b823425c541ba8"]
  is: 71680591979040045848
  says: "the Safe holds 71.7 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 8,032 ETH from one account"
  for: [notes]
- id: recovery-key
  call: "0x9c7551232dfe08ff7e6bb3b30a28cf53ff882433"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0xdf8988ce9b7ce4dc68cef60ef38fb1202d7d3f67"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x9c7551232dfe08ff7e6bb3b30a28cf53ff882433"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "they run after 28 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x9c7551232dfe08ff7e6bb3b30a28cf53ff882433"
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
  call: "0x9c7551232dfe08ff7e6bb3b30a28cf53ff882433"
  fn: "owner()(address)"
  is: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009c7551232dfe08ff7e6bb3b30a28cf53ff882433"
  from: "0x2456634f6933d0433aa9d2ecd6b823425c541ba8"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0xdf8988ce9b7ce4dc68cef60ef38fb1202d7d3f67"
  is: 0
  says: "the recovery key has sent 0 transactions"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe is the withdrawal address of validators with 8,037 ETH staked. It obeys three of its five ECDSA keys. Whoever derives three merges it away over weeks. It also holds $109,895. A recovery key could do it alone after 28 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0x2456634f6933d0433aa9d2ecd6b823425c541ba8) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2456634f.tsv) lists its 4 validators with 8,037 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 8,036.95 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $109,895 at the block (71.7 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0xca9c02f9, not an owner, 8,032 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else.
- The module 0x9c755123 is a Zodiac Delay: a recovery key, 0xdf8988ce, may queue any order, which runs after 28 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
