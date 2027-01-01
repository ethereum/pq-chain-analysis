---
id: safe-ecb5c1c1-staked-eth-owner-keys
format: 2
title: "Five forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Five forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecb5c1c159f3f799364dfcee5c58e846b3bc3264#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 8341284
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer that answers isValidSignature(bytes32,bytes), and the recovery key too."
evidence_level: executed
checks:
- id: name
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 37
  has: "contract Safe is"
  says: "the code behind the proxy is named Safe"
  for: [name]
- id: exec
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 147
  has: "checkSignatures(msg.sender, txHash, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 180
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 336
  has: "currentOwner = ecrecover(dataHash, uint8(v), r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 338
  has: "if (currentOwner <= lastOwner || owners[currentOwner] == address(0) || currentOwner == SENTINEL_OWNERS)"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 270
  has: "if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError(\"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes32,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 90
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/common/SelfAuthorized.sol"
  line: 12
  has: "if (msg.sender != address(this)) revertWithError(\"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  fn: "getOwners()(address[])"
  is: ["0x6b6fa3e89f9d56517dec0ecec832b4073c4d512b", "0x25dcc831a4d7c0972f719f029668fc4d03d9c837", "0x1235c5f9fd1b2a583f1ca38eebfb41e77605f680", "0xd54598e5885e075aa1275bf4fd3c4eab7e8a65b4", "0xab3ac5963248b8b4ea8cc697baf234a6b7b3aa75", "0xdc0aeb6817b70e9f6e583230fcb832d075b74969"]
  says: "its six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x6b6fa3e89f9d56517dec0ecec832b4073c4d512b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x25dcc831a4d7c0972f719f029668fc4d03d9c837"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x1235c5f9fd1b2a583f1ca38eebfb41e77605f680"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xd54598e5885e075aa1275bf4fd3c4eab7e8a65b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xab3ac5963248b8b4ea8cc697baf234a6b7b3aa75"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xdc0aeb6817b70e9f6e583230fcb832d075b74969"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  fn: "nonce()(uint256)"
  is: 57
  says: "it has run 57 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x6aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b6fa3e89f9d56517dec0ecec832b4073c4d512b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b6fa3e89f9d56517dec0ecec832b4073c4d512b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  has: "1626ba7e"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes32,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ecb5c1c1.tsv"
  says: "its 170 validators with 5,441 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecb5c1c159f3f799364dfcee5c58e846b3bc326400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003884e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001451014b40f7a09ec8ec0e697e5764b507b3f026672922d031f78aadf5d29b651763dfa40297a26849c463c73a37238a89e3cb2acdac3d7b9fe712f536d58c91bdb1b2db1403ba4da7851b0583415decfd02b302a7a3f436e3ee1514f5bc22e88b7684f487262b36c385d7814b1385a02825b2a02c865ac85621eb457737ec77a446e1c8860fe568578c1cee5b2b0a116aa6940bc1c9835dd2fe64bd819a10b2ca55d132279fc7d718c0af4b79cf8078f923b7058edf2b02ab15aa6d0fe8d2477fd6ccc1cdd5d5a04aeb797fd876c1c4906bcae3fc1d319d07ea30e0d5e980055a2dd29216a30b5e2ff2b571d7edb5431fb13bc821b958a74371412ae46bf61f44530735b1c4b06bcd273bf9884166adeea27f992a4c110e77bf84cb312695dfe86c6e4dd562ceecc525c4d9d5e5408c30bb91ab6a209a829dde27f66fd62fcc642e87dc4861b000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xecb5c1c159f3f799364dfcee5c58e846b3bc326484e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf000000000000000000"
  says: "with five test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecb5c1c159f3f799364dfcee5c58e846b3bc326400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003884e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001451014b40f7a09ec8ec0e697e5764b507b3f026672922d031f78aadf5d29b651763dfa40297a26849c463c73a37238a89e3cb2acdac3d7b9fe712f536d58c91bdb1b2db1403ba4da7851b0583415decfd02b302a7a3f436e3ee1514f5bc22e88b7684f487262b36c385d7814b1385a02825b2a02c865ac85621eb457737ec77a446e1c8860fe568578c1cee5b2b0a116aa6940bc1c9835dd2fe64bd819a10b2ca55d132279fc7d718c0af4b79cf8078f923b7058edf2b02ab15aa6d0fe8d2477fd6ccc1cdd5d5a04aeb797fd876c1c4906bcae3fc1d319d07ea30e0d5e980055a2dd29216a30b5e2ff2b571d7edb5431fb13bc821b958a74371412ae46bf61f44530735b1c4b06bcd273bf9884166adeea27f992a4c110e77bf84cb312695dfe86c6e4dd562ceecc525c4d9d5e5408c30bb91ab6a209a829dde27f66fd62fcc642e87dc4861b000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecb5c1c159f3f799364dfcee5c58e846b3bc326400000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003884e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041014b40f7a09ec8ec0e697e5764b507b3f026672922d031f78aadf5d29b651763dfa40297a26849c463c73a37238a89e3cb2acdac3d7b9fe712f536d58c91bdb1b2db1403ba4da7851b0583415decfd02b302a7a3f436e3ee1514f5bc22e88b7684f487262b36c385d7814b1385a02825b2a02c865ac85621eb457737ec77a446e1c8860fe568578c1cee5b2b0a116aa6940bc1c9835dd2fe64bd819a10b2ca55d132279fc7d718c0af4b79cf8078f923b7058edf2b02ab15aa6d0fe8d2477fd6ccc1cdd5d5a04aeb797fd876c1c4906bcae3fc1d319d07ea30e0d5e980055a2dd29216a30b5e2ff2b571d7edb5431fb13bc821b958a74371412ae46bf61f44530735b1c00000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecb5c1c159f3f799364dfcee5c58e846b3bc32640000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006084e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf00958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000145f6e5e0bf5e32ffca67635661add9c9a4cb88ee4621bc1ae7c2fba3de8995977b0b278d3dcfccc1c9c15d5ab3525a6393dd2895e83f902492fbe090940513dc601cb6ca7c68646020eb7770cd07df4aa37501a19158feee455e3ef506376150f3870ff7095e27ccb153e9d5e80ed820791c57e750034dfbf1e1fff3136356612b9d1b8213ae8f7ce6f8def747ecd5a9f4f81874560d0c0c13cb7227920aa15110946d24594183aa3a940beab3ad23ee9bf87f708f3eb5d4629890f948278cd46745e31cde149dccd1184f01f5347c30d21a0ecc9d19a2960fde0075ad656dd91d589c494ec0242d0659216b19b3d90db5b7debd91a78f56db0d01c3c7bb304c77a9e42b1b18f2672c530aaf3cfc9a15c98e8a44a07d62c87ed744abc6054f9531ebfe665b03f237ebbc24299553f2ed72e3a3c588ec44bb68425ad51d809a518381ceb0a91c000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xecb5c1c159f3f799364dfcee5c58e846b3bc326484e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf00958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with five test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecb5c1c159f3f799364dfcee5c58e846b3bc32640000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006084e75a11d960a8e677ba318c4782662203a3fd3d3bafc70319b8e0362c9ce0b4ae8408357427248990cf0eec0085bf00958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000104f6e5e0bf5e32ffca67635661add9c9a4cb88ee4621bc1ae7c2fba3de8995977b0b278d3dcfccc1c9c15d5ab3525a6393dd2895e83f902492fbe090940513dc601cb6ca7c68646020eb7770cd07df4aa37501a19158feee455e3ef506376150f3870ff7095e27ccb153e9d5e80ed820791c57e750034dfbf1e1fff3136356612b9d1b8213ae8f7ce6f8def747ecd5a9f4f81874560d0c0c13cb7227920aa15110946d24594183aa3a940beab3ad23ee9bf87f708f3eb5d4629890f948278cd46745e31cde149dccd1184f01f5347c30d21a0ecc9d19a2960fde0075ad656dd91d589c494ec0242d0659216b19b3d90db5b7debd91a78f56db0d01c3c7bb304c77a9e42b1b00000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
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
  args: ["0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"]
  is: 29938658715753654538
  says: "the Safe holds 29.9 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 11,136 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: owner-then
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  fn: "isOwner(address)(bool)"
  args: ["0xb9734a506c42017c9ecfdf82d58bac12070a0caf"]
  at: 20951891
  is: true
  says: "0xb9734a50 was still an owner at its last deposit"
  for: [whose, notes]
