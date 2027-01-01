---
id: gnosissafe-dfce3cb1-staked-eth-owner-keys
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
  address: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdfce3cb1cbd896b96578005e14adb81ec26df923#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2698730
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
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  fn: "getOwners()(address[])"
  is: ["0xd116b066b8b647e9245d0d1f6ab6648ba03d118a", "0x4f10987aa7647bc059886fbd0d363dc4eee33866", "0x90ac5b380bcd166408f2e067dd95ce595b48c54d", "0x61a368b599d55df7fb5fb76d450be65640d645f3", "0x9ecd18b3b017ded68014815ed0ace9300253e144"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xd116b066b8b647e9245d0d1f6ab6648ba03d118a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x4f10987aa7647bc059886fbd0d363dc4eee33866"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x90ac5b380bcd166408f2e067dd95ce595b48c54d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x61a368b599d55df7fb5fb76d450be65640d645f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x9ecd18b3b017ded68014815ed0ace9300253e144"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  fn: "nonce()(uint256)"
  is: 67
  says: "it has run 67 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d116b066b8b647e9245d0d1f6ab6648ba03d118a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d116b066b8b647e9245d0d1f6ab6648ba03d118a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/dfce3cb1.tsv"
  says: "its 55 validators with 1,760 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dfce3cb1cbd896b96578005e14adb81ec26df92300000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e585890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36c061dbf17a75ba40c02c77d23864787006fc3ddca30d9dd02795ed102a6106369e4e0e51f9b2c4c890f480badfa9d921795fe2b7810a49a4cea90b1a7f351ad1cdbd8abf3b5e41ca0d2e4fa522e3c900e2f72ed89c5c1a9f642cefd6f0a22c82a6ff480619385f2d9dc145e3dfb5106d0a4e567110d5ede459dac7b17fdd1c47a1c1dac265be38a48414f462874d413c1514163f6a768a94f093016e0ecbf95bc173630fc116032986674f3b02cfec6eaf7038bc6f460edb4b06fe2abb3122843991c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdfce3cb1cbd896b96578005e14adb81ec26df923":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xdfce3cb1cbd896b96578005e14adb81ec26df923b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e585890000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dfce3cb1cbd896b96578005e14adb81ec26df92300000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e585890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36c061dbf17a75ba40c02c77d23864787006fc3ddca30d9dd02795ed102a6106369e4e0e51f9b2c4c890f480badfa9d921795fe2b7810a49a4cea90b1a7f351ad1cdbd8abf3b5e41ca0d2e4fa522e3c900e2f72ed89c5c1a9f642cefd6f0a22c82a6ff480619385f2d9dc145e3dfb5106d0a4e567110d5ede459dac7b17fdd1c47a1c1dac265be38a48414f462874d413c1514163f6a768a94f093016e0ecbf95bc173630fc116032986674f3b02cfec6eaf7038bc6f460edb4b06fe2abb3122843991c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dfce3cb1cbd896b96578005e14adb81ec26df92300000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e585890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826c061dbf17a75ba40c02c77d23864787006fc3ddca30d9dd02795ed102a6106369e4e0e51f9b2c4c890f480badfa9d921795fe2b7810a49a4cea90b1a7f351ad1cdbd8abf3b5e41ca0d2e4fa522e3c900e2f72ed89c5c1a9f642cefd6f0a22c82a6ff480619385f2d9dc145e3dfb5106d0a4e567110d5ede459dac7b17fdd1c47a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdfce3cb1cbd896b96578005e14adb81ec26df923":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dfce3cb1cbd896b96578005e14adb81ec26df9230000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e58589958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c301c6433f103d181092d181766bc5bc1a98a07e368e246d41ac1a6ddd9b5639a8627f06346311ca15fe627046a5c73acfb7deb20174a65862ffeb3e3719c604b91b8bfcf62a14d9a6af2a43e93e3a8bd978f0cc8c7a0860dc4bc50babae8d1a3f1b7f2f1c2df6e9e295110463b5600c2e1a131bce694d0f151171faec289abe7e691bde4c2c5c3c04bb0271b0e7945fd6f1d6bb1ef2a0f5efa43d41ae8a8d361037c368cbbc52fbe763597c8af413b0acbc1dede680faa66aa7bae62a01f49b4df3ec1c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdfce3cb1cbd896b96578005e14adb81ec26df923":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xdfce3cb1cbd896b96578005e14adb81ec26df923b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e58589958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000dfce3cb1cbd896b96578005e14adb81ec26df9230000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b193e4bbab705e4a0d63c2c95f54e56c3e4aec646d426c41e0e8192c6540cbd9ddb55f2a8156def304df928259e58589958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000008201c6433f103d181092d181766bc5bc1a98a07e368e246d41ac1a6ddd9b5639a8627f06346311ca15fe627046a5c73acfb7deb20174a65862ffeb3e3719c604b91b8bfcf62a14d9a6af2a43e93e3a8bd978f0cc8c7a0860dc4bc50babae8d1a3f1b7f2f1c2df6e9e295110463b5600c2e1a131bce694d0f151171faec289abe7e691b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xdfce3cb1cbd896b96578005e14adb81ec26df923":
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
  args: ["0xdfce3cb1cbd896b96578005e14adb81ec26df923"]
  is: 21499960907825214124
  says: "the Safe holds 21.5 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 2,144 ETH from three accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: paid-4f10987a-25ad2f07
  tx: "0x4eca133d06e9ffba41343ecfd7d190b1965566ea94097511d1448835d72b7e0d"
  to: "0x4f10987aa7647bc059886fbd0d363dc4eee33866"
  ok: true
  says: "0x25ad2f07 gave owner 0x4f10987a 0.05 ETH, block 20,187,852"
  for: [whose, notes]
- id: owner-then
  call: "0xdfce3cb1cbd896b96578005e14adb81ec26df923"
  fn: "isOwner(address)(bool)"
  args: ["0x4f10987aa7647bc059886fbd0d363dc4eee33866"]
  at: 20187852
  is: true
  says: "0x4f10987a was an owner then"
  for: [whose, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 1,280, 352 and 128 ETH from three accounts"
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
  note: "tools/verify_card.py, another model, from --prepare: All 30 checks re-ran ok: 1,280 of 1,760 ETH came from 0x25ad2f07, tied to an owner; nothing ties the other two payers. Matches my trace."
  claims: "0b168b9ed9cd734af3fdbcba92334e7a4f5deb211f4baa52132ac22b004a46d7"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,760 ETH staked. It obeys three of its five ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $32,962 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xdfce3cb1cbd896b96578005e14adb81ec26df923) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/dfce3cb1.tsv) lists its 55 validators with 1,760 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,760.29 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $32,962 at the block (21.5 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake, 55 validators: `0x25ad2f07` 1,280 ETH, `0x6fcd948b` 352 ETH and `0xc5c787b3` 128 ETH, none of them an owner. Another 384 ETH they staked has exited. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: partly an owner's. `0x25ad2f07` had given owner `0x4f10987a` nearly all the ETH for its last runs of this Safe, so it counts as the owner's. Nothing ties the two others to an owner. The owner's part is 73% of the stake. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 2,528 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
