---
id: safe-595bf4ec-staked-eth-owner-keys
format: 2
title: "Four forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Four forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 19152954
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
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  fn: "getOwners()(address[])"
  is: ["0x7641145eb5a096b2132e6e70ea6102f3fcd6cbe9", "0x70055ffb6b815e0e316908c28751d2c4d6e627be", "0x20d233469c6df9345f292e42570b3fcb5651fca8", "0x97411d424635005933632ddca7ebe1d9f76ce2ca", "0xc145decbc23038f0132e30c883856cd68869829c", "0x64fca8b55abc7909b68625c0f1df16c8be789b3d", "0x65314d2a2a3ddfc110dbc939903b309f62559b03"]
  says: "its seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x7641145eb5a096b2132e6e70ea6102f3fcd6cbe9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x70055ffb6b815e0e316908c28751d2c4d6e627be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x20d233469c6df9345f292e42570b3fcb5651fca8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x97411d424635005933632ddca7ebe1d9f76ce2ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xc145decbc23038f0132e30c883856cd68869829c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x64fca8b55abc7909b68625c0f1df16c8be789b3d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x65314d2a2a3ddfc110dbc939903b309f62559b03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  fn: "nonce()(uint256)"
  is: 50
  says: "it has run 50 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007641145eb5a096b2132e6e70ea6102f3fcd6cbe9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007641145eb5a096b2132e6e70ea6102f3fcd6cbe9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/595bf4ec.tsv"
  says: "its 10 validators with 12,493 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000595bf4ec0ebab790b9c3aea947fc3ee2eaca029b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104686c6ba720795ebabf67db88f2dcdf611f2423e8148cb534f3c0bd0b3a400f3e47c04f43c91303e1cf91e8d8b529540f2d1152271e4e45a58e99d1f305438ab31be307ec7a8df10f5d07347bb4f0fbea178df713b94c618310e6e6a73e27d068bb6fc6cd9beaf64704ae399720351bb0c608bf79f95b2a29f75ca4062d54e380361c022cf71493aa4e7f2fd55a76b42d70e0204888994f1e6021a22d338ee1a7d52a37dce79a4429c0e85dc55994a48a4deb2ad1df4d487baf62e5726e5e584d5bbc1be4aac25be08120572ec2e5f9e68dd81e4c3bff5643ef43d957b23066bc10249322b916b738fcb0afd44da8932e86f4349e310b3cebf9bfece4e525dc1090a2731c00000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029ba74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f40000000000000000"
  says: "with four test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000595bf4ec0ebab790b9c3aea947fc3ee2eaca029b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104686c6ba720795ebabf67db88f2dcdf611f2423e8148cb534f3c0bd0b3a400f3e47c04f43c91303e1cf91e8d8b529540f2d1152271e4e45a58e99d1f305438ab31be307ec7a8df10f5d07347bb4f0fbea178df713b94c618310e6e6a73e27d068bb6fc6cd9beaf64704ae399720351bb0c608bf79f95b2a29f75ca4062d54e380361c022cf71493aa4e7f2fd55a76b42d70e0204888994f1e6021a22d338ee1a7d52a37dce79a4429c0e85dc55994a48a4deb2ad1df4d487baf62e5726e5e584d5bbc1be4aac25be08120572ec2e5f9e68dd81e4c3bff5643ef43d957b23066bc10249322b916b738fcb0afd44da8932e86f4349e310b3cebf9bfece4e525dc1090a2731c00000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000595bf4ec0ebab790b9c3aea947fc3ee2eaca029b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3686c6ba720795ebabf67db88f2dcdf611f2423e8148cb534f3c0bd0b3a400f3e47c04f43c91303e1cf91e8d8b529540f2d1152271e4e45a58e99d1f305438ab31be307ec7a8df10f5d07347bb4f0fbea178df713b94c618310e6e6a73e27d068bb6fc6cd9beaf64704ae399720351bb0c608bf79f95b2a29f75ca4062d54e380361c022cf71493aa4e7f2fd55a76b42d70e0204888994f1e6021a22d338ee1a7d52a37dce79a4429c0e85dc55994a48a4deb2ad1df4d487baf62e5726e5e584d5bbc1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000595bf4ec0ebab790b9c3aea947fc3ee2eaca029b0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000104b9a5537974632ec586acf1d4a3937a89f079559d6df442c417247ee759a7358916c2a7369a63191efbf46a9dbfc68bfbb2fdcc980bec509bf98be4a841e66b071cd8a630860fe99999cd68a14a778ccf30389762bfa99412d19b4567ab49c1aeb46e05e6b43e3795fa30210c602ced7aae679b841255194d159e4141c38b0790b91bac9d2bbca208bcdcf36764dfc0760c7220bbf46b9d534db279e3987539464bec6f565021c3de3bf126bbaaf10591bad491d2a2a8640caeda61a4dc616ee68c1b1c4769e2a559da844ce34fb754ab81fee2aaf6569da4d5c1535d84be2c13d9c18339118a3e2a3c2a64463012c1610f172452d891ec56afa990898f3e47a1c7bb9e1b00000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029ba74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with four test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000595bf4ec0ebab790b9c3aea947fc3ee2eaca029b0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a74fd375ad4ac81c3a645e9e580110fb7b9d44dd2fa79d805bc23ee1619fc4823c22646ff5e5d92e229370492cd4a6f4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3b9a5537974632ec586acf1d4a3937a89f079559d6df442c417247ee759a7358916c2a7369a63191efbf46a9dbfc68bfbb2fdcc980bec509bf98be4a841e66b071cd8a630860fe99999cd68a14a778ccf30389762bfa99412d19b4567ab49c1aeb46e05e6b43e3795fa30210c602ced7aae679b841255194d159e4141c38b0790b91bac9d2bbca208bcdcf36764dfc0760c7220bbf46b9d534db279e3987539464bec6f565021c3de3bf126bbaaf10591bad491d2a2a8640caeda61a4dc616ee68c1b1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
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
  args: ["0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"]
  is: 714986400095155845
  says: "the Safe holds 0.71 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 320 ETH from one account"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: sole-owner
  call: "0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b"
  fn: "getOwners()(address[])"
  is: ["0x9b2752f5e26843a0b2f56c572b103e8a2d9b8ff8"]
  at: 26201389
  says: "the Safe had one owner at first, 0x9b2752f5"
  for: [whose, notes]
