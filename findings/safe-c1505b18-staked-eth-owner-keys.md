---
id: safe-c1505b18-staked-eth-owner-keys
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
  address: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1500250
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
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  fn: "getOwners()(address[])"
  is: ["0x43f236bc219623360661474c9ff1f4aaae78237d", "0xda199704b0c202316bc02fc8a8eb7237af01458e", "0x9e0ba86bae4506d1cd83971ccfdc36da0d6b9b14"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x43f236bc219623360661474c9ff1f4aaae78237d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xda199704b0c202316bc02fc8a8eb7237af01458e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x9e0ba86bae4506d1cd83971ccfdc36da0d6b9b14"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  fn: "nonce()(uint256)"
  is: 51
  says: "it has run 51 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000043f236bc219623360661474c9ff1f4aaae78237d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000043f236bc219623360661474c9ff1f4aaae78237d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/c1505b18.tsv"
  says: "its 1 validator with 979 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000c1505b18521b48bb4d8b010d1bfd2d476ef5bb3d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b2a02342f453ab6a0bbb1d9ee1e9ff521626cdc45d518125b514cd006c97d0062a35202767271151bdaec2ffca5fb6ddbc00bb1f1172d5b65e262bb57ca8440d1b692138534493a3afa4963804c85457f609503ab8109cd168d84ac452dcb9c36e5c840e922d469917c110848197f15b3eb42914c34f8f22eb83ccf88cc906d7871c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d9933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000c1505b18521b48bb4d8b010d1bfd2d476ef5bb3d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b2a02342f453ab6a0bbb1d9ee1e9ff521626cdc45d518125b514cd006c97d0062a35202767271151bdaec2ffca5fb6ddbc00bb1f1172d5b65e262bb57ca8440d1b692138534493a3afa4963804c85457f609503ab8109cd168d84ac452dcb9c36e5c840e922d469917c110848197f15b3eb42914c34f8f22eb83ccf88cc906d7871c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000c1505b18521b48bb4d8b010d1bfd2d476ef5bb3d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b2a02342f453ab6a0bbb1d9ee1e9ff521626cdc45d518125b514cd006c97d0062a35202767271151bdaec2ffca5fb6ddbc00bb1f1172d5b65e262bb57ca8440d1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000c1505b18521b48bb4d8b010d1bfd2d476ef5bb3d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000609933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082b7226bb425d535ef1bdedd9681a034813590966bed1ce6df443bece8146249912d2e8a2c8c71445bbb3440dcf5a97a2a028bb4763f77da1b719d31037e2509721bf592f4c36411be71ef4dafaa3cfa78856322d619c40e956c644951cb38eac15a207765c5abec77a2fe2f4feb0361be5b29ff5369d921a13f8b1c603a9fd197961c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d9933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000c1505b18521b48bb4d8b010d1bfd2d476ef5bb3d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000609933978154eb3adc13305d851f3353fe46c6559ddf927259160335b2aeca1cfa229df42b1796e998c6e863f1fe4cdf8a958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041b7226bb425d535ef1bdedd9681a034813590966bed1ce6df443bece8146249912d2e8a2c8c71445bbb3440dcf5a97a2a028bb4763f77da1b719d31037e2509721b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d":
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
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"]
  is: 855339927940868075
  says: "the Safe holds 0.86 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 1,027 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: service-a9d1e08c
  source: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  file: src/HotWallet.sol
  line: 9
  has: "contract HotWallet"
  says: "the payer is an exchange-type hot wallet, by its verified name"
  for: [whose, notes]
- id: paid-43f236bc-a9d1e08c
  tx: "0xd97b28912cdac802d7e2c41ae775db78f78e6bf330297b9ef0012827a081b609"
  ok: true
  says: "the largest of its payouts to the owner's own account: 704 ETH, block 18,389,969"
  for: [whose, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 512 ETH from owner 0x43f236bc and 437 ETH from the Safe"
  for: [whose, notes]
- id: service-pays-1
  tx: "0x55213d623ae6cc9010f3873d7df990fce8c55e04feccaf9b27c54927b357b3f8"
  to: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  ok: true
  says: "0xa9d1e08c paid the Safe 173.43 ETH, the largest of its six payments, block 25,066,190"
  for: [whose, notes]
- id: service-pays-2
  tx: "0x4008364ee19d9bd67935c3d4ce5f7368ba6256928a36b537346f266ac3e368f0"
  to: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  ok: true
  says: "0xa9d1e08c paid the Safe 64 ETH, block 26,509,262"
  for: [whose, notes]
- id: service-pays-3
  tx: "0x340fb71a12f58794d91f466aa6e386d23c7c8bb3b1b526f8f11b30aa9f98ac2c"
  to: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  ok: true
  says: "0xa9d1e08c paid the Safe 50 ETH, block 26,565,744"
  for: [whose, notes]
- id: safe-stakes-1
  tx: "0x9265a822f7b7cb317c92357765f9729e0e02c032edb4ea3a7cbead14585bcfdc"
  to: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  ok: true
  says: "the Safe staked 63 ETH, block 26,510,158"
  for: [whose, notes]
- id: safe-stakes-2
  tx: "0x761b0504ba61262c5b91c89439f7f146e5500bef005d132212e17948a56d974b"
  to: "0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d"
  ok: true
  says: "the Safe staked 50 ETH, block 26,567,220"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 2 of 3 ECDSA owners, no module or guard, and whose is mixed: the owner's 512 ETH and the Safe's 437 ETH against 391 ETH the hot wallet paid in, about 40% of the 979 ETH stake."
  claims: "fe3362995187f5d8980c56d9b4c7c8f828e6c7a8f86c3e7082ffadffef5a3347"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 979 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1,311 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xc1505b18521b48bb4d8b010d1bfd2d476ef5bb3d) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/c1505b18.tsv) lists its 1 validator with 979 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 978.56 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,311 at the block (0.86 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake: owner 0x43f236bc 512 ETH, and the Safe itself 437 ETH in nine deposits. The owner had staked 704 ETH; six of those 22 validators have exited. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: partly the owner's. It withdrew 704 ETH from the exchange-type hot wallet `0xa9d1e08c` to its own account and staked it, and paid the Safe 50 ETH more. The same hot wallet paid 391 ETH straight into the Safe, most of what the Safe staked. Such a payment names no owner. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
