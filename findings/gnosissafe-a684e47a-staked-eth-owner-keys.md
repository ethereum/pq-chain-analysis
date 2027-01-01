---
id: gnosissafe-a684e47a-staked-eth-owner-keys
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
  address: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa684e47a0906f320960fa0487ace021535ad0e54#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 67618038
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
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "getOwners()(address[])"
  is: ["0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992", "0x7770cb1b696ac08c610b32c42682a750bf0fb668", "0xa46680f63b905ddc4a5fc3038584328a04623314"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x7770cb1b696ac08c610b32c42682a750bf0fb668"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa46680f63b905ddc4a5fc3038584328a04623314"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "nonce()(uint256)"
  is: 1461
  says: "it has run 1,461 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005bdbf5f0fd54bc9e7025da528d0e92a3f62ee992000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005bdbf5f0fd54bc9e7025da528d0e92a3f62ee992000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a684e47a.tsv"
  says: "its 22 validators with 44,105 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a684e47a0906f320960fa0487ace021535ad0e5400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f5008449767666f17dbe3c2c390aea7c5fa590a6b7a93cffc6cee1d644d9cb71780691dcae6e91e4d3e5f5c08678a800e45ea5450300f0a48076ee22550274631cb3753b80fa8f9a11a7f770dc284601d70eb1c5775eb23dcda32f1bcaf9f5c85842d3ccb4c764513d8c0f7791c13725a334d78dbeea98b58940e3c6df1a6184f91b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa684e47a0906f320960fa0487ace021535ad0e54":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa684e47a0906f320960fa0487ace021535ad0e54ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a684e47a0906f320960fa0487ace021535ad0e5400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f5008449767666f17dbe3c2c390aea7c5fa590a6b7a93cffc6cee1d644d9cb71780691dcae6e91e4d3e5f5c08678a800e45ea5450300f0a48076ee22550274631cb3753b80fa8f9a11a7f770dc284601d70eb1c5775eb23dcda32f1bcaf9f5c85842d3ccb4c764513d8c0f7791c13725a334d78dbeea98b58940e3c6df1a6184f91b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a684e47a0906f320960fa0487ace021535ad0e5400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5008449767666f17dbe3c2c390aea7c5fa590a6b7a93cffc6cee1d644d9cb71780691dcae6e91e4d3e5f5c08678a800e45ea5450300f0a48076ee22550274631c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa684e47a0906f320960fa0487ace021535ad0e54":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a684e47a0906f320960fa0487ace021535ad0e540000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000008284b93c5e81700235f85bb39a14a98092fe3a58527cd2309f70c04d1dc7cf464e499c1e0ca7dc66d0bd8a1068e922dc3c5f7bf738bca1d915650282cb4d9011251b965bc1d2faf0d755e9c1494b8e94f497f6a162ee89d90d2f1353526ff3b7e71570e32cd0a4a6dccb86d6816496b29eb95a211eb5b2b1058888f9b6ebc194fa9f1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa684e47a0906f320960fa0487ace021535ad0e54":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa684e47a0906f320960fa0487ace021535ad0e54ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a684e47a0906f320960fa0487ace021535ad0e540000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ae3cebd319adc47baef3618516665d24b98f9999a72dfe619007c4876214e9780be7ab3e0510ffa66dee0b605ad2434b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004184b93c5e81700235f85bb39a14a98092fe3a58527cd2309f70c04d1dc7cf464e499c1e0ca7dc66d0bd8a1068e922dc3c5f7bf738bca1d915650282cb4d9011251b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa684e47a0906f320960fa0487ace021535ad0e54":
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
  args: ["0xa684e47a0906f320960fa0487ace021535ad0e54"]
  is: 1743253593194867826945
  says: "the Safe holds 1,743 ETH"
  for: [what, notes]
- id: same-owners
  call: "0x669d422a75fe617723b391242ca6fe8e06c29d2d"
  fn: "getOwners()(address[])"
  is: ["0x7770cb1b696ac08c610b32c42682a750bf0fb668", "0x5bdbf5f0fd54bc9e7025da528d0e92a3f62ee992", "0xa46680f63b905ddc4a5fc3038584328a04623314"]
  says: "another Safe has the same owners"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 47,031 ETH from five accounts"
  for: [notes]
- id: other-stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/669d422a.tsv"
  says: "the other Safe's 15 validators with 30,544 ETH, which makes 74,649 ETH for the two"
  for: [what, notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: sole-owner
  call: "0xa684e47a0906f320960fa0487ace021535ad0e54"
  fn: "getOwners()(address[])"
  is: ["0xbd3a980ad6b668c3c088defab9cbed8e1aae5f7e"]
  at: 17556911
  says: "when the first stake was paid, the Safe had one owner, 0xbd3a980a"
  for: [whose, notes]
- id: owner-had
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbd3a980ad6b668c3c088defab9cbed8e1aae5f7e"]
  is: "6459278372308101304720"
  at: 17514338
  says: "that owner held 6,459 ETH before his first deposit"
  for: [whose, notes]
- id: owner-staked
  tx: "0xb6b10e6d6cd457440f640e9b2d5c6220d1cf42ed35968afc4cbdad227bcfe823"
  to: "0xfa5f9eaa65ffb2a75de092eb7f3fc84fc86b5b18"
  ok: true
  says: "he paid 3,200 ETH of stake from it"
  for: [whose, notes]
- id: owner-staked-2
  tx: "0xd03cb5f5134be41f4f25b3a79a51823be784728e56d1ffe15ce42b68d180b21b"
  to: "0xfa5f9eaa65ffb2a75de092eb7f3fc84fc86b5b18"
  ok: true
  says: "and 3,200 ETH more; 1,327 ETH had come to him from 0xa8e80231 minutes before"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe needs two of its three plain ECDSA owners, with no module and no guard; its 22 validators hold 44,105 ETH and two test keys in the owners' places order exit and merge while one key fewer is refused; it holds 1,743 ETH and shares its owners with 669d422a, 74,649 ETH in all. whose mixed: the Safe's sole owner when the first stake was paid, 0xbd3a980a, held 6,459 ETH before its deposits and paid 3,200 ETH and 3,200 ETH of the stake (1,327 ETH of the second from 0xa8e80231 minutes before), about 9% of the 48,016 ETH deposited."
  claims: "a1b6dc4d903e88ee5337ac2fd3f4bfc59c9db641e713b56930993bb23ce9d195"
related: [gnosissafe-669d422a-staked-eth-owner-keys]
---

## What happens

This Safe is the withdrawal address of validators with 44,105 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators over weeks. It also holds $2.7 million itself. The same owners have one more such Safe: 74,649 ETH in all.

## Evidence

- [This Safe](https://etherscan.io/address/0xa684e47a0906f320960fa0487ace021535ad0e54) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a684e47a.tsv) lists its 22 validators with 44,105 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 44,105.02 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $2,672,607 at the block (1,743 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0xa8e80231, never an owner, 17,248 ETH; the Safe itself 13,360 ETH; 0xdbe3c041, never an owner, 8,992 ETH; 0xbd3a980a, the only owner then, not one today, 5,792 ETH; 0xa46680f6, an owner, 2,624 ETH.
- Whose money: partly the owners'. 0xbd3a980a held 6,459 ETH before his first deposit and got 1,327 ETH from 0xa8e80231 during them. So about 4,460 ETH, 9% of the 48,016 ETH deposited, was an owner's (sole-owner, owner-had). The owners have taken out 1,745 ETH. Nothing shows whose the ETH of 0xa8e80231 and 0xdbe3c041 is.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.
- Safes with the same three owners and the same number of approvals: 0x669d422a.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 66,231 ETH, because the source repeats rows (#7049).
- 2026-12-31: the other Safe's stake has its own record (#209).
- 2027-01-01: `whose` set to mixed: a payer had been read as no owner, and it was the Safe's only owner when it paid (#7054).