- id: service-7c195d98
  nonce: "0x7c195d981abfdc3ddecd2ca0fed0958430488e34"
  min: 793000
  says: "the payer has sent more than 793,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-b9734a50-7c195d98
  tx: "0x41992a44cc578af06b9eacdb6fb4a50d5c03be496a97060e1fbe1bdb7ceb8c43"
  to: "0xb9734a506c42017c9ecfdf82d58bac12070a0caf"
  ok: true
  says: "the largest of its payouts to the owner's own account: 2,688 ETH, block 18,123,281"
  for: [whose, notes]
- id: service-a9d1e08c
  source: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  file: src/HotWallet.sol
  line: 9
  has: "contract HotWallet"
  says: "the payer is an exchange-type hot wallet, by its verified name"
  for: [whose, notes]
- id: paid-b9734a50-a9d1e08c
  tx: "0x4cf7a0d673acdc1fb9a05a79003162e402df4a1e5e1e80a58cb87aa8474785d9"
  ok: true
  says: "the largest of its payouts to the owner's own account: 960 ETH, block 17,974,684"
  for: [whose, notes]
- id: service-b5d85cbf
  nonce: "0xb5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511"
  min: 12135000
  says: "the payer has sent more than 12,135,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-b9734a50-b5d85cbf
  tx: "0xf4b8dfc720415a69c3a90c7f5e2191ebc49fcb4cdefcd9dccfe1feb378f261b3"
  to: "0xb9734a506c42017c9ecfdf82d58bac12070a0caf"
  ok: true
  says: "the largest of its payouts to the owner's own account: 544 ETH, block 17,994,942"
  for: [whose, notes]
