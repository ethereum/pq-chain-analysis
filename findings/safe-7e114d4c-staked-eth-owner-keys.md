---
id: safe-7e114d4c-staked-eth-owner-keys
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
  address: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1997620
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: name
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 37
  has: "contract Safe is"
  says: "the code behind the proxy is named Safe"
  for: [name]
- id: exec
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 147
  has: "checkSignatures(msg.sender, txHash, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 180
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 336
  has: "currentOwner = ecrecover(dataHash, uint8(v), r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 338
  has: "if (currentOwner <= lastOwner || owners[currentOwner] == address(0) || currentOwner == SENTINEL_OWNERS)"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 270
  has: "if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError(\"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes32,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 90
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/common/SelfAuthorized.sol"
  line: 12
  has: "if (msg.sender != address(this)) revertWithError(\"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  fn: "getOwners()(address[])"
  is: ["0xc7efd1bfbe7837a4709c105eb295dc07442edb34", "0xf22d0615c9c45f787cd7de3d88f75668374fde38", "0x51901295c21465c4a843da6e5e4950994eab525a", "0x4c3cadb49a303bc743308e7a55356ce9f19ab5a4"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xc7efd1bfbe7837a4709c105eb295dc07442edb34"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xf22d0615c9c45f787cd7de3d88f75668374fde38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x51901295c21465c4a843da6e5e4950994eab525a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x4c3cadb49a303bc743308e7a55356ce9f19ab5a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  fn: "nonce()(uint256)"
  is: 175
  says: "it has run 175 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c7efd1bfbe7837a4709c105eb295dc07442edb34000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c7efd1bfbe7837a4709c105eb295dc07442edb34000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  has: "1626ba7e"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes32,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/7e114d4c.tsv"
  says: "its 1 validator with 1,303 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000007e114d4c0acc9c3b32263f1a18f72f7bbb4a2a8800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ba4b751804d1d4574ac4a49f58be2404a90b5f69532de3bb9d950166f1c2c2945e3f2cd5226566929ca9549462091b4ed6972b7859d820c51b3e7effc294cce01c1f985dadd0195598143cc4709f1841ebf972a20e0cf8dd6e72d591c8ce6bb5185098169c47f63ece498ea8d8be03a9ef7d6466f47c83d274023231e1398edd8c1b6b18f8fe0e4b7af2055e11175e62d53c019fead43db3027bba47035541202f3c6f87e3497ce248ae355a6a0d9cd8c3173ec884cecf28b6f18f134686ceed2cdc1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000007e114d4c0acc9c3b32263f1a18f72f7bbb4a2a8800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ba4b751804d1d4574ac4a49f58be2404a90b5f69532de3bb9d950166f1c2c2945e3f2cd5226566929ca9549462091b4ed6972b7859d820c51b3e7effc294cce01c1f985dadd0195598143cc4709f1841ebf972a20e0cf8dd6e72d591c8ce6bb5185098169c47f63ece498ea8d8be03a9ef7d6466f47c83d274023231e1398edd8c1b6b18f8fe0e4b7af2055e11175e62d53c019fead43db3027bba47035541202f3c6f87e3497ce248ae355a6a0d9cd8c3173ec884cecf28b6f18f134686ceed2cdc1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000007e114d4c0acc9c3b32263f1a18f72f7bbb4a2a8800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ba4b751804d1d4574ac4a49f58be2404a90b5f69532de3bb9d950166f1c2c2945e3f2cd5226566929ca9549462091b4ed6972b7859d820c51b3e7effc294cce01c1f985dadd0195598143cc4709f1841ebf972a20e0cf8dd6e72d591c8ce6bb5185098169c47f63ece498ea8d8be03a9ef7d6466f47c83d274023231e1398edd8c1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000007e114d4c0acc9c3b32263f1a18f72f7bbb4a2a880000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3dbd9f843298530414a72d3305e6ce283fe07c67804612bfb7744de1f328bca6916bfcfe1bacd1f7f58ec5b2e0df26118f76f9a1b7786cf58d11ed88e4e2f4d711b584978d269403b751e1d84b96c0b9c6b9b524e660a3cb143a99f527c7fd1c2e82e1497622dd12f28f8641450f60397c1026d2a681e87cadc23efcd3743ba03641c6397ae8685f5f3e4ed591b37a81fd2196173f0a44f715a26de6fb5fd5b01886e6c31d01a040c154cb503292344d5fce6c194b3aa6b5602bd4576a1aed19798411c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000007e114d4c0acc9c3b32263f1a18f72f7bbb4a2a880000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ae70200b752ea6f39a147ef58643df6be7c922062e2a177ef646d442ec1d0c7668b3a089e6676e0ccb906758db95721f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082dbd9f843298530414a72d3305e6ce283fe07c67804612bfb7744de1f328bca6916bfcfe1bacd1f7f58ec5b2e0df26118f76f9a1b7786cf58d11ed88e4e2f4d711b584978d269403b751e1d84b96c0b9c6b9b524e660a3cb143a99f527c7fd1c2e82e1497622dd12f28f8641450f60397c1026d2a681e87cadc23efcd3743ba03641c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88":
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
  args: ["0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88"]
  is: 2280252565076341666
  says: "the Safe holds 2.3 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 580 ETH from one account"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold on the node at block 26,738,500: threshold 3 of 4 plain-key owners, exit and merge simulations pass and one key fewer reverts, 1,303 ETH stake and 2.3 ETH held match, and whose matches the deposits and the Safe's ETH sources."
  claims: "14768e0ece586f492874c30a1b8b49f5940576f209a6c8de1fa6a2853f955379"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,303 ETH staked. It obeys three of its four ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $3,496 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x7e114d4c0acc9c3b32263f1a18f72f7bbb4a2a88) needs three of its four owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/7e114d4c.tsv) lists its 1 validator with 1,303 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,302.98 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $3,496 at the block (2.3 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Whose money: mixed. All six deposits, 1,300 ETH, came from the Safe: 580 ETH in three deposits naming the Safe (blocks 26,048,054, 26,156,734 and 26,403,623) and 720 ETH in three top-ups with 0x00 credentials to the same validator (blocks 26,302,359, 26,550,977 and 26,631,013), which owner 0x51901295 ran through the Safe. The Safe's ETH came mostly from the owners: 1,218.71 ETH from owner 0x4c3cadb4 and 1,296.42 ETH from his contract 0xdb1c873c, whose 38 validators (1,216 ETH, block 19,800,734) were funded from the Safe. The owner's ETH was its own, held since 2017 and 2019 (800 ETH from 0x181aa4c4 at block 4,235,078; 151.13 ETH from 0xe28a4b54 at block 9,111,014). The rest, 132.4 ETH (5%): 79.66 ETH from Coinbase's account 0xa9d1e08c, 50.52 ETH from 0x4a6c312e and 2.2 ETH of dust.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2026-12-31: `whose` read as mixed, 95% the owners' own and 5% from other accounts (#7049).
