---
id: gnosissafe-8318f571-staked-eth-owner-keys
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
  address: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8318f571a1069d32ba39e4da018018c3c6ee8dee#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 822739
  whose: operator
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
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  fn: "getOwners()(address[])"
  is: ["0xff3cc721a2e65b46d46cb418b5bfd489101888ed", "0xbd7ab8f68afa1fd11f1dd23203ba50e3611b5bf5", "0x38d8c4703bc5bf24d493fcdc4e52b12ec71b655f"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xff3cc721a2e65b46d46cb418b5bfd489101888ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xbd7ab8f68afa1fd11f1dd23203ba50e3611b5bf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x38d8c4703bc5bf24d493fcdc4e52b12ec71b655f"
  is: delegation
  target: "0x000000009b1d0af20d8c6d0a44e162d11f9b8f00"
  says: "this owner is a plain account that delegates its code: its ECDSA key still signs"
  for: [what, evidence-1]
- id: nonce
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  fn: "nonce()(uint256)"
  is: 57
  says: "it has run 57 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff3cc721a2e65b46d46cb418b5bfd489101888ed000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff3cc721a2e65b46d46cb418b5bfd489101888ed000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/8318f571.tsv"
  says: "its 1 validator with 537 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008318f571a1069d32ba39e4da018018c3c6ee8dee00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc57800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008273888f52a0168699a63145c0b75ea98d134bad689345bbaec0462f04de60b4d14a421b03f4fee01b740ae49d1958c1ae0d07d218c323882c60e950da9da51a361c5d9841d9552551438b95dc4409d593436f724df51f2d6f38469462f0af4a09df668d2aebdd82ccc86f8226651e95b957f9d42d9767d405e20f56761874727dff1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8318f571a1069d32ba39e4da018018c3c6ee8dee":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x8318f571a1069d32ba39e4da018018c3c6ee8deeb5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc5780000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008318f571a1069d32ba39e4da018018c3c6ee8dee00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc57800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008273888f52a0168699a63145c0b75ea98d134bad689345bbaec0462f04de60b4d14a421b03f4fee01b740ae49d1958c1ae0d07d218c323882c60e950da9da51a361c5d9841d9552551438b95dc4409d593436f724df51f2d6f38469462f0af4a09df668d2aebdd82ccc86f8226651e95b957f9d42d9767d405e20f56761874727dff1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008318f571a1069d32ba39e4da018018c3c6ee8dee00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc57800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173888f52a0168699a63145c0b75ea98d134bad689345bbaec0462f04de60b4d14a421b03f4fee01b740ae49d1958c1ae0d07d218c323882c60e950da9da51a361c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8318f571a1069d32ba39e4da018018c3c6ee8dee":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008318f571a1069d32ba39e4da018018c3c6ee8dee0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc578958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082cf2e1a190addbeec3c3132d695166d07dd7fb76287abb0a1e7939b9bc34a9569622d9e70f25ccc766538dcfd45a17439bbf564c4a2b384997b0cd60fc91abe691c764a9b31476cdb46d5bce2b86971047982917025901a5219c2301d2ff94901c61b4a0be524bca30a24e4d62db9f205dfacbf747093716b42dbc20fbd5a2598181c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8318f571a1069d32ba39e4da018018c3c6ee8dee":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x8318f571a1069d32ba39e4da018018c3c6ee8deeb5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc578958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008318f571a1069d32ba39e4da018018c3c6ee8dee0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b5d025243a972b389c6c0dd9203f58394cf238bbbf8e0d0846bf95b2f6f742fdd4cec20d44204b85e1193bf0e13cc578958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041cf2e1a190addbeec3c3132d695166d07dd7fb76287abb0a1e7939b9bc34a9569622d9e70f25ccc766538dcfd45a17439bbf564c4a2b384997b0cd60fc91abe691c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8318f571a1069d32ba39e4da018018c3c6ee8dee":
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
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 521 ETH from two accounts"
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
- id: paid-ff3cc721-a9d1e08c
  tx: "0xfa2beafbee6ef1bfa0823ca41decead8cf53702d8835896bc3e8844c70f923da"
  ok: true
  says: "the largest of its payouts to the owner's own account: 152 ETH, block 17,294,594"
  for: [whose, notes]
- id: service-a160cdab
  source: "0xa160cdab225685da1d56aa342ad8841c3b53f291"
  file: TornadoCash_eth.sol
  line: 307
  has: "contract TornadoCash_eth"
  says: "the payer is a privacy pool, by its verified name"
  for: [whose, notes]
- id: paid-ff3cc721-a160cdab
  tx: "0x97964efcfc9b5af5ade9e450003b194a80ffdbe3201e0e19bd3bcb885163647b"
  ok: true
  says: "the largest of its payouts to the owner's own account: 100 ETH, block 11,219,326"
  for: [whose, notes]
- id: paid-safe-b5f60d2a
  tx: "0xae29498937b3fbc857520f10e7f36f527984abc7f62d084b52abd9746ef6791c"
  to: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  ok: true
  says: "an account tied to no owner pays 8.18 ETH into the Safe, block 17,068,295"
  for: [whose, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 320 ETH from owner 0xff3cc721 and 201 ETH from the Safe"
  for: [whose, notes]
- id: empty-then
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x8318f571a1069d32ba39e4da018018c3c6ee8dee"]
  at: 23133081
  is: 0
  says: "the Safe held no ETH at block 23,133,081, so nothing paid in before is in its later deposits"
  for: [whose, notes]
- id: owner-stakes
  tx: "0xe93fc06d19cb0dd6acadd31c3b522e97cf62e73d3666e36a04ddf9e7ac33b9ea"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "owner 0xff3cc721 deposits 32 ETH, the first of ten validators still staked"
  for: [whose, notes]
- id: safe-adds
  tx: "0x84995a4d3faf57b78c85090fa7d960723596fbf030c1e3865d5429dcd49b7d3f"
  to: "0x8318f571a1069d32ba39e4da018018c3c6ee8dee"
  ok: true
  says: "the Safe adds 200 ETH of its own to the stake, block 23,779,823"
  for: [whose, notes]
- id: owner-staked-exited
  tx: "0x70e44954f1afad166ec9289649af43c882e3640bdc9267cd3206e5054fb4b234"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the owner deposited 32 ETH for validator 4643, one of 17 whose exit paid for that"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 2 of 3 ECDSA owners, no module or guard, and whose is operator: today's 537 ETH stake is the owner's 320 ETH and 201 ETH from the same owner's exited validators."
  claims: "62ab4998ada62670c6b2e57ff791a160368857caf8d38debbc5d6d0abc91fa4c"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 537 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x8318f571a1069d32ba39e4da018018c3c6ee8dee) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/8318f571.tsv) lists its 1 validator with 537 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 536.65 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $450 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake: owner 0xff3cc721 320 ETH in November 2020, and the Safe 201 ETH in blocks 23,779,692 and 23,779,823. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: the owner's own. It had 999 ETH out of a privacy pool in 2020. The Safe held no ETH at block 23,133,081 (empty-then). The 201 ETH came after that, from the exits of 17 other validators that the same owner had deposited in 2020 and 2022. The 8.18 ETH that the private account `0xb5f60d2a` paid in at block 17,068,295 isn't in today's stake: the six validators deposited after it had all exited by block 21,399,990. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open; their total was 777 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: `whose` from mixed to operator: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
