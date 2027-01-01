---
id: safe-23c4f783-staked-eth-owner-keys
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
  address: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 845511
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
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  fn: "getOwners()(address[])"
  is: ["0x40df8897d38e0c47088a6d87898fa1f2787b5f49", "0x45b09813238d069f361f31ff9c8ec860ae37da45", "0x03c30e79ab7447388a26ae3931b854c477220ca4"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x40df8897d38e0c47088a6d87898fa1f2787b5f49"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x45b09813238d069f361f31ff9c8ec860ae37da45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x03c30e79ab7447388a26ae3931b854c477220ca4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  fn: "nonce()(uint256)"
  is: 24
  says: "it has run 24 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe22591362a5c50eb13c949dfc1ea0642b1a91673"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000040df8897d38e0c47088a6d87898fa1f2787b5f49000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000040df8897d38e0c47088a6d87898fa1f2787b5f49000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/23c4f783.tsv"
  says: "its 1 validator with 551 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: paid-hotwallet
  source: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  file: "src/HotWallet.sol"
  line: 9
  has: "contract HotWallet is HotWalletBase {"
  says: "the account that sent owner 0x40df8897 144.74 ETH is a hot wallet contract, a service"
  for: [whose, notes]
- id: paid-cow
  source: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  file: "src/contracts/GPv2Settlement.sol"
  line: 21
  has: "contract GPv2Settlement is GPv2Signing, ReentrancyGuard, StorageAccessible {"
  says: "the account that sent the owner 27.06 ETH is CoW Protocol's settlement contract, a router"
  for: [whose, notes]
- id: paid-exchange
  nonce: "0x4976a4a02f38326660d17bf34b431dc6e2eb2327"
  min: 1000000
  says: "the account that sent 0x7b42c2cb 32 ETH pays very many accounts: an exchange's hot wallet"
  for: [whose, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000023c4f783c9862b83e3a4f71cf05ab0bf82abe37900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c668082215a76f8f9272cd5c5a6f83e1b698e71af9658ac05088196c2ba3ad9a196828dbc86d6c6e1d0dfefb39252eefb875b6306bae25d0634b6e29703abff61be7d8eca3f2fceec09c25eebdef767e0f00c05a8114b270243a040deda180386f181adc8f1255bb2729846dd2d8f194d6d9694b373f9b3350648532c2d5a153061c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000023c4f783c9862b83e3a4f71cf05ab0bf82abe37900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c668082215a76f8f9272cd5c5a6f83e1b698e71af9658ac05088196c2ba3ad9a196828dbc86d6c6e1d0dfefb39252eefb875b6306bae25d0634b6e29703abff61be7d8eca3f2fceec09c25eebdef767e0f00c05a8114b270243a040deda180386f181adc8f1255bb2729846dd2d8f194d6d9694b373f9b3350648532c2d5a153061c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000023c4f783c9862b83e3a4f71cf05ab0bf82abe37900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c668082215a76f8f9272cd5c5a6f83e1b698e71af9658ac05088196c2ba3ad9a196828dbc86d6c6e1d0dfefb39252eefb875b6306bae25d0634b6e29703abff61b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000023c4f783c9862b83e3a4f71cf05ab0bf82abe3790000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000008276aabe8c0978f15447b83ac37e09737f1148ba286a8008b0b7277ca1f8701f6a71dcae92b109d253a0d7a22701a44bf50baeec9b19bdcdc6a159d40759cc7e1b1b9eed2aeca570e4c0b1060c683eb410998e22c243a78a5c1b2caba584123e12cd5e2a9d704a762cd9f81fb85051bab166976f53f000a44f4fefac71cecce109831c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000023c4f783c9862b83e3a4f71cf05ab0bf82abe3790000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060808c0cf14b87a37f3c45fec16ef7874f5438e52cdb5e0723e61bd274e9650d0f4060ec59165d49d0dbf124b5cd6db9cf958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004176aabe8c0978f15447b83ac37e09737f1148ba286a8008b0b7277ca1f8701f6a71dcae92b109d253a0d7a22701a44bf50baeec9b19bdcdc6a159d40759cc7e1b1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379":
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
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"]
  is: 28465329815166349393
  says: "the Safe holds 28.5 rETH"
  for: [what, notes]
- id: holds-2
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"]
  is: 5495209980000000000000
  says: "the Safe holds 5,495 LINK"
  for: [what, notes]
- id: recovery-key
  call: "0xe22591362a5c50eb13c949dfc1ea0642b1a91673"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0x45b09813238d069f361f31ff9c8ec860ae37da45"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0xe22591362a5c50eb13c949dfc1ea0642b1a91673"
  fn: "txCooldown()(uint256)"
  is: 15552000
  says: "they run after 180 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0xe22591362a5c50eb13c949dfc1ea0642b1a91673"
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
  call: "0xe22591362a5c50eb13c949dfc1ea0642b1a91673"
  fn: "owner()(address)"
  is: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e22591362a5c50eb13c949dfc1ea0642b1a91673"
  from: "0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0x45b09813238d069f361f31ff9c8ec860ae37da45"
  is: 0
  says: "the recovery key has sent 0 transactions"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners, threshold, the exit and merge simulations, the 551 ETH stake, the Safe's own holdings, the Delay module's wait and skip, and the mixed whose all match the reads."
  claims: "ea21b621dc3772423275d3418b63eb182d8facbfec155dea9c4a5db102b9177a"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 551 ETH staked. It obeys two of its three ECDSA keys. Whoever derives two merges it away over weeks. It also holds $92,455. A recovery key could do it alone after 180 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0x23c4f783c9862b83e3a4f71cf05ab0bf82abe379) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/23c4f783.tsv) lists its 1 validator with 551 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 551.50 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $92,455 at the block (28.5 rETH, 5,495 LINK, 1.1 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec (no simulation runs the beacon chain): at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- No deposit names this Safe: its validator got this withdrawal address later. Its 9 deposits, by the validator's public key in the deposit logs, total 544 ETH: owner 0x40df8897 310 ETH (blocks 25,772,931 to 26,516,994), the Safe itself 202 ETH (blocks 23,285,589 and 23,854,269), and 0x7b42c2cb, not an owner, 32 ETH (block 14,926,143).
- Whose money: `mixed`. Owner 0x40df8897's 310 ETH came from 311.98 ETH in: 144.74 ETH from the hot wallet 0xa9d1e08c and 27.06 ETH from CoW's settlement 0x9008d19f58, service payouts, the owner's own; 32.28 ETH from 0x1d9892c8 (held about two months) and 1 ETH from 0x28f1f016 (2022), held as its own; 72.3 ETH from 0xb3cce4fc and 33.62 ETH from 0x40e3fa33. The Safe's 202 ETH came from 418.19 ETH in 341 withdrawals. The 32 ETH from 0x7b42c2cb came from the exchange hot wallet 0x4976a4a0 20 blocks earlier; it is not an owner. So the stake has an owners' own part (at least 205 ETH, from service payouts and ETH held for months) and another party's part (the outsider's 32 ETH and the 72.3 ETH passed on within days): `mixed`. The rating doesn't depend on it.
- The module 0xe2259136 is a Zodiac Delay: a recovery key, 0x45b09813, may queue any order, which runs after 180 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.


### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: whose read from the validator's deposits and their payers' ETH: mixed (#7049).
