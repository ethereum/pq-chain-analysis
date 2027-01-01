---
id: safe-446c183d-staked-eth-owner-keys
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
  address: "0x446c183d25559c2953673c0b2f53824bc7955437"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x446c183d25559c2953673c0b2f53824bc7955437#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1204352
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
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  fn: "getOwners()(address[])"
  is: ["0x23010258b57cb8d451d9630931299be3494b7141", "0x97375095e2ff9f0fb31e8f1cbedb2ad7f4372340", "0x74c927eb4992e9a4ecd56bed36269bb554f835a6", "0x5d3128ad15d6c4b6dbacf36629eb628a39960eca", "0xc90c24e9f5f27ac04634b8551ea358e3f2f23b0e"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x23010258b57cb8d451d9630931299be3494b7141"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x97375095e2ff9f0fb31e8f1cbedb2ad7f4372340"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x74c927eb4992e9a4ecd56bed36269bb554f835a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x5d3128ad15d6c4b6dbacf36629eb628a39960eca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xc90c24e9f5f27ac04634b8551ea358e3f2f23b0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  fn: "nonce()(uint256)"
  is: 18
  says: "it has run 18 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x446c183d25559c2953673c0b2f53824bc7955437"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x669b1bdd31090232b685ac09b9ea98c4faff1bfb"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x446c183d25559c2953673c0b2f53824bc7955437"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000023010258b57cb8d451d9630931299be3494b7141000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x446c183d25559c2953673c0b2f53824bc7955437"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000023010258b57cb8d451d9630931299be3494b7141000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/446c183d.tsv"
  says: "its 4 validators with 786 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000446c183d25559c2953673c0b2f53824bc795543700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb403651122920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a5d693d95ca1af4913914f98a3a4b614152947c80f218ba7f37051174d5e63b554e5172a3463c4e9d2bc28a4550d0d0566a7816e4fad8b275aeb652f0a9f47e21c445736b69803f5e2caf1e90302b2bd756795f366eb4d5bb8086c28621e63c22306e9261cad91f151571879dc29135312b790139e61f45a750d3ed99cc304bb761cad7bc3432d1f694873b71a58ef8ed36aedd10a8339d5f7b653c2d269c410677a1fa08ab9ea4621106f56d7e95f461704eea72657e525fb316e1f333d1b391a0e1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x446c183d25559c2953673c0b2f53824bc7955437":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x446c183d25559c2953673c0b2f53824bc7955437a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb403651122920000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000446c183d25559c2953673c0b2f53824bc795543700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb403651122920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a5d693d95ca1af4913914f98a3a4b614152947c80f218ba7f37051174d5e63b554e5172a3463c4e9d2bc28a4550d0d0566a7816e4fad8b275aeb652f0a9f47e21c445736b69803f5e2caf1e90302b2bd756795f366eb4d5bb8086c28621e63c22306e9261cad91f151571879dc29135312b790139e61f45a750d3ed99cc304bb761cad7bc3432d1f694873b71a58ef8ed36aedd10a8339d5f7b653c2d269c410677a1fa08ab9ea4621106f56d7e95f461704eea72657e525fb316e1f333d1b391a0e1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000446c183d25559c2953673c0b2f53824bc795543700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb40365112292000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a5d693d95ca1af4913914f98a3a4b614152947c80f218ba7f37051174d5e63b554e5172a3463c4e9d2bc28a4550d0d0566a7816e4fad8b275aeb652f0a9f47e21c445736b69803f5e2caf1e90302b2bd756795f366eb4d5bb8086c28621e63c22306e9261cad91f151571879dc29135312b790139e61f45a750d3ed99cc304bb761c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x446c183d25559c2953673c0b2f53824bc7955437":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000446c183d25559c2953673c0b2f53824bc79554370000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb40365112292958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c33b010bf44a1fa567e7404b9bbd4dab2936fa72d840bb74cf80bb2cbcba6140485887f8882cc669281c62d7558511e20993c46146678fc913ec6937f66141dc5e1b2afca165fa4d964592bb7a422ac61530978c42a28bb79f69b1027546c6983c6e259636fe6e04eb15e2a9e554dcfd57041d3cbe04c2d3fb727b1e0e8b6bab78301c4a674942174572c77749d67d3784f80767dfa8159ad4de785f88a291b1f810740ab947799440dbc35778d5ba5dd600554560b3a3e7f197a416f41c63e255cdbe1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x446c183d25559c2953673c0b2f53824bc7955437":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x446c183d25559c2953673c0b2f53824bc7955437a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb40365112292958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000446c183d25559c2953673c0b2f53824bc79554370000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a16d12ae9e3c3cec96f0d0ef90bfcca3e7e75cee671a67d62684aaaf4fc64a8708aee294f6c924002d4bb40365112292958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000823b010bf44a1fa567e7404b9bbd4dab2936fa72d840bb74cf80bb2cbcba6140485887f8882cc669281c62d7558511e20993c46146678fc913ec6937f66141dc5e1b2afca165fa4d964592bb7a422ac61530978c42a28bb79f69b1027546c6983c6e259636fe6e04eb15e2a9e554dcfd57041d3cbe04c2d3fb727b1e0e8b6bab78301c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x446c183d25559c2953673c0b2f53824bc7955437":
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
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 128 ETH from two accounts"
  for: [notes]
- id: recovery-key
  call: "0x669b1bdd31090232b685ac09b9ea98c4faff1bfb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0x6f57b804500e7f2f50ad225202a34da7a60b14d1"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x669b1bdd31090232b685ac09b9ea98c4faff1bfb"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "they run after 56 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x669b1bdd31090232b685ac09b9ea98c4faff1bfb"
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
  call: "0x669b1bdd31090232b685ac09b9ea98c4faff1bfb"
  fn: "owner()(address)"
  is: "0x446c183d25559c2953673c0b2f53824bc7955437"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0x446c183d25559c2953673c0b2f53824bc7955437"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000669b1bdd31090232b685ac09b9ea98c4faff1bfb"
  from: "0x446c183d25559c2953673c0b2f53824bc7955437"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0x6f57b804500e7f2f50ad225202a34da7a60b14d1"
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

This Safe is the withdrawal address of validators with 786 ETH staked. It obeys three of its five ECDSA keys. An attacker who derives three merges the stake into his own validators over weeks. A recovery key could do it alone after 56 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0x446c183d25559c2953673c0b2f53824bc7955437) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/446c183d.tsv) lists its 4 validators with 786 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 785.56 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $428 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): the Safe itself 651 ETH; 0xa2f36185, never an owner, 96 ETH; 0xb064c124, never an owner, 32 ETH.
- The module 0x669b1bdd is a Zodiac Delay: a recovery key, 0x6f57b804, may queue any order, which runs after 56 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
