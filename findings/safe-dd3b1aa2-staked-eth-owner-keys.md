---
id: safe-dd3b1aa2-staked-eth-owner-keys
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
  address: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd3b1aa220a65428ab96db2c8c02890cc513aa07#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4974553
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
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  fn: "getOwners()(address[])"
  is: ["0xdaeb3c7d672a22d63107a67c3b397fa1d0881604", "0x95d99e49a2f359f5ee245d50cb23169b73691406", "0xbdcee87119265fc0ec27a3113efc3fbbb90d4d7b"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xdaeb3c7d672a22d63107a67c3b397fa1d0881604"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x95d99e49a2f359f5ee245d50cb23169b73691406"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xbdcee87119265fc0ec27a3113efc3fbbb90d4d7b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  fn: "nonce()(uint256)"
  is: 29
  says: "it has run 29 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000daeb3c7d672a22d63107a67c3b397fa1d0881604000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000daeb3c7d672a22d63107a67c3b397fa1d0881604000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/dd3b1aa2.tsv"
  says: "its 2 validators with 3,245 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dd3b1aa220a65428ab96db2c8c02890cc513aa0700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bedb2f32b03a7dccc504af2bbd6ce2490e313f7c9cdc18174b7f13eb8967fa6e624defd5efd694a19f3b1923e14c0ab122b666948f9bb39a8bd06ea45659dfca1cb424029342c929712c15e0740a33bba5e83cc3783cde7d007b3bf61903cff8be43c83e88d4534880a3849d901669693ab2ee316f57ea9bbcaf2fb9b00bffaed61ce8752d6aed9060933c66d37484927fa17d683c23c8674aaaf8af824850eee1764f343f71e6410f91a581885cd00b5b6e01b639fcdf2b30eed240729cd0485ba11b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dd3b1aa220a65428ab96db2c8c02890cc513aa0700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bedb2f32b03a7dccc504af2bbd6ce2490e313f7c9cdc18174b7f13eb8967fa6e624defd5efd694a19f3b1923e14c0ab122b666948f9bb39a8bd06ea45659dfca1cb424029342c929712c15e0740a33bba5e83cc3783cde7d007b3bf61903cff8be43c83e88d4534880a3849d901669693ab2ee316f57ea9bbcaf2fb9b00bffaed61ce8752d6aed9060933c66d37484927fa17d683c23c8674aaaf8af824850eee1764f343f71e6410f91a581885cd00b5b6e01b639fcdf2b30eed240729cd0485ba11b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dd3b1aa220a65428ab96db2c8c02890cc513aa0700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bedb2f32b03a7dccc504af2bbd6ce2490e313f7c9cdc18174b7f13eb8967fa6e624defd5efd694a19f3b1923e14c0ab122b666948f9bb39a8bd06ea45659dfca1cb424029342c929712c15e0740a33bba5e83cc3783cde7d007b3bf61903cff8be43c83e88d4534880a3849d901669693ab2ee316f57ea9bbcaf2fb9b00bffaed61c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dd3b1aa220a65428ab96db2c8c02890cc513aa070000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3e2d8e750a675aea9b66a93e9cd0d13febc249468a745d52d7669a3da33ee5d8c412af871c521e0016ffbdd68b1b99fc425a498d70d56067556c370bb4e27f8981c71179d096112128d1591841cb57fc8eeae07912f395ba3a6a9379567c19e7aff3eb9c73e707f99620fc5a8805e3a4694fd95e50f29e6fc0147ac1b38b5a1277b1b74d8a4f8b6cb95c70ace1503fe730d0546b6b651ff835257c2f99f758234bbde534544e8c837c630414372a5539a585e89642ba051e7d155111811a1783c58cb1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dd3b1aa220a65428ab96db2c8c02890cc513aa070000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b52f393ab7b6a4a781a76d5203883d0636b7bf8d0d64bafb1eca60d4a8e7bff406c96c8abd11c640c5fe40fc23f3dcbd958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082e2d8e750a675aea9b66a93e9cd0d13febc249468a745d52d7669a3da33ee5d8c412af871c521e0016ffbdd68b1b99fc425a498d70d56067556c370bb4e27f8981c71179d096112128d1591841cb57fc8eeae07912f395ba3a6a9379567c19e7aff3eb9c73e707f99620fc5a8805e3a4694fd95e50f29e6fc0147ac1b38b5a1277b1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07":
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
  args: ["0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"]
  is: 45242640096098556588
  says: "the Safe holds 45.2 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 5,248 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f99fd94fc43c3b96f7ece48513d7844dbbae118/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: whose-bykey
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/bykey.txt"
  says: "both validators staked today come from the Safe's deposit at block 24,955,598"
  for: [whose, notes]
- id: whose-p2p
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/dd3b1aa2.txt"
  says: "the Safe's 3,201 ETH put into P2P at blocks 22,803,388 to 22,803,560 came back as 3,218 ETH at block 23,479,187"
  for: [whose, notes]
- id: whose-owners-eth
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/deposits.txt"
  says: "what each payment out of the Safe was made of, in the window of its deposits"
  for: [whose, notes]
- id: p2p-back
  tx: "0x4ba6be2bddd22affbc01e082492381685629883fc4b94e35ac118094644d4061"
  to: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  ok: true
  says: "P2P's fee distributor pays the Safe back its exited stake, block 23,479,187"
  for: [whose, notes]
- id: restaked
  tx: "0x6a48e4b20e3d1d635a63dea3f134ccbf04517cc0078b9de33b0d99c2b12f552e"
  to: "0xdd3b1aa220a65428ab96db2c8c02890cc513aa07"
  ok: true
  says: "the Safe stakes 3,201.5 ETH again, block 24,955,598"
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
  note: "tools/verify_card.py, another model, from --prepare: whose operator: both validators come from the 24,955,598 deposit (restaked), the stake P2P paid back at 23,479,187 (p2p-back) for owners' ETH put in at 22.8M (whose-p2p)."
  claims: "eea9f19521689ff44162cff37e16bf01406e69a3ed92a60c9a936ecf6061959c"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 3,245 ETH staked. It obeys three of its three ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $69,362 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xdd3b1aa220a65428ab96db2c8c02890cc513aa07) needs three of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/dd3b1aa2.tsv) lists its 2 validators with 3,245 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 3,244.74 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $69,362 at the block (45.2 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: the Safe itself 5,248 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owners' own. Two owners paid the Safe 3,200 ETH, which came from the third, `0xbdcee871`. That one had taken in ETH from 40 accounts since May 2017, none of them giving more than a quarter, and used it itself on lending and exchange contracts. The rest is stake that came back and was staked again. Read for the stake, not for what the Safe holds.
- By validator (whose-bykey, whose-p2p, whose-owners-eth): both validators staked today come from the Safe's deposit of 3,201.5 ETH at block 24,955,598. P2P's fee distributor had paid it 3,218 ETH at block 23,479,187 for what the Safe put into P2P at blocks 22,803,388 to 22,803,560, which was the owners' ETH.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid read from the ETH itself, not from who sent the deposits; `whose` stands. The total was 6,848 ETH, because the source repeats rows (#7049).
- 2027-01-01: confirmed; today's two validators traced back to the owners' ETH through the stake P2P paid back (#7039).
