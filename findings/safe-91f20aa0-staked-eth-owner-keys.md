---
id: safe-91f20aa0-staked-eth-owner-keys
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
  address: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x91f20aa067a3756dfd88501b32c94d3444328828#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 25740745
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
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  fn: "getOwners()(address[])"
  is: ["0x79d63030c593b6ce46f8ca360af216c979325ba8", "0xb6819775041feb4743006f634d34bc83a5b3822c", "0x3623847a82c58513a0dd2e7892b99e352474bcf9", "0xb488c97f8397289e54be27655c2ad05a29f84676"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x79d63030c593b6ce46f8ca360af216c979325ba8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xb6819775041feb4743006f634d34bc83a5b3822c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x3623847a82c58513a0dd2e7892b99e352474bcf9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xb488c97f8397289e54be27655c2ad05a29f84676"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  fn: "nonce()(uint256)"
  is: 1
  says: "it has run 1 transaction, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079d63030c593b6ce46f8ca360af216c979325ba8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079d63030c593b6ce46f8ca360af216c979325ba8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/91f20aa0.tsv"
  says: "its 11 validators with 16,790 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000091f20aa067a3756dfd88501b32c94d344432882800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824b4038f540724c6d9e1f8cc038f976e1ea30de680f319887ee9f6b933aa5e44b5b1b63077abc20a5d7db5d5beb0d3104f9b00170e084a449e0e168f43748006a1cfef6c152852f14c3754ba6a450428b0ae428182ddb41a788a34135ca0fe4b48d48ff66145883fb5536323d5ce61b2722df2d29b42f2a7274f11eecc63bddcfa41c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x91f20aa067a3756dfd88501b32c94d3444328828":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x91f20aa067a3756dfd88501b32c94d3444328828a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed580000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000091f20aa067a3756dfd88501b32c94d344432882800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824b4038f540724c6d9e1f8cc038f976e1ea30de680f319887ee9f6b933aa5e44b5b1b63077abc20a5d7db5d5beb0d3104f9b00170e084a449e0e168f43748006a1cfef6c152852f14c3754ba6a450428b0ae428182ddb41a788a34135ca0fe4b48d48ff66145883fb5536323d5ce61b2722df2d29b42f2a7274f11eecc63bddcfa41c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000091f20aa067a3756dfd88501b32c94d344432882800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414b4038f540724c6d9e1f8cc038f976e1ea30de680f319887ee9f6b933aa5e44b5b1b63077abc20a5d7db5d5beb0d3104f9b00170e084a449e0e168f43748006a1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x91f20aa067a3756dfd88501b32c94d3444328828":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000091f20aa067a3756dfd88501b32c94d34443288280000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed58958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082558df53a182f6dba8512357ec04ccbcab74feee26e459b9a64c626b90708ec540dc69dece62650f734ed0aea927c76af700703e080c35650efb168bd3386ae071c09401e22c3c45c8a2c715d2506db8ea696cb81f3b7a4f12db95d62eb08eeb0513255e04f1332e1d2743906578fe7c90718679aea787f89330124bd09620f36341c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x91f20aa067a3756dfd88501b32c94d3444328828":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x91f20aa067a3756dfd88501b32c94d3444328828a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed58958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000091f20aa067a3756dfd88501b32c94d34443288280000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a31e0be02965c52bec9a109ba560296eef2f01f95666fcef7f79dc56bd4a08e05e722f06589c7c8ace6d10410b34ed58958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041558df53a182f6dba8512357ec04ccbcab74feee26e459b9a64c626b90708ec540dc69dece62650f734ed0aea927c76af700703e080c35650efb168bd3386ae071c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x91f20aa067a3756dfd88501b32c94d3444328828":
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
  says: "who paid the stake's deposits: 16,500 ETH from one account"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: payer-funds
  tx: "0x80e38b313a86b1337364d4f509617c7dfe3402a845e4ea86fa0eb5957eb42314"
  to: "0x79d63030c593b6ce46f8ca360af216c979325ba8"
  ok: true
  says: "0x34cb778e gives an owner 1 ETH at block 24,359,914"
  for: [whose, notes]
- id: owner-runs
  tx: "0x98df033f275bfd8c1e16e4c8b528370b25c68e017ce9ded03957806227420935"
  to: "0x91f20aa067a3756dfd88501b32c94d3444328828"
  ok: true
  says: "that owner then runs the Safe, at block 24,360,112"
  for: [whose, notes]
- id: payer-stakes
  tx: "0x8d58199006fd562046051e8104ea09f9e5b03cd64afdafa7a22fca355b0c8459"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0x34cb778e stakes the first 1,500 ETH at block 24,360,524"
  for: [whose, notes]
- id: payer-had
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x34cb778ea0b3e386a16616ec643f06e900bdea26"]
  is: "17605079674161888018339"
  at: 24359900
  says: "it held 17,605 ETH before"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe needs two of its four plain ECDSA owners, with no module and no guard; its 11 validators hold 16,790 ETH and two test keys order exit and merge while one key fewer is refused. whose operator: one account 0x34cb778e paid all 16,500 ETH of the stake, held 17,605 ETH before, and gave owner 0x79d63030 1 ETH at block 24,359,914; that owner ran the Safe at 24,360,112 and the payer staked at 24,360,524."
  claims: "aa45ac3b2f9dd6555733b10958c5c9410885b7abcbe80f8427a05b7ca7d698be"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 16,790 ETH staked. It obeys two of its four ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x91f20aa067a3756dfd88501b32c94d3444328828) needs two of its four owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/91f20aa0.tsv) lists its 11 validators with 16,790 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 16,789.84 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $767 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0x34cb778e, never an owner, 16,500 ETH.
- Whose money: the owners' side's own. 0x34cb778e paid for all of it. It gave an owner the ETH for the Safe's first run and staked 400 blocks after that run (payer-funds, owner-runs, payer-stakes). It has sent 35 transactions in all. Its ETH came back from validators of its own (payer-had); 0xb15c2979 and 0xcb17f8b8 had paid for those in 2021 and 2022.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: `whose` set to operator: the account that paid the stake gave an owner the ETH for the Safe's first run (#7054).