- id: service-267be1c1
  nonce: "0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0"
  min: 5231000
  says: "the payer has sent more than 5,231,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-b9734a50-267be1c1
  tx: "0x56b2b6d23e78ed421af7fff50fb39145f5f1feba865f75b52238a229e664c720"
  to: "0xb9734a506c42017c9ecfdf82d58bac12070a0caf"
  ok: true
  says: "the largest of its payouts to the owner's own account: 16 ETH, block 19,859,164"
  for: [whose, notes]
- id: recovery-key
  call: "0x6aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0x44648841cd7f273b98011fb723ca8e11f5c058fa"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0x6aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "they run after 56 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0x6aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"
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
  call: "0x6aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"
  fn: "owner()(address)"
  is: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006aec23bc2d31b0301a884afb1f49bf2e4bffe6f9"
  from: "0xecb5c1c159f3f799364dfcee5c58e846b3bc3264"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0x44648841cd7f273b98011fb723ca8e11f5c058fa"
  is: 0
  says: "the recovery key has sent 0 transactions"
  for: [what, notes]
- id: paid-safe-a9d1e08c
  tx: "0x239cb800581cc4a345f999ba3b96009d769f642275738f2410f376bfeac0d766"
  ok: true
  says: "the same exchange account pays 87.73 ETH straight into the Safe"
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
  note: "tools/verify_card.py, another model, from --prepare: All 47 checks re-ran ok: all 170 validators are the Safe's own deposits of ETH that had come back; 88 ETH from Coinbase names no owner."
  claims: "0115a95a1e56ee5704eb0bb414930f95b1e312bed4c6b7d292d218d3fc9a58db"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 5,441 ETH staked. It obeys five of its six ECDSA keys. Whoever derives five merges it away over weeks. It also holds $45,899. A recovery key could do it alone after 56 days unless the owners skip the order, but it has never signed.

## Evidence

- [This Safe](https://etherscan.io/address/0xecb5c1c159f3f799364dfcee5c58e846b3bc3264) needs five of its six owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ecb5c1c1.tsv) lists its 170 validators with 5,441 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, five test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 5,440.75 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $45,899 at the block (29.9 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: the Safe itself 6,112 ETH; 0xb9734a50, not an owner, 5,024 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: nearly all an owner's. `0xb9734a50`, an owner until after it paid, withdrew 5,024 ETH from four services to its own account and staked it. The Safe's part is that stake coming back: 157 exits brought 5,024 ETH. Coinbase's account paid 88 ETH straight into the Safe, which names no owner: 1.4% of what the Safe staked itself. Read for the stake, not for what the Safe holds.
- The module 0x6aec23bc is a Zodiac Delay: a recovery key, 0x44648841, may queue any order, which runs after 56 days. The owners can stop it by skipping the order, if they notice in time. That key hadn't sent a transaction at the block, so its public key isn't known on chain. One transaction from it would change that.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 12,640 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
