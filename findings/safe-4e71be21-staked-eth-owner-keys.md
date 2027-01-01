---
id: safe-4e71be21-staked-eth-owner-keys
format: 2
title: "One forged recovery key can send away this Safe's staked ETH in 56 days"
status: confirmed
severity: MEDIUM
justification: "One forged recovery key takes the stake after 56 days, three owner keys sooner; the owners can replace them all."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e71be217988d551eac4465bc40f330b8a2864dd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 6281112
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
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  fn: "getOwners()(address[])"
  is: ["0xe1c7ae16d6cb4dd75f7f9029f0d2b8690b45c04c", "0x443a05393ecb1f95ccde9ea4bf40f3ddc54b27af", "0x0b2d5ee55c6e6216c6f43c1afc6039fba6c46d87", "0xeb860f55b90b4973b9ecdea929e05af8b0891e31", "0x5ac739c99f3726d5a54e3362e25a39f020e765b2"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xe1c7ae16d6cb4dd75f7f9029f0d2b8690b45c04c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x443a05393ecb1f95ccde9ea4bf40f3ddc54b27af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x0b2d5ee55c6e6216c6f43c1afc6039fba6c46d87"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xeb860f55b90b4973b9ecdea929e05af8b0891e31"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x5ac739c99f3726d5a54e3362e25a39f020e765b2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  fn: "nonce()(uint256)"
  is: 80
  says: "it has run 80 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x414b470135d68c37d6f4ab4bf78b588be00a98ba"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1c7ae16d6cb4dd75f7f9029f0d2b8690b45c04c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1c7ae16d6cb4dd75f7f9029f0d2b8690b45c04c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4e71be21.tsv"
  says: "its 2 validators with 4,097 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004e71be217988d551eac4465bc40f330b8a2864dd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003885bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bd1adf9e5674a0ef801f8ded5141758cad99e57fa36501ddf2c2a37d987e9e8136ab30019ac69fedca5a3dddfe06a1fec68995c0bab470c0e28eaaf5a810fc7e1cbc30c65f74b29b12eecc10a17313bdd6b19198ebc9b2c919d4a925a6a35fdce7478ea9982c7aee5b9724a9ac26d6d6c78fe89cbef28a546cba1b38eee3a10e5e1ccc9e9204a82acbec1688b37d7d2882bdbc8a226139011e113d837f66fac7f5511cc390c8536759c6eb6f9d8d22821e0525f7104a1e00468d04fa6925e058f6841b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e71be217988d551eac4465bc40f330b8a2864dd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4e71be217988d551eac4465bc40f330b8a2864dd85bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef700000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004e71be217988d551eac4465bc40f330b8a2864dd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003885bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bd1adf9e5674a0ef801f8ded5141758cad99e57fa36501ddf2c2a37d987e9e8136ab30019ac69fedca5a3dddfe06a1fec68995c0bab470c0e28eaaf5a810fc7e1cbc30c65f74b29b12eecc10a17313bdd6b19198ebc9b2c919d4a925a6a35fdce7478ea9982c7aee5b9724a9ac26d6d6c78fe89cbef28a546cba1b38eee3a10e5e1ccc9e9204a82acbec1688b37d7d2882bdbc8a226139011e113d837f66fac7f5511cc390c8536759c6eb6f9d8d22821e0525f7104a1e00468d04fa6925e058f6841b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004e71be217988d551eac4465bc40f330b8a2864dd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003885bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bd1adf9e5674a0ef801f8ded5141758cad99e57fa36501ddf2c2a37d987e9e8136ab30019ac69fedca5a3dddfe06a1fec68995c0bab470c0e28eaaf5a810fc7e1cbc30c65f74b29b12eecc10a17313bdd6b19198ebc9b2c919d4a925a6a35fdce7478ea9982c7aee5b9724a9ac26d6d6c78fe89cbef28a546cba1b38eee3a10e5e1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e71be217988d551eac4465bc40f330b8a2864dd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004e71be217988d551eac4465bc40f330b8a2864dd0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006085bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef70958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c353d42a016419b2607043c56aad946f6ab025fbd7a385056b064bab8cfbc105c8679cfbdab56a55fac7d7a6ad590ee73abfe25e85595aa0e1ef358c0c0bfa6c0b1bf5bfbae9fc05b4d11a7306c4cd310c0ff286d20761e7ba928e40abad03513ecb38cf9bffe4a73d293db4fb23b2d29242b564602b32199e9ac2d260b2a462b3c51bfcbd0ff3b018f80a4f8b495a60a3f8decc44d3c0bc14d858cd2d8427417a9fb44a06c37aa440e372b64bd8d5d90c1c22d39f5e3b44ba2c6dea8605806c1ce5611c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e71be217988d551eac4465bc40f330b8a2864dd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4e71be217988d551eac4465bc40f330b8a2864dd85bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef70958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004e71be217988d551eac4465bc40f330b8a2864dd0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006085bc13a3d13eff49f6d69b248fb97874a216285b3f819dbbb29ac4db2f770bdbb9fe577eaec1fc840a28c3257823ef70958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000008253d42a016419b2607043c56aad946f6ab025fbd7a385056b064bab8cfbc105c8679cfbdab56a55fac7d7a6ad590ee73abfe25e85595aa0e1ef358c0c0bfa6c0b1bf5bfbae9fc05b4d11a7306c4cd310c0ff286d20761e7ba928e40abad03513ecb38cf9bffe4a73d293db4fb23b2d29242b564602b32199e9ac2d260b2a462b3c51b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e71be217988d551eac4465bc40f330b8a2864dd":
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
  args: ["0x4e71be217988d551eac4465bc40f330b8a2864dd"]
  is: 32849771704968196068
  says: "the Safe holds 32.8 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 2,496 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: paid-b9cae3a1-f274b459
  tx: "0xac5ac0be5cb179a7a6f6fc2883d76585285fa356ba1780b6ebcfc52910ad6328"
  to: "0xb9cae3a1b5b204a83f34efdee17d0354d11d0d9c"
  ok: true
  says: "the owner's largest payment into that Safe: 3,000 ETH, block 13,193,734"
  for: [whose, notes]
- id: recovery-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/recovery_key-output.txt"
  says: "on a fork, the recovery key alone orders the exit and the merge after the wait"
  for: [what, justification, notes]
- id: recovery-key
  call: "0x414b470135d68c37d6f4ab4bf78b588be00a98ba"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0xc50d0e9a205dfaf27eebdec3f72861611c540910"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x414b470135d68c37d6f4ab4bf78b588be00a98ba"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "they run after 56 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x414b470135d68c37d6f4ab4bf78b588be00a98ba"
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
  call: "0x414b470135d68c37d6f4ab4bf78b588be00a98ba"
  fn: "owner()(address)"
  is: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000414b470135d68c37d6f4ab4bf78b588be00a98ba"
  from: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0xc50d0e9a205dfaf27eebdec3f72861611c540910"
  is: 1
  says: "the recovery key has sent 1 transaction"
  for: [what, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 2,080 ETH from 0xf30fbf7a, 1,983 from the Safe, 32 from 0xf274b459"
  for: [whose, notes]
- id: owners-at-stake
  call: "0x4e71be217988d551eac4465bc40f330b8a2864dd"
  fn: "getOwners()(address[])"
  at: 23285177
  is: ["0xf274b459dc892f7eb919cabdc5126f0dfd1f010d", "0xf30fbf7a57812a698832f4f900690fe7e92e151e", "0x18c5deae86447c083caeeef6afba93fe58ff4bbc", "0x5a1f53470795be49be040d2ff03f9054558ebd98"]
  says: "this Safe's four owners when the largest payment came; 0xf30fbf7a and 0xf274b459 are two of them"
  for: [whose, notes]
- id: sister-owners-all
  call: "0xb9cae3a1b5b204a83f34efdee17d0354d11d0d9c"
  fn: "getOwners()(address[])"
  at: 23285177
  is: ["0xf274b459dc892f7eb919cabdc5126f0dfd1f010d", "0x5a1f53470795be49be040d2ff03f9054558ebd98", "0xf30fbf7a57812a698832f4f900690fe7e92e151e", "0x18c5deae86447c083caeeef6afba93fe58ff4bbc"]
  says: "the paying Safe had the same four owners then"
  for: [whose, notes]
- id: sister-pays-1
  tx: "0xdce5a1966cee4df0ab85cb6f47e35d82ba54b8ef667a4b73955a642272cdc53d"
  to: "0xb9cae3a1b5b204a83f34efdee17d0354d11d0d9c"
  ok: true
  says: "0xb9cae3a1 paid this Safe 1,152 ETH, block 22,732,928"
  for: [whose, notes]
- id: sister-pays-2
  tx: "0xaa3526d0c7f0a6154a736d06d62acd4771ebe16e0570ebe9b0f69b89e9346f4f"
  to: "0xb9cae3a1b5b204a83f34efdee17d0354d11d0d9c"
  ok: true
  says: "0xb9cae3a1 paid this Safe 816 ETH, block 23,097,996"
  for: [whose, notes]
- id: sister-pays-3
  tx: "0xdf7a2da66946b99266bac1e4afa138e49bca2dd8b7acb0e45b1018b93d18b2e8"
  to: "0xb9cae3a1b5b204a83f34efdee17d0354d11d0d9c"
  ok: true
  says: "0xb9cae3a1 paid 0xf30fbf7a 2,048 ETH, block 23,285,177"
  for: [whose, notes]
- id: owner-stakes
  tx: "0x7a4f9a768a92e9995a64ade51e5ec31efee9b10b2a57f4ba5a6632ca27ba6bee"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0xf30fbf7a staked those 2,048 ETH for this Safe, block 23,285,436"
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
  note: "tools/verify_card.py, another model, from --prepare: All 42 checks re-ran ok: 2,080, 1,983 and 32 ETH by validator; a Safe with the same four owners paid nearly all. Matches my trace."
  claims: "7e7d0468f5937e292daf640df590c6b5343cbd5cba7566e4008f67d6ae8de5d3"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 4,097 ETH staked. It obeys three of its five ECDSA keys. Whoever derives three merges it away over weeks. It also holds $50,362. One more key, the recovery key, can order the same alone after 56 days, unless the owners skip its order.

## Evidence

- [This Safe](https://etherscan.io/address/0x4e71be217988d551eac4465bc40f330b8a2864dd) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4e71be21.tsv) lists its 2 validators with 4,097 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 4,096.96 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $50,362 at the block (32.8 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake: `0xf30fbf7a` 2,080 ETH, the Safe itself 1,983 ETH and `0xf274b459` 32 ETH. Both accounts were owners when the large payments came (owners-at-stake); all four owners of that time have been replaced since. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: partly those owners'. Safe `0xb9cae3a1` paid for nearly all of it, with 2,048 ETH to `0xf30fbf7a` and 1,968 ETH to this Safe, and had the same four owners at each of the three payments. Owner `0xf274b459` had put 3,014 ETH into that Safe; services had paid it about 1,300 ETH directly. The owners are behind 35% to 55% of what that Safe sent. Read for the stake, not for what the Safe holds.
- The module 0x414b4701 is a Zodiac Delay: a recovery key, 0xc50d0e9a, may queue any order, which runs after 56 days. The owners can stop it by skipping the order, if they notice in time. That key has sent transactions, so its public key is known.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 2,560 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
