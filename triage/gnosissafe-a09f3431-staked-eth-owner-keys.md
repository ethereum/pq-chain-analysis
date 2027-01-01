---
id: gnosissafe-a09f3431-staked-eth-owner-keys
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
  address: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa09f34312545f1ac7bf7680527f79c20dc146e59#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 9825903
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
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  fn: "getOwners()(address[])"
  is: ["0x951fefbfacae5a1a69c8739f7a3ac6117867007a", "0x00aefd29cf8a99fa7cded8d302805a2904a3d6e5", "0x3f51d17231e5f294cacfe21da23a47ed3e076872", "0xee3af30f8f8bcac1c1b6cd6ddce0ba135d21ebb9", "0xde6efc5789a0b5079b4102aebc1f1503098264f9"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x951fefbfacae5a1a69c8739f7a3ac6117867007a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x00aefd29cf8a99fa7cded8d302805a2904a3d6e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x3f51d17231e5f294cacfe21da23a47ed3e076872"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xee3af30f8f8bcac1c1b6cd6ddce0ba135d21ebb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xde6efc5789a0b5079b4102aebc1f1503098264f9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  fn: "nonce()(uint256)"
  is: 222
  says: "it has run 222 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x226fe4b3399b3aa911d430011054877f0182eacf"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000951fefbfacae5a1a69c8739f7a3ac6117867007a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000951fefbfacae5a1a69c8739f7a3ac6117867007a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a09f3431.tsv"
  says: "its 4 validators with 6,409 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a09f34312545f1ac7bf7680527f79c20dc146e5900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003888112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31426253ff7fab1741a19fa33c64af760a1580ffac0b47730e67be5972cbe824e3436fb8b806ba442f92022efbd0a2512f2ba214cd49d874cf7e158e4ebc08a671b7eb4cebb7c066ecfc9096d2d11cae5b92f6714ff626bd419ed1e6b974ba01db02e165ab9c15eef6e6ec98548de14e05a8b8ba531db97b22b5436199371de08d71b1c88b3725e937791c20bbef80429f09abc6fd5c5ddf423114bbca909405fb883316b9025771a97fbcf2d4f81a87a25b118afe3d19b1f8bd446072d2a162aadb71b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa09f34312545f1ac7bf7680527f79c20dc146e59":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa09f34312545f1ac7bf7680527f79c20dc146e5988112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a09f34312545f1ac7bf7680527f79c20dc146e5900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003888112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31426253ff7fab1741a19fa33c64af760a1580ffac0b47730e67be5972cbe824e3436fb8b806ba442f92022efbd0a2512f2ba214cd49d874cf7e158e4ebc08a671b7eb4cebb7c066ecfc9096d2d11cae5b92f6714ff626bd419ed1e6b974ba01db02e165ab9c15eef6e6ec98548de14e05a8b8ba531db97b22b5436199371de08d71b1c88b3725e937791c20bbef80429f09abc6fd5c5ddf423114bbca909405fb883316b9025771a97fbcf2d4f81a87a25b118afe3d19b1f8bd446072d2a162aadb71b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a09f34312545f1ac7bf7680527f79c20dc146e5900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003888112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821426253ff7fab1741a19fa33c64af760a1580ffac0b47730e67be5972cbe824e3436fb8b806ba442f92022efbd0a2512f2ba214cd49d874cf7e158e4ebc08a671b7eb4cebb7c066ecfc9096d2d11cae5b92f6714ff626bd419ed1e6b974ba01db02e165ab9c15eef6e6ec98548de14e05a8b8ba531db97b22b5436199371de08d71b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa09f34312545f1ac7bf7680527f79c20dc146e59":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a09f34312545f1ac7bf7680527f79c20dc146e590000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006088112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3ed115abe85c698536d51e550067691a298ef650fc075e0dfa08cfa2e05ff95d56d130f0cc357a140c610ba2cefcddb5257191ad3d287e048b09a9409ee121b2d1b281637e02d5450bb6789503e141858c77ae401f6e198bbd0eae26c8728ecc3e74354bda91de41ac67f12fd1027948d9a2d67b349c1f6422a7dd4e539cfe222621c3fd61912f32d22d31e605f2bafb0fd6221a135944a82b10a84e53c49980a15f62d84e5f87359cca8995f1ca29e9ad889698787d785addf993dcc85668e095ce21b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa09f34312545f1ac7bf7680527f79c20dc146e59":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa09f34312545f1ac7bf7680527f79c20dc146e5988112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a09f34312545f1ac7bf7680527f79c20dc146e590000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006088112949515bbc92ca73f89a114e8a924ac330e89181ffe5fbb078bd8cb05227950194f86efc02c32ef0b280a5d2ccfb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082ed115abe85c698536d51e550067691a298ef650fc075e0dfa08cfa2e05ff95d56d130f0cc357a140c610ba2cefcddb5257191ad3d287e048b09a9409ee121b2d1b281637e02d5450bb6789503e141858c77ae401f6e198bbd0eae26c8728ecc3e74354bda91de41ac67f12fd1027948d9a2d67b349c1f6422a7dd4e539cfe222621c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa09f34312545f1ac7bf7680527f79c20dc146e59":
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
  args: ["0xa09f34312545f1ac7bf7680527f79c20dc146e59"]
  is: 44161704328627634871
  says: "the Safe holds 44.2 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 5,120 ETH from two accounts"
  for: [notes]
- id: recovery-key
  call: "0x226fe4b3399b3aa911d430011054877f0182eacf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0x357403cd9d0281e22b1932b73b1cf4f795c294ff"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x226fe4b3399b3aa911d430011054877f0182eacf"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "they run after 28 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x226fe4b3399b3aa911d430011054877f0182eacf"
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
  call: "0x226fe4b3399b3aa911d430011054877f0182eacf"
  fn: "owner()(address)"
  is: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000226fe4b3399b3aa911d430011054877f0182eacf"
  from: "0xa09f34312545f1ac7bf7680527f79c20dc146e59"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0x357403cd9d0281e22b1932b73b1cf4f795c294ff"
  is: 0
  says: "the recovery key has sent 0 transactions"
  for: [what, notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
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

This Safe is the withdrawal address of validators with 6,409 ETH staked. It obeys three of its five ECDSA keys. Whoever derives three merges it away over weeks. It also holds $67,705. A recovery key could do it alone after 28 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0xa09f34312545f1ac7bf7680527f79c20dc146e59) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a09f3431.tsv) lists its 4 validators with 6,409 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 6,409.11 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $67,705 at the block (44.2 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0xd21b3247, an owner then, not today, 3,520 ETH; 0xd2f35fc3, an owner later, 1,600 ETH; 0x6c26a07c, an owner later, 1,280 ETH.
- The module 0x226fe4b3 is a Zodiac Delay: a recovery key, 0x357403cd, may queue any order, which runs after 28 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
