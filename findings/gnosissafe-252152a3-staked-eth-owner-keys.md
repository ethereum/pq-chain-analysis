---
id: gnosissafe-252152a3-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x252152a38b9a8d16f08b78574664f7d3f32e3de1#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 29624656
  whose: mixed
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
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  fn: "getOwners()(address[])"
  is: ["0x86d769964f2ad6c70c585eaedc5324e461577c5b", "0x82d9730e487dccd1106ebd9ffa5f1200950e7002", "0x2d5dd8b19a4d284ac1ac2dccb92048322bcd9478"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x86d769964f2ad6c70c585eaedc5324e461577c5b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x82d9730e487dccd1106ebd9ffa5f1200950e7002"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x2d5dd8b19a4d284ac1ac2dccb92048322bcd9478"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  fn: "nonce()(uint256)"
  is: 479
  says: "it has run 479 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000086d769964f2ad6c70c585eaedc5324e461577c5b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000086d769964f2ad6c70c585eaedc5324e461577c5b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/252152a3.tsv"
  says: "its 10 validators with 19,323 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000252152a38b9a8d16f08b78574664f7d3f32e3de100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003892fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826cb7eef4615aaa4c9211850e3113610b32aaae127db6408d095ba63ae4dea2c02b8d62beab3462776706b8c36c07b03d363e0de88bbe2f594bf5ef04aa2a36701cbf1ab1af029563bab5d119c2da44356aa5ff333b949083a94fe8dd06eb30ebfe3343014b55b87ed697df1a00d4f22b4570cb803a94742769e3f77de8e2e881521c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x252152a38b9a8d16f08b78574664f7d3f32e3de1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x252152a38b9a8d16f08b78574664f7d3f32e3de192fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000252152a38b9a8d16f08b78574664f7d3f32e3de100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003892fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826cb7eef4615aaa4c9211850e3113610b32aaae127db6408d095ba63ae4dea2c02b8d62beab3462776706b8c36c07b03d363e0de88bbe2f594bf5ef04aa2a36701cbf1ab1af029563bab5d119c2da44356aa5ff333b949083a94fe8dd06eb30ebfe3343014b55b87ed697df1a00d4f22b4570cb803a94742769e3f77de8e2e881521c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000252152a38b9a8d16f08b78574664f7d3f32e3de100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003892fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416cb7eef4615aaa4c9211850e3113610b32aaae127db6408d095ba63ae4dea2c02b8d62beab3462776706b8c36c07b03d363e0de88bbe2f594bf5ef04aa2a36701c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x252152a38b9a8d16f08b78574664f7d3f32e3de1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000252152a38b9a8d16f08b78574664f7d3f32e3de10000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006092fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082f74909bc62ab881dc245c27aa777c17c7c634fdc030ec47526fd8f416388243714afe495f072c5699102c72f7b31b695d2c71926786b216f6eeed49daf15abd71be9ace055ccfb61029330b0d7e53e6163c2680f1fe9e9cf82ff593f4c0c59325a551a9b90ed790b616f4d0e39228d9019801b04003ef0e61b115325c51f6ed8271c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x252152a38b9a8d16f08b78574664f7d3f32e3de1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x252152a38b9a8d16f08b78574664f7d3f32e3de192fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000252152a38b9a8d16f08b78574664f7d3f32e3de10000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006092fb07dd5638a19e6eee94d94e807397fb15c8c278b1864ed7be31eb3f537ac62ba8a40f007d79171e4f53a47783b9fd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041f74909bc62ab881dc245c27aa777c17c7c634fdc030ec47526fd8f416388243714afe495f072c5699102c72f7b31b695d2c71926786b216f6eeed49daf15abd71b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x252152a38b9a8d16f08b78574664f7d3f32e3de1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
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
- id: more-holds
  call: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x252152a38b9a8d16f08b78574664f7d3f32e3de1"]
  is: 347454436021203695785
  says: "the Safe holds 347 stkAAVE"
  for: [what, notes]
- id: more-taken
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000012d5e620ab3588f8a90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824594e02f7d0c38e4611d62d5c7b5dbf24ec2f9cefaa1ae8f28a6f6a8bb8dd2c31a8558cf3994c12cf0cf543c48a6f8382c118842f34fb4e0eab7db1f185753641b3624a72fad18775544bfec9ad1b31eef2bf5db1317fb616300a1a238c3035c2067caa3a453a94ace05063bb1b8049efd95961df7ab2f6a288d8c104fdb9b5fb21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x252152a38b9a8d16f08b78574664f7d3f32e3de1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, it sends all its stkAAVE to a stranger"
  for: [what, notes]
- id: more-refused
  call: "0x252152a38b9a8d16f08b78574664f7d3f32e3de1"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000012d5e620ab3588f8a90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824594e02f7d0c38e4611d62d5c7b5dbf24ec2f9cefaa1ae8f28a6f6a8bb8dd2c31a8558cf3994c12cf0cf543c48a6f8382c118842f34fb4e0eab7db1f185753641b3624a72fad18775544bfec9ad1b31eef2bf5db1317fb616300a1a238c3035c2067caa3a453a94ace05063bb1b8049efd95961df7ab2f6a288d8c104fdb9b5fb21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x252152a38b9a8d16f08b78574664f7d3f32e3de1"]
  is: 27465976540428025227
  says: "the Safe holds 27.5 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 8,732 ETH from four accounts"
  for: [whose, notes]
- id: holds-2
  call: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x252152a38b9a8d16f08b78574664f7d3f32e3de1"]
  is: 347454436021203695785
  says: "the Safe holds 347 stkAAVE"
  for: [what, notes]
- id: exchange-nonce
  nonce: "0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0"
  min: 5231046
  says: "the account that paid the owners most of their ETH has sent 5,231,046 transactions, so it pays very many accounts"
  for: [whose, notes]
- id: bridge
  source: "0x3154cf16ccdb4c6d922629664174b904d80f2c35"
  file: "lib/optimism/packages/contracts-bedrock/contracts/legacy/L1ChugSplashProxy.sol"
  line: 24
  has: "contract L1ChugSplashProxy {"
  says: "the account that paid an owner 253.92 ETH is Optimism's bridge proxy"
  for: [whose, notes]
- id: relay-nonce
  nonce: "0x5a29a2c10d37beb0199fe5540ef263d828c4e0a4"
  is: 198
  says: "the account that passed 706 ETH to the owners has sent 198 transactions, so it is not a service"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed at MEDIUM. At block 26,738,500 the Safe 0x252152a3 runs Gnosis Safe behind its proxy, obeys 2 of its 3 plain ECDSA owners, has no guard, and in simulation two test keys in the owners' places order a validator's exit and merge through the system contracts while one key fewer is refused. It is the withdrawal address of 10 validators with 19,323 ETH, and the beacon block root the validator record names matches. The whose reading holds: the owners paid all 8,732 ETH of the deposits from their own accounts, their ETH coming from 0x267be1c1 (5,231,046 transactions sent), Optimism's bridge 0x3154cf16 and one another, and the Safe's 1,895 ETH is the stake coming back (772 ETH in its validators' withdrawals and 1,143 ETH from its EigenPod). Not the owners': 0x5a29a2c1 (198 transactions sent) passed 706 ETH (8%) to the owners within minutes of their staking. So whose is mixed."
  claims: "f432326c69722d87ad26bf452c937a119dda331ce86d0f5f102ade9305e2372e"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed at MEDIUM. At block 26,738,500 the Safe 0x252152a3 runs Gnosis Safe behind its proxy, obeys 2 of its 3 plain ECDSA owners, has no guard, and in simulation two test keys in the owners' places order a validator's exit and merge through the system contracts while one key fewer is refused. It is the withdrawal address of 10 validators with 19,323 ETH, and the beacon block root the validator record names matches. The whose reading holds: the owners paid all 8,732 ETH of the deposits from their own accounts, their ETH coming from 0x267be1c1 (5,231,046 transactions sent), Optimism's bridge 0x3154cf16 and one another, and the Safe's 1,895 ETH is the stake coming back (772 ETH in its validators' withdrawals and 1,143 ETH from its EigenPod). Not the owners': 0x5a29a2c1 (198 transactions sent) passed 706 ETH (8%) to the owners within minutes of their staking. So whose is mixed. The Safe also holds 27.5 ETH and 347 stkAAVE ($73,864 in all), each with a check."
  claims: "31be2c0bac8dc2ca91eddba1ff1c6ce9f622a0b7676f6a331bba23f6f2b1e1bf"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 19,323 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $73,864 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x252152a38b9a8d16f08b78574664f7d3f32e3de1) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/252152a3.tsv) lists its 10 validators with 19,323 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 19,323.19 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $42,108 at the block (27.5 ETH). The same keys take it at once.
- It also holds 347 stkAAVE ($31,756), at DefiLlama's prices. The tool doesn't price these, so they aren't in the sum above, but the front counts them: $73,864 in all. That price says nothing about how much can be sold. The same keys send them away.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owners 0x2d5dd8b1 5,152 ETH, 0x86d76996 1,504 ETH and 0x82d9730e 181 ETH, and the Safe itself 1,895 ETH. The owners' ETH came from `0x267be1c1` (5,231,046 transactions sent), from Optimism's bridge `0x3154cf16`, and from one another; the Safe's part is the stake coming back: 772 ETH in its validators' withdrawals and 1,143 ETH from its EigenPod. Not the owners': `0x5a29a2c1` (198 transactions sent) paid 0x2d5dd8b1 517.9 ETH on 2024-01-02 and the owner staked 544 ETH 39 blocks later, and paid 0x86d76996 188.2 ETH on 2025-04-03 and the owner staked 224 ETH 126 blocks later: 706 ETH of the 8,732 (8%). The owners paid in 8,732 ETH and took out 345 ETH. So the stake is 92% the owners' own money and 8% `0x5a29a2c1`'s payment through them.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 8,860 ETH, because the source repeats rows (#7049).
- 2026-12-31: the front's amount added up in the notes, with a check for each part (#209).
- 2026-12-31: `whose: mixed`: the owners' own ETH is 92% of the stake, and 8% is `0x5a29a2c1`'s payment through them (#7054).
