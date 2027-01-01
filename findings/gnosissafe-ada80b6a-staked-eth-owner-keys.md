---
id: gnosissafe-ada80b6a-staked-eth-owner-keys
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
  address: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 9827293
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
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  fn: "getOwners()(address[])"
  is: ["0xe862e630af3c0672c08407a9dbf69e789e571f26", "0x77693ff03fd85f9181e5e577b8cabfddac00880a", "0x928477dabc0ed2a6ce6c33966a52ea58cbdea212"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xe862e630af3c0672c08407a9dbf69e789e571f26"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x77693ff03fd85f9181e5e577b8cabfddac00880a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x928477dabc0ed2a6ce6c33966a52ea58cbdea212"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  fn: "nonce()(uint256)"
  is: 51
  says: "it has run 51 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e862e630af3c0672c08407a9dbf69e789e571f26000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e862e630af3c0672c08407a9dbf69e789e571f26000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ada80b6a.tsv"
  says: "its 4 validators with 6,410 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ada80b6ae7f00960c3020b5e97aaaccc3a4674f900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823e8d5bf303fe28b12a1f44f99de138bd29a4d2197001dc2db30eb22a487f813f669d8f959ccbca18a69078b6bb61f6cb7d13c10245df47ca5dea162376cd0d411c50b90ce756e4ee98bd40724f14b582c3a65128b01a65b3bf1201439f8456bf3f5c95ba33684c9436f885950a01d36d55f150f0e44aebb74486cc8b6c51403e691c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c70000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ada80b6ae7f00960c3020b5e97aaaccc3a4674f900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823e8d5bf303fe28b12a1f44f99de138bd29a4d2197001dc2db30eb22a487f813f669d8f959ccbca18a69078b6bb61f6cb7d13c10245df47ca5dea162376cd0d411c50b90ce756e4ee98bd40724f14b582c3a65128b01a65b3bf1201439f8456bf3f5c95ba33684c9436f885950a01d36d55f150f0e44aebb74486cc8b6c51403e691c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ada80b6ae7f00960c3020b5e97aaaccc3a4674f900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413e8d5bf303fe28b12a1f44f99de138bd29a4d2197001dc2db30eb22a487f813f669d8f959ccbca18a69078b6bb61f6cb7d13c10245df47ca5dea162376cd0d411c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ada80b6ae7f00960c3020b5e97aaaccc3a4674f90000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c7958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082a5e2803c0a02bd363574c8e22e9da3466bc81b8d4282b17329c6fdb57f0ab09617fbebd6077f4308d8c0ad27cfe56d9864e836738f23c7fd97e6a2e7f096da5e1b6501318856f0590ab8b5e094a9f697947f4306a419c7d1b93c44f77cae3584c44f6a6980e806f64db1284281606e8a94c62137ef3995e846b24e449bb85231dc1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c7958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ada80b6ae7f00960c3020b5e97aaaccc3a4674f90000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060aaca985bb7c9b6bc340ef9d24e2304f1b66feb0c16a28a3c1f530c4dfcea317284eb7cc02f28e804eaf554bc1d7e90c7958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041a5e2803c0a02bd363574c8e22e9da3466bc81b8d4282b17329c6fdb57f0ab09617fbebd6077f4308d8c0ad27cfe56d9864e836738f23c7fd97e6a2e7f096da5e1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: other-safe
  call: "0x5a236a7098a862fbf1c36524422577e03d430349"
  fn: "getOwners()(address[])"
  is: ["0x10aab4b0ef76aa2ac9b5909e671517a1171b050e", "0x77693ff03fd85f9181e5e577b8cabfddac00880a", "0x928477dabc0ed2a6ce6c33966a52ea58cbdea212"]
  says: "another Safe has two of the same owners"
  for: [what, notes]
- id: other-safe-need
  call: "0x5a236a7098a862fbf1c36524422577e03d430349"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two of them"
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
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"]
  is: 480004334086471669592
  says: "the Safe holds 480 wstETH"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"]
  is: 25349670771300667544
  says: "the Safe holds 25.3 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 6,400 ETH from three accounts"
  for: [whose, notes]
- id: owner-then
  call: "0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9"
  fn: "isOwner(address)(bool)"
  args: ["0x928477dabc0ed2a6ce6c33966a52ea58cbdea212"]
  at: 16984406
  is: true
  says: "0x928477da was an owner at the last of those 49 deposits"
  for: [whose, notes]
- id: funded-1
  tx: "0x6f376d2b188d23ac64dbd35d6ad55e1354597460ab70b9928dd3ec2525b68580"
  to: "0x5e6d4795b56a63385e5ac5da1b68d9f738a9a46b"
  ok: true
  says: "the owner's payment to 0x5e6d4795: 11,000 ETH, block 13,929,744"
  for: [whose, notes]
- id: funded-2
  tx: "0x11aec2783c5b470df53a2770875e164f1ba840568f38ab08db068562a68140de"
  to: "0x5e6d4795b56a63385e5ac5da1b68d9f738a9a46b"
  ok: true
  says: "owner 0x77693ff0's payment to it: 1,000 ETH, block 16,817,069"
  for: [whose, notes]
- id: staked-first
  tx: "0x559bd2e0b8695bbb1a9a2c17c7615b730e4fac4624581d6efbf011934fe6c6de"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the first of the 49 deposits paid with the owners' ETH, block 16,972,989"
  for: [whose, notes]
- id: staked-last
  tx: "0x40e08928cce1a5d2474231a43af048086a90ca072021e8df3ceee6bd88ec38cd"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the last of them, block 16,984,406"
  for: [whose, notes]
- id: other-money
  tx: "0x6f0a042158d196e412eb81e0bfad9add0deabc281955cf4dbea95f1bdcd68a35"
  to: "0x5e6d4795b56a63385e5ac5da1b68d9f738a9a46b"
  ok: true
  says: "1,500 ETH from 0xa27411e7, block 16,989,466, before the other 50 deposits"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "the owners' share of the stake"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All 35 checks re-ran ok: two owners are behind about 25% of the 6,400 ETH deposited, untied accounts behind the rest; none has exited."
  claims: "e55ce6495ba9ead50749fdbcbfc07556b7e8fcc1b4279475bd9e43c5cb2ed021"
related: [gnosissafe-5a236a70-owner-ecdsa-keys]
---

## What happens

This Safe is the withdrawal address of validators with 6,410 ETH staked. It obeys two of its three ECDSA keys. An attacker who derives two merges the stake into his own validators over weeks. It also holds $958,818 itself. The two keys it shares with another Safe empty that one too, $17.0 million.

## Evidence

- [This Safe](https://etherscan.io/address/0xada80b6ae7f00960c3020b5e97aaaccc3a4674f9) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ada80b6a.tsv) lists its 4 validators with 6,410 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 6,410.02 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $958,818 at the block (480 wstETH, 25.3 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0xdb171571, not an owner, 3,200 ETH; 0x5e6d4795, not an owner, 3,168 ETH; owner 0x77693ff0 32 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: partly the owners'. Owner `0x928477da` gave `0x5e6d4795` 11,000 ETH and owner `0x77693ff0` 1,000 ETH, all the ETH it had when it staked its first 1,568 (49 deposits). Then 1,500 ETH came from `0xa27411e7`, not tied to an owner. The next 1,600 ETH (50 deposits) isn't shown to be the owners': they had 7% of the balance then, and spending the newest ETH first leaves them only the last three. Nor is `0xdb171571`'s 3,200 ETH. The owners' part is 25% of the stake. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 10,432 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, by the census's answer on #7039 and a trace of the payers' ETH.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
