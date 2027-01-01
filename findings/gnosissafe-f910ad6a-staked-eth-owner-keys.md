---
id: gnosissafe-f910ad6a-staked-eth-owner-keys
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
  address: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1425574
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
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  fn: "getOwners()(address[])"
  is: ["0x68586754a52757e90d058f01f269b19285b2b10e", "0xaa95cf36405b40d1e0454d913226d8f54a6f1cf1", "0xd6c03f8802e595d2eb00e66a37b525255f76b809", "0xc9601f810f2c879763b0a5793a8a4a1d76dbeb82", "0xfe9940917dc5e1c5b294597a5333a3c65fe8ca70", "0xef602dd955d5b709716b26450415a7b05eb55e3c"]
  says: "its six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x68586754a52757e90d058f01f269b19285b2b10e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xaa95cf36405b40d1e0454d913226d8f54a6f1cf1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xd6c03f8802e595d2eb00e66a37b525255f76b809"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xc9601f810f2c879763b0a5793a8a4a1d76dbeb82"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xfe9940917dc5e1c5b294597a5333a3c65fe8ca70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xef602dd955d5b709716b26450415a7b05eb55e3c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  fn: "nonce()(uint256)"
  is: 32
  says: "it has run 32 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000068586754a52757e90d058f01f269b19285b2b10e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000068586754a52757e90d058f01f269b19285b2b10e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f910ad6a.tsv"
  says: "its 1 validator with 930 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f910ad6a63c8e38c8d8ef67fae25e636f9b0543a00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b66100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c338a9516345a508fca3907aba86243b7e5df97bdf7b6820d8804a763739b6d10d4a4b68112699bf93880bd6a48a6b4e6ff8deb58ac66e3af9df9bdb72313863481b834f26e99438a306e71c729e52d6c96c69e388c1977625a8e6a27839ed97185f0634b2b26dbb9a107a108cd3c55419f6b04572b143b9653422c56afc01f5d9ce1ba0ecf6d9b7bb06a2183d8824c0c8ae2c6352567c26cad9fc96d5139f6d25bbc74108883330ba186de820744040d15b3d0f66dc2ad004505c46ab8ada540289b21c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a8b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b66100000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f910ad6a63c8e38c8d8ef67fae25e636f9b0543a00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b66100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c338a9516345a508fca3907aba86243b7e5df97bdf7b6820d8804a763739b6d10d4a4b68112699bf93880bd6a48a6b4e6ff8deb58ac66e3af9df9bdb72313863481b834f26e99438a306e71c729e52d6c96c69e388c1977625a8e6a27839ed97185f0634b2b26dbb9a107a108cd3c55419f6b04572b143b9653422c56afc01f5d9ce1ba0ecf6d9b7bb06a2183d8824c0c8ae2c6352567c26cad9fc96d5139f6d25bbc74108883330ba186de820744040d15b3d0f66dc2ad004505c46ab8ada540289b21c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f910ad6a63c8e38c8d8ef67fae25e636f9b0543a00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b661000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008238a9516345a508fca3907aba86243b7e5df97bdf7b6820d8804a763739b6d10d4a4b68112699bf93880bd6a48a6b4e6ff8deb58ac66e3af9df9bdb72313863481b834f26e99438a306e71c729e52d6c96c69e388c1977625a8e6a27839ed97185f0634b2b26dbb9a107a108cd3c55419f6b04572b143b9653422c56afc01f5d9ce1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f910ad6a63c8e38c8d8ef67fae25e636f9b0543a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b6610958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3f50d8ef5faf39d29c13b43714366bd939140c4b32461f7be89f957034262427024d0911bab684aec0a5d07e1ed0301ca844f667cd49412e7cecb3f875571ed9b1ba9827e2b1681c1a66a294818f41bdb51ded2b813f3d60e53b9b9019222ae5a5d16d2524eb945b961ae01c4a8fa2d97f0063274b550131bc28e58dd862167f68b1b6105e93dc5aa89839410287083a9499167474b73870cfbebe53bcb41629d1ed962c7c95abb9976e9031569c3a65660ec15777f4a8b09149c460266e7512c26b41c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a8b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b6610958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f910ad6a63c8e38c8d8ef67fae25e636f9b0543a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608b8cb73f8e171aaf9b2ac13e69f05003070cc922051e1bde5aecf0b6a766f1dc7fb1f920867efba1f8c55855c34b6610958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082f50d8ef5faf39d29c13b43714366bd939140c4b32461f7be89f957034262427024d0911bab684aec0a5d07e1ed0301ca844f667cd49412e7cecb3f875571ed9b1ba9827e2b1681c1a66a294818f41bdb51ded2b813f3d60e53b9b9019222ae5a5d16d2524eb945b961ae01c4a8fa2d97f0063274b550131bc28e58dd862167f68b1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a":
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
  args: ["0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a"]
  is: 1603025097435573399
  says: "the Safe holds 1.6 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 224 ETH from one account"
  for: [whose, notes]
- id: other-deposit-1
  tx: "0x009bbf0e047faccce5b2e4902bb4f9fc33bea31f841c3dbea4d1b7b6c1c647e7"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0x92d7737e sent 32 ETH to the deposit contract"
  for: [whose, notes]
- id: other-deposit-2
  tx: "0x5c212df6edb3feba1fcbb08b74922c5d44a2857c791babde668111ac8aee1d13"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0x6a64f3c0 sent 32 ETH to the deposit contract"
  for: [whose, notes]
- id: other-deposit-3
  tx: "0xe0e2fda093ad7ea13df0d58e61bda5abe7a18ea711c556da8110ab507e19548d"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0xfe32fbf3 sent 32 ETH to the deposit contract"
  for: [whose, notes]
- id: other-deposit-4
  tx: "0x42cc24301c2aa819db89825da3c7bd01b8bc4045558481eb63a6dd4413b15979"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "0xf65ed197 sent 32 ETH to the deposit contract"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the 3-of-6 ECDSA owners can order exit or merge, and whose is mixed: 316.9 ETH from owner 0x68586754 and 576 ETH from non-owner deposit accounts."
  claims: "20a791fddb9f9c01589ab392709c43b69487790d18d8ce919aaf2cf680dd9d4e"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 930 ETH staked. It obeys three of its six ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $2,458 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xf910ad6a63c8e38c8d8ef67fae25e636f9b0543a) needs three of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f910ad6a.tsv) lists its 1 validator with 930 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 929.86 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $2,458 at the block (1.6 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owner 0x68586754 224 ETH naming the Safe (blocks 17,529,440–17,558,360) and 92.9 ETH in top-ups (blocks 22,506,567–22,555,138); accounts that are not owners paid 576 ETH in earlier deposits to validators whose credentials now point at this Safe: 0x6a64f3c0 224 ETH, 0xfe32fbf3 224 ETH, 0xf65ed197 96 ETH, 0x92d7737e 32 ETH. The deposits total 892.9 ETH.
- Whose money: `mixed`. Owners' part 316.9 of 892.9 ETH: owner 0x68586754's payments; 160.1 ETH of the 224 came from the exchange account 0xa9d1e08c just before (blocks 17,525,207–17,525,227), and the Safe got 30.8 ETH from the same account before the top-ups. Accounts that are not owners paid 576 ETH (64.5%). Read to block 26,738,500.
- The module is Safe's AllowanceModule, through which named accounts spend limits that the owners set. It sends ETH without data or a token transfer, and an exit or a merge needs data, so it can't order one.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 384 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` read as `mixed` from the payers' sources (#7049).
