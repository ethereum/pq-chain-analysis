---
id: safe-ba1951df-staked-eth-owner-keys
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
  address: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 135353328
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  fn: "getOwners()(address[])"
  is: ["0x61b1cdc30fa964975d2263bc6451cce37d2d768a", "0x1786f1bb58d1d2181bd6c5e3be70506e93b0928a", "0x598e4d70b85cc4a6635c4ff98105bb995117589b", "0x49d79f054f3c9e63af3f16a898e6663084ef49f5", "0x5da98cb365633f3af071a0f35c25d6f585047662"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x61b1cdc30fa964975d2263bc6451cce37d2d768a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x1786f1bb58d1d2181bd6c5e3be70506e93b0928a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x598e4d70b85cc4a6635c4ff98105bb995117589b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x49d79f054f3c9e63af3f16a898e6663084ef49f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x5da98cb365633f3af071a0f35c25d6f585047662"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  fn: "nonce()(uint256)"
  is: 78
  says: "it has run 78 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000061b1cdc30fa964975d2263bc6451cce37d2d768a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000061b1cdc30fa964975d2263bc6451cce37d2d768a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ba1951df.tsv"
  says: "its 2,270 validators with 100,385 ETH; 88,287 ETH in 1,892 of them can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ba1951df0c0a52af23857c5ab48b4c43a57e7ed100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003887ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c335f7620b93cf3b2379bc53029aade3f9383b6d9573b6fffca4169eb7bb2474c80b7b7e4ce7b723598cac6dc1a1016f4a3a764661633170729d484c9ef26f2d191ba8a1af857eb9241364efa444a7d92a1b342ba609b7fc3a53621d91b9a3c21a287ed700ef78af2e2fd34ad9a6babfd63b5218beafbe72f0799fe5d73946be5c211c0704da883dc496038fd1dd78773c0e1761162672fa5c7d0dd7e47da44bd95c5f75b0b170c2a4843a2e8358d73512251c3a201a289297a72f59556e23d847141b1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed187ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c130000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ba1951df0c0a52af23857c5ab48b4c43a57e7ed100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003887ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c335f7620b93cf3b2379bc53029aade3f9383b6d9573b6fffca4169eb7bb2474c80b7b7e4ce7b723598cac6dc1a1016f4a3a764661633170729d484c9ef26f2d191ba8a1af857eb9241364efa444a7d92a1b342ba609b7fc3a53621d91b9a3c21a287ed700ef78af2e2fd34ad9a6babfd63b5218beafbe72f0799fe5d73946be5c211c0704da883dc496038fd1dd78773c0e1761162672fa5c7d0dd7e47da44bd95c5f75b0b170c2a4843a2e8358d73512251c3a201a289297a72f59556e23d847141b1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ba1951df0c0a52af23857c5ab48b4c43a57e7ed100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003887ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c1300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008235f7620b93cf3b2379bc53029aade3f9383b6d9573b6fffca4169eb7bb2474c80b7b7e4ce7b723598cac6dc1a1016f4a3a764661633170729d484c9ef26f2d191ba8a1af857eb9241364efa444a7d92a1b342ba609b7fc3a53621d91b9a3c21a287ed700ef78af2e2fd34ad9a6babfd63b5218beafbe72f0799fe5d73946be5c211c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ba1951df0c0a52af23857c5ab48b4c43a57e7ed10000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006087ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c13958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c37d147bc14bba53a49eab618678123d39572156273a919716d4d8fc9ce79bf6d11f9545f484b0774f09a84c4de21b29f240a971da619b5d455a255f8684ed34321cd12212b8e8c4a3f5e82cdc4af5ddb76e4a6ca65b464e2a80b2eee2089f444f94658c95c500e9fe4bb80b6e525bb4d15ef19f9459de0b7cd45e83aa68b423a19c1c76208839ee09b6c805e02049e197ee5cddf0e71fdad7cfcfa30fd31b1dc87f630a8228c8e70c7dc5c49d3b1575e88e5ddbe9600a239bdec8b558fed8c22ee23f1b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed187ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c13958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ba1951df0c0a52af23857c5ab48b4c43a57e7ed10000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006087ae11d607b9ceaa6416b6fbbfa16ed301b36a07dbda1fcd3093e3e875a3c20350fb0b5aa3a5f9fc6eb78b1c18c76c13958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000827d147bc14bba53a49eab618678123d39572156273a919716d4d8fc9ce79bf6d11f9545f484b0774f09a84c4de21b29f240a971da619b5d455a255f8684ed34321cd12212b8e8c4a3f5e82cdc4af5ddb76e4a6ca65b464e2a80b2eee2089f444f94658c95c500e9fe4bb80b6e525bb4d15ef19f9459de0b7cd45e83aa68b423a19c1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1":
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
  args: ["0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1"]
  is: 393460131749574780629
  says: "the Safe holds 393 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/deposits.tsv"
  says: "who sent the stake's deposits: 172,832 ETH from one account"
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
reviews: []
related: []
---

## What happens

This Safe is the withdrawal address of validators with 88,287 ETH that can still be ordered out. It obeys three of its five ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $603,219 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xba1951df0c0a52af23857c5ab48b4c43a57e7ed1) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ba1951df.tsv) lists its 2,270 validators with 100,385 ETH; 1,892 are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 88,286.52 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $603,219 at the block (393 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs up to two days more. An accepted request can't be taken back.
- Not counted: 12,099 ETH in 378 validators that already exit or can't take an order yet. What exits arrives in the Safe.
- Who paid the stake in: 0x4f80ce44 172,832 ETH, by the deposit contract's logs. It is no owner.
- The module is Safe's AllowanceModule, through which named accounts spend limits that the owners set. It sends ETH without data or a token transfer, and an exit or a merge needs data, so it can't order one.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever sent the deposits? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