- id: owner-gave-1
  tx: "0x5d08cc697dc9f147dcca005f32c51973af4d9f6c413c8544588ecd663425a6d4"
  to: "0xcfe058a75895e6c036cee21a401ecd346b12ea23"
  ok: true
  says: "he had given 0xcfe058a7 1,870 ETH"
  for: [whose, notes]
- id: owner-gave-2
  tx: "0x9e57991f435e088ac7bcdd203b32fb8fe4077bb2b305c9106892124e87c23749"
  to: "0xcfe058a75895e6c036cee21a401ecd346b12ea23"
  ok: true
  says: "and 1,000 ETH"
  for: [whose, notes]
- id: owner-gave-3
  tx: "0x9ff7e753b70bb62ae8f76136c4ed9eb7bbd861f32e43130c3a4ab75b789fd0f7"
  to: "0xcfe058a75895e6c036cee21a401ecd346b12ea23"
  ok: true
  says: "and 1,000 ETH again"
  for: [whose, notes]
- id: owner-gave-4
  tx: "0x2e7d39d4d3242ebc50fb3d944caf88407b1636139628a46c93f1efb8fe49a41d"
  to: "0xcfe058a75895e6c036cee21a401ecd346b12ea23"
  ok: true
  says: "and 875 ETH"
  for: [whose, notes]
- id: payer-staked
  tx: "0x1c590747a2b3419901bd521e8e578e6af0887599c372ccacf763ba023c3654db"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0xcfe058a7 stakes 125 ETH minutes later, one of seven such deposits"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe needs four of its seven plain ECDSA owners, with no module and no guard; its 10 validators hold 12,493 ETH and four test keys order exit and merge while one key fewer is refused; it holds 0.71 ETH ($1,096) itself. whose mixed: the Safe's sole owner when the stake was paid, 0x9b2752f5, had given payer 0xcfe058a7 4,745 ETH (1,870, 1,000, 1,000 and 875) before the payer staked 5,184 ETH, and the owners' share is about 58%."
  claims: "c61acb93dc31be8e00673cce9470b93dd6f379ecccce29a8bdc88a8d39eaf911"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 12,493 ETH staked. It obeys four of its seven ECDSA keys. A quantum attacker who derives four has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1,096 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x595bf4ec0ebab790b9c3aea947fc3ee2eaca029b) needs four of its seven owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/595bf4ec.tsv) lists its 10 validators with 12,493 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, four test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 12,492.84 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,096 at the block (0.71 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0xcfe058a7, never an owner, 5,184 ETH; the Safe itself 2,430 ETH; 0xcb897203, never an owner, 320 ETH; 0x2c00df86, never an owner, 256 ETH.
- Whose money: partly the owners'. 0xcfe058a7 staked 5,184 ETH, and 4,745 ETH of that had just come from 0x9b2752f5, who was the Safe's only owner when it was set up (sole-owner, owner-gave-1 to -4). The Safe's own part is ETH that came back from its validators. Nothing ties 0x2c00df86 to an owner.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: `whose` set to mixed: the stake is read from the validators staked today, and the first owner gave the payer its ETH (#7054).
