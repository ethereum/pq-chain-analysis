---
id: gnosissafe-3a4ba64a-staked-eth-owner-keys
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
  address: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a4ba64a279aba538cd218e63e009d76db330059#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2321826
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
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  fn: "getOwners()(address[])"
  is: ["0x394a8f03d6872876e3eb9c2ea36a037baf153aac", "0x7519cf1519bd02f8b3fcd6bc8632f3afad1e6303", "0x517d6253717fb97361665497c8919631f8c56cd7"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x394a8f03d6872876e3eb9c2ea36a037baf153aac"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x7519cf1519bd02f8b3fcd6bc8632f3afad1e6303"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x517d6253717fb97361665497c8919631f8c56cd7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  fn: "nonce()(uint256)"
  is: 69
  says: "it has run 69 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000394a8f03d6872876e3eb9c2ea36a037baf153aac000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000394a8f03d6872876e3eb9c2ea36a037baf153aac000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3a4ba64a.tsv"
  says: "its 2 validators with 1,514 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003a4ba64a279aba538cd218e63e009d76db33005900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829b03ef9226ea5e0645fe19a216cea753b21b30d42a0ad7325f52112ccc90b6516f1968d6a3f2b93c57ba95e38d5c969781475abe3a3225745a8c4dc522978d461c58c18d739ae31de33191a895bb5dfbaa2839dd362b0960aa8d9f47858f492c997a5af2348776e7fa5e4358f5982f3021a7215c268b67a380ce4f8925ab6d2e821c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3a4ba64a279aba538cd218e63e009d76db330059":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x3a4ba64a279aba538cd218e63e009d76db3300599736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003a4ba64a279aba538cd218e63e009d76db33005900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829b03ef9226ea5e0645fe19a216cea753b21b30d42a0ad7325f52112ccc90b6516f1968d6a3f2b93c57ba95e38d5c969781475abe3a3225745a8c4dc522978d461c58c18d739ae31de33191a895bb5dfbaa2839dd362b0960aa8d9f47858f492c997a5af2348776e7fa5e4358f5982f3021a7215c268b67a380ce4f8925ab6d2e821c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003a4ba64a279aba538cd218e63e009d76db33005900000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000389736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419b03ef9226ea5e0645fe19a216cea753b21b30d42a0ad7325f52112ccc90b6516f1968d6a3f2b93c57ba95e38d5c969781475abe3a3225745a8c4dc522978d461c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3a4ba64a279aba538cd218e63e009d76db330059":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003a4ba64a279aba538cd218e63e009d76db3300590000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000609736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082c51564cf84030185dca022c49ffc163f4ca6ed45d418cb83b957ab42dfb32b5f45152e3a0a2315447250dc6b7bd81267514f4429604910f552f9930c0bfa3de21cd9aec613ef13eeaa409f99e682df85c0d06ba811a784d025d6b2715575a249bd4dcde6b96031ba30657165bacc8e46531dd5aee85fe1dc2ab890c1bc550ab2d01c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3a4ba64a279aba538cd218e63e009d76db330059":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x3a4ba64a279aba538cd218e63e009d76db3300599736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003a4ba64a279aba538cd218e63e009d76db3300590000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000609736d2e0fd6d775bf04485a81ba3f00b8454bf4e4405ffd56b0778a2a3a039b4dc77d69c1aa3ba9a2421f358be60728f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041c51564cf84030185dca022c49ffc163f4ca6ed45d418cb83b957ab42dfb32b5f45152e3a0a2315447250dc6b7bd81267514f4429604910f552f9930c0bfa3de21c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3a4ba64a279aba538cd218e63e009d76db330059":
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
  says: "deposits that named this wallet, exited validators included: 768 ETH from two accounts"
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
- id: paid-517d6253-a9d1e08c
  tx: "0x905d574872df03f5e931acd0f3bd7d877f089529832ca29875794d5aeaa7683b"
  ok: true
  says: "the largest of its payouts to the owner's own account: 35 ETH, block 18,063,736"
  for: [whose, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x3a4ba64a279aba538cd218e63e009d76db330059", 0, 50]
  is: [["0xe9d696084a58e16e55df9429e4d01bef54718080"], 0]
  says: "the module lists one delegate for this Safe"
  for: [action, notes]
- id: allowance-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x3a4ba64a279aba538cd218e63e009d76db330059", "0xe9d696084a58e16e55df9429e4d01bef54718080", "0x0000000000000000000000000000000000000000"]
  is: ["3000000000000000000", 0, 10080, 29972196, 4]
  says: "this delegate may spend 3 ETH every 10,080 minutes, a week; none is spent"
  for: [action, notes]
- id: delegate-1
  code: "0xe9d696084a58e16e55df9429e4d01bef54718080"
  is: empty
  says: "the delegate is a plain account, run by an ECDSA key"
  for: [action, notes]
- id: remove-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xdd43a79f000000000000000000000000e9d696084a58e16e55df9429e4d01bef547180800000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3a4ba64a279aba538cd218e63e009d76db330059"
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
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 704 ETH from 0xe0c4c483, 728 from the Safe, 64 from owner 0x517d6253"
  for: [whose, notes]
- id: sister-pays
  tx: "0x59103060506785fa2dab71c33cf5774c304e8e91cddd21546787fff330c5ce32"
  to: "0xc359b98d7597ea581fff755db24cffefcfdc768a"
  ok: true
  says: "Safe 0xc359b98d paid this Safe 719.9 ETH, block 22,618,917"
  for: [whose, notes]
- id: safe-stakes
  tx: "0xe465c52cd79385fed43ab0c104c38841ae47ad17d65a796e11848e94584fb207"
  to: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  ok: true
  says: "the Safe staked 719 ETH, block 22,619,166"
  for: [whose, notes]
- id: owners-then
  call: "0x3a4ba64a279aba538cd218e63e009d76db330059"
  fn: "getOwners()(address[])"
  at: 22618917
  is: ["0x394a8f03d6872876e3eb9c2ea36a037baf153aac", "0x7519cf1519bd02f8b3fcd6bc8632f3afad1e6303", "0x517d6253717fb97361665497c8919631f8c56cd7"]
  says: "this Safe's three owners then"
  for: [whose, notes]
- id: sister-owners
  call: "0xc359b98d7597ea581fff755db24cffefcfdc768a"
  fn: "getOwners()(address[])"
  at: 22618917
  is: ["0x7519cf1519bd02f8b3fcd6bc8632f3afad1e6303", "0x517d6253717fb97361665497c8919631f8c56cd7", "0x394a8f03d6872876e3eb9c2ea36a037baf153aac"]
  says: "the paying Safe had the same three owners then"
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
  note: "tools/verify_card.py, another model, from --prepare: All 41 checks re-ran ok: 704 ETH from an untied payer, 728 from the Safe, 64 from an owner; the one delegate may spend ETH only."
  claims: "f00b4f3e1884cfee77bd87be018e74a1ad2de81f902fb5cb940ccf3fe7d551f2"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,514 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x3a4ba64a279aba538cd218e63e009d76db330059) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3a4ba64a.tsv) lists its 2 validators with 1,514 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,514.45 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $125 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake: the Safe itself 728 ETH, `0xe0c4c483`, not an owner, 704 ETH, and owner `0x517d6253` 64 ETH. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: partly an owner's. The owner's 64 ETH had come out of the exchange-type hot wallet `0xa9d1e08c` to its own account. That is 4% of the stake. Nothing ties `0xe0c4c483` to an owner. Safe `0xc359b98d`, which has the same three owners, sent this Safe 720 ETH of what it staked (sister-pays, sister-owners); where that Safe had it from isn't traced here. Read for the stake, not for what the Safe holds.
- The module is Safe's AllowanceModule: one delegate, an ECDSA key, may spend 3 ETH a week. New owners don't stop that; removeDelegate does. The module sends ETH without data or a token transfer, so it can't order an exit or a merge.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
