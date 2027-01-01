---
id: safe-3fd8462e-staked-eth-owner-keys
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
  address: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4929000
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
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  fn: "getOwners()(address[])"
  is: ["0x565d95832b0d55536baf151fca5bbbcb411a6df2", "0xb9fc7a5e4147e013e20348d94ad2badadf4d2045", "0x338ad53f251a7a9a1e4644f91802edbd0683175d", "0x4db68b7b3b548888e145c501b75df4aefa91ba18"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x565d95832b0d55536baf151fca5bbbcb411a6df2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xb9fc7a5e4147e013e20348d94ad2badadf4d2045"
  is: contract
  says: "this owner is a contract; the attack does not need it"
  for: [what, evidence-1, notes]
- id: owner-3
  code: "0x338ad53f251a7a9a1e4644f91802edbd0683175d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x4db68b7b3b548888e145c501b75df4aefa91ba18"
  is: contract
  says: "this owner is a contract; the attack does not need it"
  for: [what, evidence-1, notes]
- id: nonce
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  fn: "nonce()(uint256)"
  is: 178
  says: "it has run 178 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000565d95832b0d55536baf151fca5bbbcb411a6df2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000565d95832b0d55536baf151fca5bbbcb411a6df2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3fd8462e.tsv"
  says: "its 2 validators with 3,215 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003fd8462e467708e5d1dd4ad6becf4058d4ccbd8d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2235c76ab22b92b53be5857626fb32b722eb1aeffcf2192686464d2369ebcfe626f339eb967bff5ea620572df807d805fdf71f89ab6abdf8ae08fa95d8b142f1bc05d0284060e375c974e33b318305dcc35c712dc6dead7809c10f36f6e1f9ab302351f1455dfd88c1e559fc03d7c7cadb20d1e99e329697daffb7cdf61481c9d1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8dad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d014080000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003fd8462e467708e5d1dd4ad6becf4058d4ccbd8d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2235c76ab22b92b53be5857626fb32b722eb1aeffcf2192686464d2369ebcfe626f339eb967bff5ea620572df807d805fdf71f89ab6abdf8ae08fa95d8b142f1bc05d0284060e375c974e33b318305dcc35c712dc6dead7809c10f36f6e1f9ab302351f1455dfd88c1e559fc03d7c7cadb20d1e99e329697daffb7cdf61481c9d1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003fd8462e467708e5d1dd4ad6becf4058d4ccbd8d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c2235c76ab22b92b53be5857626fb32b722eb1aeffcf2192686464d2369ebcfe626f339eb967bff5ea620572df807d805fdf71f89ab6abdf8ae08fa95d8b142f1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003fd8462e467708e5d1dd4ad6becf4058d4ccbd8d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082034ccd237523d0a61c58108a57ffd1f0076e52f591aadfe5abfd40c595e88b8a68c0c9c4122ea68dd825924dca9f52adf3fc7e9a26066d110538d4398ef212881cc9a93cf835d8bc8b7043e15e3432841938e1cbaea6e31cdf6fc40057c351e1e86f087bbe070529518c84c42fac20bf3bb0ed7c854e328bee954733f945c334c01c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8dad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003fd8462e467708e5d1dd4ad6becf4058d4ccbd8d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ad8698e0d85b4a18d2718252d19b1a8ec930a0409c373325bc30396ba2cfb63cc9f08a4b690e23810104e46f17d01408958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041034ccd237523d0a61c58108a57ffd1f0076e52f591aadfe5abfd40c595e88b8a68c0c9c4122ea68dd825924dca9f52adf3fc7e9a26066d110538d4398ef212881c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d":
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
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"]
  is: 100082706
  says: "the Safe holds 1.0 WBTC"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"]
  is: 22360668018066555510
  says: "the Safe holds 22.4 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 3,104 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3380f8c2772a7be25c0b8e2a4e06421632b40454/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: owner-stakes
  tx: "0xa2bbd16c8e5cab66f86775c5e73f0e894c4e8dc9aad62f3ba03b8be06ef5ce66"
  ok: true
  says: "the larger of the owner's two stakes: 2,368 ETH, block 16,149,142"
  for: [whose, notes]
- id: came-back
  tx: "0x06435a7a81e7fff5335ffd3efedef4aa001260fcc2f16657a641a1856151de77"
  ok: true
  says: "1,780 ETH goes from the Safe to that owner just before"
  for: [whose, notes]
- id: outsider-pays
  tx: "0x8365ebf9c40813fb58a18b019d0875a182bd3bc2af30213a444a308c82c731a8"
  to: "0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d"
  ok: true
  says: "0xa80d0c69 pays in 75.41 ETH, block 17,325,707"
  for: [whose, notes]
- id: safe-stakes
  tx: "0x4efc66ab372976fa0bdd9c7e37c575a2083f01884b528262cc00a144050157eb"
  ok: true
  says: "the Safe stakes 288 ETH itself, block 19,927,983"
  for: [whose, notes]
- id: whose-bykey
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/bykey.txt"
  says: "the 2 validators staked today and every key merged into them matched to the owner's and the Safe's deposits"
  for: [whose, notes]
- id: whose-safe-part
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/deposits.txt"
  says: "what the Safe's 288 ETH deposit at block 19,927,983 was made of, under both accountings"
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
  note: "tools/verify_card.py, another model, from --prepare: whose mixed: today's 2 validators and every merged key match the owner's and the Safe's deposits (whose-bykey); 0xa80d0c69 gave 2.2-2.4% of the stake under both accountings."
  claims: "4ff3634145ad7646bcd1d2420378299a290e96b1b8435c075ee009dfb337ee1d"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 3,215 ETH staked. It obeys two of its four owners, two of them ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $82,253 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x3fd8462e467708e5d1dd4ad6becf4058d4ccbd8d) needs two of its four owners, two of them ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3fd8462e.tsv) lists its 2 validators with 3,215 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 3,215.02 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $82,253 at the block (1.0 WBTC, 22.4 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owner 0x338ad53f 2,816 ETH; the Safe itself 288 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: mostly the owners'. The owner that paid had gathered ETH since 2020. 1,780 ETH came back to it from the Safe just before, into which it had put 3,304. Of the 288 ETH the Safe staked itself, at least 68, or 2% of the whole stake, came from `0xa80d0c69`, which nothing ties to an owner. Read for the stake, not for what the Safe holds.
- By validator (whose-bykey, whose-safe-part): the 2 validators staked today, and every validator merged into them, were deposited by owner 0x338ad53f at blocks 16,148,358 to 16,149,142 or in the Safe's deposit at block 19,927,983. `0xa80d0c69`'s part of the Safe's 288 ETH is 68 to 75 ETH, 2.2% to 2.4% of the stake.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, by who sent the deposits; part of the ETH came from an outsider; their total was 5,920 ETH, because the source repeats rows (#7049).
- 2027-01-01: whose money it is, read again for the stake of today: still mixed (#6921).
- 2027-01-01: confirmed; today's stake matched to its deposits by validator (#7039).
