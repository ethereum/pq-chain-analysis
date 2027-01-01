---
id: gnosissafe-ef2a2b46-staked-eth-owner-keys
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
  address: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xef2a2b46614c87578148aac11f46f066502c8fab#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1686957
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
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  fn: "getOwners()(address[])"
  is: ["0x4aae68a5c2ff8bbde6efbc893e7793969576ebc4", "0x8ad770cae3082ca747950436fba03185c32a2c00", "0xd137fc43cd605ee82e9bb4570b6890851fb5450c"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x4aae68a5c2ff8bbde6efbc893e7793969576ebc4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x8ad770cae3082ca747950436fba03185c32a2c00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xd137fc43cd605ee82e9bb4570b6890851fb5450c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  fn: "nonce()(uint256)"
  is: 70
  says: "it has run 70 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004aae68a5c2ff8bbde6efbc893e7793969576ebc4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xef2a2b46614c87578148aac11f46f066502c8fab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004aae68a5c2ff8bbde6efbc893e7793969576ebc4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ef2a2b46.tsv"
  says: "its 33 validators with 1,100 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ef2a2b46614c87578148aac11f46f066502c8fab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003899ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c1ac3ea8362bbbed38411acc6047fb7fef3176efe6a24069a450d5dc4c64b7e42a42ea5882fe37b4422e3f122d9b621fd9a951107c62c11216405d41f0aeddd01cd375f7294f98494f85a0a6ca3e6cb81562dbc6abe5f82b4c4a285eabbc3a495129b356bb3d98cb4c551fe00833caea235c90c64c5085506538985072de71144f1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xef2a2b46614c87578148aac11f46f066502c8fab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xef2a2b46614c87578148aac11f46f066502c8fab99ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ef2a2b46614c87578148aac11f46f066502c8fab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003899ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c1ac3ea8362bbbed38411acc6047fb7fef3176efe6a24069a450d5dc4c64b7e42a42ea5882fe37b4422e3f122d9b621fd9a951107c62c11216405d41f0aeddd01cd375f7294f98494f85a0a6ca3e6cb81562dbc6abe5f82b4c4a285eabbc3a495129b356bb3d98cb4c551fe00833caea235c90c64c5085506538985072de71144f1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ef2a2b46614c87578148aac11f46f066502c8fab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003899ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c1ac3ea8362bbbed38411acc6047fb7fef3176efe6a24069a450d5dc4c64b7e42a42ea5882fe37b4422e3f122d9b621fd9a951107c62c11216405d41f0aeddd01c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xef2a2b46614c87578148aac11f46f066502c8fab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ef2a2b46614c87578148aac11f46f066502c8fab0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006099ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082d2df242cd47db1ddb233ec301c0f3b05e91aed9e018c6dc7cf0477ab46f66ff60c88ff39a24f1a06648df28a2bdd5d9084bfbc463683776fad2af54f6b0948511b86d4e3cdd88da5bf6f27e24d6d23cd92965a11d49d785028cd0a1b08fff1643e0ba2d45a9206116835676152ad5bcf5978aa0b3174a5084f6da6b0f5c082d2e11b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xef2a2b46614c87578148aac11f46f066502c8fab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xef2a2b46614c87578148aac11f46f066502c8fab99ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ef2a2b46614c87578148aac11f46f066502c8fab0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006099ba9a7bf7f5c3c13c0860133f230be02ab1599bbb3b381dedf54e02a96005aee1f03c91a389ba98ecc3601baf74f25f958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041d2df242cd47db1ddb233ec301c0f3b05e91aed9e018c6dc7cf0477ab46f66ff60c88ff39a24f1a06648df28a2bdd5d9084bfbc463683776fad2af54f6b0948511b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xef2a2b46614c87578148aac11f46f066502c8fab":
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
  args: ["0xef2a2b46614c87578148aac11f46f066502c8fab"]
  is: 11458200546520495607
  says: "the Safe holds 11.5 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 1,216 ETH from six accounts"
  for: [whose, notes]
- id: owner-paid
  tx: "0x64866d366bb5aabb7b23012dadaac527dbc3d707dffca07f0ad7387adf642eb5"
  to: "0x1694445b088df528dccb2773885cd284b11894bd"
  ok: true
  says: "owner 0xd137fc43 sent 0x1694445b 64.1 ETH"
  for: [whose, notes]
- id: owner-deposit-1
  tx: "0x8180ca359ff66af0d248680fd09cbdac3ed14780e0bd6f9659f4d2a284829d6f"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0x1694445b deposited 32 ETH for this Safe"
  for: [whose, notes]
- id: owner-deposit-2
  tx: "0x86c173754cf1224c731fbf05402d5d703e3970b15a4dc627f1e6f19938cc3275"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0x1694445b deposited 32 ETH for this Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the 2-of-3 ECDSA owners can order exit or merge, and whose is mixed: 64 ETH from owner 0xd137fc43 via 0x1694445b, 1,152 ETH from non-owners."
  claims: "06b63b5afd823a72f94b6196e7be2f8564cc22b8934e778a4910023af6dcc39a"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,100 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $17,567 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xef2a2b46614c87578148aac11f46f066502c8fab) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ef2a2b46.tsv) lists its 33 validators with 1,100 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,100.35 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $17,567 at the block (11.5 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 1,216 ETH from six accounts: 0x4e212900, not an owner, 768 ETH; 0x4b1f31eb, not an owner, 224 ETH; 0x9d4b1b28, not an owner, 96 ETH; 0x1694445b 64 ETH; owner 0x8ad770ca 32 ETH; the Safe itself 32 ETH.
- Whose money: `mixed`. Owners' part 64 of 1,216 ETH: owner 0xd137fc43 sent 0x1694445b 64.11 ETH (blocks 18,250,681–18,250,748), which paid the Safe 64 ETH in two deposits (blocks 18,250,840–18,250,848). The other 1,152 ETH came from accounts that are not owners: 0x4e212900 (held since 2020–2022), 0x4b1f31eb (held since 2018–2020), 0x9d4b1b28 (from 0xf45212f0, 2022), owner 0x8ad770ca's 32 ETH (funded by 0x4e212900's 33 ETH just before), and the Safe's 32 ETH from its balance. Read to block 26,738,500.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
