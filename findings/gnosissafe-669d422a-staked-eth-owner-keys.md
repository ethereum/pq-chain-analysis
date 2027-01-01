---
id: gnosissafe-669d422a-staked-eth-owner-keys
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
  address: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x669d422a75fe617723b391242ca6fe8e06c29d2d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 46827553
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
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "getOwners()(address[])"
  is: ["0x7770cb1b696ac08c610b32c42682a750bf0fb668", "0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992", "0xa46680f63b905ddc4a5fc3038584328a04623314"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x7770cb1b696ac08c610b32c42682a750bf0fb668"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa46680f63b905ddc4a5fc3038584328a04623314"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "nonce()(uint256)"
  is: 555
  says: "it has run 555 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007770cb1b696ac08c610b32c42682a750bf0fb668000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007770cb1b696ac08c610b32c42682a750bf0fb668000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/669d422a.tsv"
  says: "its 15 validators with 30,544 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000669d422a75fe617723b391242ca6fe8e06c29d2d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b52d472953dd193b9da151c238c7917324f28d0e152ecbdf04d56896d18a2adf4a46f75ed6255e04118086655ac03aff98233756f1e47c6377b1501c4ae1761e1c3e3dc07233922d219552680e8ba9f4558fb68ef2402d8df5d74d776ca6d55d5322e31b7e2cec419be23ce598a3df44aa2be7581b3b12f64e6370bd846f3e98ae1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x669d422a75fe617723b391242ca6fe8e06c29d2d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x669d422a75fe617723b391242ca6fe8e06c29d2d800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e00000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000669d422a75fe617723b391242ca6fe8e06c29d2d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b52d472953dd193b9da151c238c7917324f28d0e152ecbdf04d56896d18a2adf4a46f75ed6255e04118086655ac03aff98233756f1e47c6377b1501c4ae1761e1c3e3dc07233922d219552680e8ba9f4558fb68ef2402d8df5d74d776ca6d55d5322e31b7e2cec419be23ce598a3df44aa2be7581b3b12f64e6370bd846f3e98ae1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000669d422a75fe617723b391242ca6fe8e06c29d2d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b52d472953dd193b9da151c238c7917324f28d0e152ecbdf04d56896d18a2adf4a46f75ed6255e04118086655ac03aff98233756f1e47c6377b1501c4ae1761e1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x669d422a75fe617723b391242ca6fe8e06c29d2d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000669d422a75fe617723b391242ca6fe8e06c29d2d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082e830c2d190ffb572fac43f782b6413cb5dbf60c17d47f0db67decd87d2c903fa5e06da232583ea9d04c0744df99e9c7ef646f3fb5acde97c5aaffe53a0f8d6131c12dd92ddbfd9253e9885ad4f3d042a9ab272fb2c31c9bcc2ad72a4139cda821a670ac825047c2e8a5ce923d0e57a1b56293e031884640fa3583c1ab7283df4101b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x669d422a75fe617723b391242ca6fe8e06c29d2d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x669d422a75fe617723b391242ca6fe8e06c29d2d800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000669d422a75fe617723b391242ca6fe8e06c29d2d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060800a86f569c96d4a0b2bb63fada7a1f0a69e5d0c064fa20bcaf5b3ec4c551bdc73b55fdc263f2808857ce197f8c889e0958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041e830c2d190ffb572fac43f782b6413cb5dbf60c17d47f0db67decd87d2c903fa5e06da232583ea9d04c0744df99e9c7ef646f3fb5acde97c5aaffe53a0f8d6131c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x669d422a75fe617723b391242ca6fe8e06c29d2d":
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
  args: ["0x669d422a75fe617723b391242ca6fe8e06c29d2d"]
  is: 282182806021026454429
  says: "the Safe holds 282 ETH"
  for: [what, notes]
- id: same-owners
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "getOwners()(address[])"
  is: ["0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992", "0x7770cb1b696ac08c610b32c42682a750bf0fb668", "0xa46680f63b905ddc4a5fc3038584328a04623314"]
  says: "another Safe has the same owners"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 25,316 ETH from two accounts"
  for: [notes]
- id: other-stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a684e47a.tsv"
  says: "the other Safe's 22 validators with 44,105 ETH, which makes 74,649 ETH for the two"
  for: [what, notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: owners-then
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "getOwners()(address[])"
  is: ["0x7770cb1b696ac08c610b32c42682a750bf0fb668", "0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992", "0xa46680f63b905ddc4a5fc3038584328a04623314"]
  at: 22767071
  says: "the Safe's owners when two of them paid in"
  for: [whose, notes]
- id: owner-paid-1
  tx: "0xabf6b14d5f3398624162657e41069b73fd88521a3cd1c4b2957908cac896420d"
  to: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  ok: true
  says: "owner 0xa46680f6 pays in 445 ETH"
  for: [whose, notes]
- id: owner-paid-2
  tx: "0x8b3ea84b00d4f56be61ef53bead5b60ab332a7d0503ac2b4102da1e50b3d21a0"
  to: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  ok: true
  says: "owner 0x7770cb1b pays in 432.4 ETH"
  for: [whose, notes]
- id: safe-staked
  tx: "0xc9b24ccaba99c73fffe6f4a2b1190365c6cd86916f38dd439b54bc925e552acc"
  to: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  ok: true
  says: "the Safe stakes 3,270 ETH about 600 blocks later"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe needs two of its three plain ECDSA owners, with no module and no guard; its 15 validators hold 30,544 ETH and two test keys order exit and merge while one key fewer is refused; it holds 282 ETH and shares its owners with a684e47a, 74,649 ETH in all. whose mixed: owners 0xa46680f6 and 0x7770cb1b paid in 445 ETH and 432.4 ETH just before the Safe staked 3,270 ETH, and the owners' 877 ETH is about 1.9% of the stake under the strictest accounting."
  claims: "d51c987717ff70dcd43be309b765fefb49d1cb615c85e26f7b5182814aad59fc"
related: [gnosissafe-a684e47a-staked-eth-owner-keys]
---

## What happens

This Safe is the withdrawal address of validators with 30,544 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators over weeks. It also holds $432,619 itself. The same owners have one more such Safe: 74,649 ETH in all.

## Evidence

- [This Safe](https://etherscan.io/address/0x669d422a75fe617723b391242ca6fe8e06c29d2d) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/669d422a.tsv) lists its 15 validators with 30,544 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 30,544.07 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $432,619 at the block (282 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): the Safe itself 17,050 ETH; 0x84712cc9, never an owner, 12,800 ETH.
- Whose money: partly the owners'. Two owners paid in 877 ETH just before the Safe staked 3,270 ETH (owners-then, owner-paid-1, owner-paid-2, safe-staked). That is 3% of the 29,850 ETH deposited. They have taken out 734 ETH. Safe 0xa684e47a, which has the same owners, paid in 4,468 ETH, partly the owners' too. The rest came from 0x84712cc9, and nothing shows whose that is.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.
- Safes with the same three owners and the same number of approvals: 0xa684e47a.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2026-12-31: the other Safe's stake has its own record (#209).
- 2027-01-01: `whose` set to mixed: two owners paid in just before the Safe staked (#7054).
