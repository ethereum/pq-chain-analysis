---
id: safe-2bf395b8-staked-eth-owner-keys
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
  address: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2bf395b88f160f38af2924cf5db1afe3859096fd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1885913
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer that answers isValidSignature(bytes,bytes), and removeDelegate each AllowanceModule delegate."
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
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  fn: "getOwners()(address[])"
  is: ["0x4b8748a0139971a5485161ab9ab459273ce24658", "0xb1fa18dcf730aa4ebc9f2d0b15784a01eaa7585b", "0x0e36f39c0e888880f3444fc099507a71eb11e370", "0x8f96f2ef155946b34d1f4c634b9224ea82eb3569", "0x0e310632cf41f250e457df2060419447a55fd4aa", "0x2994ee417f9a9777df3c898f65381ba83355eb5e"]
  says: "its six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x4b8748a0139971a5485161ab9ab459273ce24658"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xb1fa18dcf730aa4ebc9f2d0b15784a01eaa7585b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x0e36f39c0e888880f3444fc099507a71eb11e370"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x8f96f2ef155946b34d1f4c634b9224ea82eb3569"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x0e310632cf41f250e457df2060419447a55fd4aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x2994ee417f9a9777df3c898f65381ba83355eb5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  fn: "nonce()(uint256)"
  is: 121
  says: "it has run 121 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b8748a0139971a5485161ab9ab459273ce24658000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b8748a0139971a5485161ab9ab459273ce24658000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2bf395b8.tsv"
  says: "its 5 validators with 1,230 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002bf395b88f160f38af2924cf5db1afe3859096fd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a9900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ab3661f4b4defc54850c791d83b2956bc1e2da7c903b6e624678002784c5881a74e2c91263777de61678a19fd30273732a0f98dafc7dd76f72384e197646fb291b92a1f22cae4aae9086e5ab93d117f0ab04c4d6f5781ca810ed1633deed3fba5260d2af8773dba97ad0ee3c50be25fd33a36b3dea1a538585504b42fd434c8e4b1b14b707316dff563fbd910af9c1498416bee4dc652dfda6c43e69f0ac584f2b584ac0f1fe1d28b34eb780509e0c6290aa72b16f6a685d2670ce14807bf7bc41a11c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2bf395b88f160f38af2924cf5db1afe3859096fd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2bf395b88f160f38af2924cf5db1afe3859096fdab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a9900000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002bf395b88f160f38af2924cf5db1afe3859096fd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a9900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ab3661f4b4defc54850c791d83b2956bc1e2da7c903b6e624678002784c5881a74e2c91263777de61678a19fd30273732a0f98dafc7dd76f72384e197646fb291b92a1f22cae4aae9086e5ab93d117f0ab04c4d6f5781ca810ed1633deed3fba5260d2af8773dba97ad0ee3c50be25fd33a36b3dea1a538585504b42fd434c8e4b1b14b707316dff563fbd910af9c1498416bee4dc652dfda6c43e69f0ac584f2b584ac0f1fe1d28b34eb780509e0c6290aa72b16f6a685d2670ce14807bf7bc41a11c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002bf395b88f160f38af2924cf5db1afe3859096fd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ab3661f4b4defc54850c791d83b2956bc1e2da7c903b6e624678002784c5881a74e2c91263777de61678a19fd30273732a0f98dafc7dd76f72384e197646fb291b92a1f22cae4aae9086e5ab93d117f0ab04c4d6f5781ca810ed1633deed3fba5260d2af8773dba97ad0ee3c50be25fd33a36b3dea1a538585504b42fd434c8e4b1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2bf395b88f160f38af2924cf5db1afe3859096fd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002bf395b88f160f38af2924cf5db1afe3859096fd0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a990958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3a0829ac104366b58704648a4ed96022eeaf07bc955baf8d6c2144361554996085919be10e0a70cb466ac83aa090ed519348f6300d8ef5874688362c892490c771cfd782f40cc10fa5d753ad7210846497354c968989295004947ceadd0b45b1dda46f63d9cd990e46632547f7837919a75d5d36a16b00e6b91351a6ad22c7a14271ba568e7ed214e34c535dcbd0bb3f0c8d3775d17b9e0cbf5e4831d138142e41f2b16e5ea3d1f57af4f2c3c9fd8f027713668c5b7ab2d35978f752496d499ae345c1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2bf395b88f160f38af2924cf5db1afe3859096fd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2bf395b88f160f38af2924cf5db1afe3859096fdab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a990958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002bf395b88f160f38af2924cf5db1afe3859096fd0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ab7c62abae1f69712e675aee480566dae229ac9460fc06eb0880b0c9711fbc45dc239279c009549d0df0a207d416a990958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082a0829ac104366b58704648a4ed96022eeaf07bc955baf8d6c2144361554996085919be10e0a70cb466ac83aa090ed519348f6300d8ef5874688362c892490c771cfd782f40cc10fa5d753ad7210846497354c968989295004947ceadd0b45b1dda46f63d9cd990e46632547f7837919a75d5d36a16b00e6b91351a6ad22c7a14271b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2bf395b88f160f38af2924cf5db1afe3859096fd":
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
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2bf395b88f160f38af2924cf5db1afe3859096fd"]
  is: 355840295279756528768
  says: "the Safe holds 356 PAXG"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2bf395b88f160f38af2924cf5db1afe3859096fd"]
  is: 828450775278960068
  says: "the Safe holds 0.83 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 2,273 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: service-d24400ae
  nonce: "0xd24400ae8bfebb18ca49be86258a3c749cf46853"
  min: 4525000
  says: "the payer has sent more than 4,525,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-b1fa18dc-d24400ae
  tx: "0x47a81248fb9e09eff27045ed3cdaa20c7add3255b2944cd0e60fd3c7e3857c19"
  to: "0xb1fa18dcf730aa4ebc9f2d0b15784a01eaa7585b"
  ok: true
  says: "the largest of its payouts to the owner's own account: 344 ETH, block 18,580,418"
  for: [whose, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x2bf395b88f160f38af2924cf5db1afe3859096fd", 0, 50]
  is: [["0x8f96f2ef155946b34d1f4c634b9224ea82eb3569", "0x0e310632cf41f250e457df2060419447a55fd4aa"], 0]
  says: "the module lists two delegates for this Safe"
  for: [action, notes]
- id: allowance-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x2bf395b88f160f38af2924cf5db1afe3859096fd", "0x8f96f2ef155946b34d1f4c634b9224ea82eb3569", "0x0000000000000000000000000000000000000000"]
  is: ["1000000000000000000", 0, 10080, 29972129, 1]
  says: "this delegate may spend 1 ETH every 10,080 minutes, a week; none is spent"
  for: [action, notes]
- id: delegate-1
  code: "0x8f96f2ef155946b34d1f4c634b9224ea82eb3569"
  is: empty
  says: "the delegate is a plain account, run by an ECDSA key"
  for: [action, notes]
- id: remove-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xdd43a79f0000000000000000000000008f96f2ef155946b34d1f4c634b9224ea82eb35690000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  is: "0x"
  says: "the Safe can remove this delegate"
  for: [action]
- id: allowance-2
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x2bf395b88f160f38af2924cf5db1afe3859096fd", "0x0e310632cf41f250e457df2060419447a55fd4aa", "0x0000000000000000000000000000000000000000"]
  is: ["3000000000000000000", 0, 10080, 29972218, 1]
  says: "this delegate may spend 3 ETH every 10,080 minutes, a week; none is spent"
  for: [action, notes]
- id: delegate-2
  code: "0x0e310632cf41f250e457df2060419447a55fd4aa"
  is: empty
  says: "the delegate is a plain account, run by an ECDSA key"
  for: [action, notes]
- id: remove-2
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xdd43a79f0000000000000000000000000e310632cf41f250e457df2060419447a55fd4aa0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  is: "0x"
  says: "the Safe can remove this delegate"
  for: [action]
- id: allowance-order
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  lines: [290, 298]
  has: 'uint256(allowance.resetTimeMin),'
  says: "the allowance reads as amount, spent, reset time in minutes, last reset, nonce"
  for: [notes]
- id: allowance-reset
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  lines: [104, 105]
  has: 'allowance.spent = 0;'
  says: "the spent amount returns to zero after each period"
  for: [notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  lines: [262, 270]
  has: 'owner = ecrecover(keccak256(transferHashData), v, r, s);'
  says: "the module takes the delegate's ECDSA signature"
  for: [action, notes]
- id: allowance-own
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  lines: [243, 244]
  has: 'expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer'
  says: "the signer only has to be a delegate: no owner signs"
  for: [action, notes]
- id: delegate-1-nonce
  nonce: "0x8f96f2ef155946b34d1f4c634b9224ea82eb3569"
  is: 0
  says: "this delegate has never sent a transaction"
  for: [notes]
- id: delegate-2-nonce
  nonce: "0x0e310632cf41f250e457df2060419447a55fd4aa"
  is: 0
  says: "this delegate has never sent a transaction"
  for: [notes]
- id: allowance-eth
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  line: 279
  has: "require(safe.execTransactionFromModule(to, amount, \"\", Enum.Operation.Call)"
  says: "the AllowanceModule sends ETH with no data"
  for: [notes]
- id: allowance-token
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  line: 282
  has: "require(safe.execTransactionFromModule(token, 0, data, Enum.Operation.Call)"
  says: "or it calls a token to transfer"
  for: [notes]
- id: service-f5171001
  nonce: "0xf51710015536957a01f32558402902a2d9c35d82"
  min: 729000
  says: "the payer has sent more than 729,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-safe-f5171001
  tx: "0xab37335171dbfa08f76cde7569f7a518965c7c3e006c2b76464dced85c403a54"
  to: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  ok: true
  says: "the largest of its three payments straight into the Safe: 97.65 ETH, block 25,728,572"
  for: [whose, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 961 ETH from the Safe and 160 ETH from owner 0xb1fa18dc, plus merged validators"
  for: [whose, notes]
- id: service-pays-2
  tx: "0x1465e1a14eba69b432f0d2ee59a991ddb13c4748cc18517adbe1fbdc176f346d"
  to: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  ok: true
  says: "the same service paid the Safe 28.75 ETH, block 25,771,602"
  for: [whose, notes]
- id: service-pays-3
  tx: "0xf706905f6a86ac594429071ccee1cec8fd0ff1042fdb268b02c507037ec2f52c"
  to: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  ok: true
  says: "and 37.75 ETH, block 25,792,914"
  for: [whose, notes]
- id: safe-stakes
  tx: "0xe55b357106dd387edd5bcdbb6e2ccecc0d06f43c5b6986c364a5545741f2d2a8"
  to: "0x2bf395b88f160f38af2924cf5db1afe3859096fd"
  ok: true
  says: "the Safe staked 257.83 ETH, just after the first of these payments"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 3 of 6 ECDSA owners, no guard, and whose is mixed: the service's 164 ETH is 13% of today's 1,230 ETH stake, the owner's own 1,196 ETH the rest."
  claims: "28ff16d9322976f397bf45797566ed3d29a3ee0f291271829c879a06a15eaf1b"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,230 ETH staked. It obeys three of its six ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1.3 million itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x2bf395b88f160f38af2924cf5db1afe3859096fd) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2bf395b8.tsv) lists its 5 validators with 1,230 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,230.12 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,256,277 at the block (356 PAXG, 0.83 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake of 1,230 ETH: the Safe itself 961 ETH, and owner 0xb1fa18dc the rest; the owner had deposited 1,312 ETH in all, and most of it has exited. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: partly the owner's. It withdrew 1,196 ETH from the service `0xd24400ae` to its own account and staked it. The Safe's part was mostly that stake come back. The service `0xf5171001` paid 164 ETH straight into the Safe in three payments, and the Safe staked it after the exits, so all of it is still there: 13% of today's stake. Such a payment names no owner. Read for the stake, not for what the Safe holds.
- The module is Safe's AllowanceModule: two delegates, both ECDSA keys, may spend 1 and 3 ETH a week. Neither has sent a transaction. New owners don't stop that; removeDelegate does. The module sends ETH without data or a token transfer, so it can't order an exit or a merge.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open; their total was 2,593 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
