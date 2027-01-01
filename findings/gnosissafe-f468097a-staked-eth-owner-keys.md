---
id: gnosissafe-f468097a-staked-eth-owner-keys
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
  address: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf468097a0aa07a76545e0604ce698c3f89e589ab#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1325003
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
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  fn: "getOwners()(address[])"
  is: ["0x2ca48871d60e3179fd655a81d5516eb9438ea9fe", "0x37f09a9cc64ff7586d9fd699b2d2b7e5b8cfc02e", "0xb6d02a703ba5a6af00338b0064fcfda133c691be"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x2ca48871d60e3179fd655a81d5516eb9438ea9fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x37f09a9cc64ff7586d9fd699b2d2b7e5b8cfc02e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xb6d02a703ba5a6af00338b0064fcfda133c691be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  fn: "nonce()(uint256)"
  is: 29
  says: "it has run 29 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ca48871d60e3179fd655a81d5516eb9438ea9fe000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ca48871d60e3179fd655a81d5516eb9438ea9fe000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f468097a.tsv"
  says: "its 27 validators with 864 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f468097a0aa07a76545e0604ce698c3f89e589ab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297c2fbaa3529d6124898367f53f14487364f23723eb90dca1996ea4a193992b80726a7eb87901643006dbef61f4f925a25325c89a6bb0fcddd93a41d4fe97d5e1bb97649d3ab6d8d22ae21d84ce33e2becb74e9642d0bfb26ae04dd4338cd0fc4a3c387cd8b924ff9fcc2bd82e53df036b745904d166e8afd615f0b3fde2c545fd1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf468097a0aa07a76545e0604ce698c3f89e589ab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf468097a0aa07a76545e0604ce698c3f89e589ab8c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a40000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f468097a0aa07a76545e0604ce698c3f89e589ab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297c2fbaa3529d6124898367f53f14487364f23723eb90dca1996ea4a193992b80726a7eb87901643006dbef61f4f925a25325c89a6bb0fcddd93a41d4fe97d5e1bb97649d3ab6d8d22ae21d84ce33e2becb74e9642d0bfb26ae04dd4338cd0fc4a3c387cd8b924ff9fcc2bd82e53df036b745904d166e8afd615f0b3fde2c545fd1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f468097a0aa07a76545e0604ce698c3f89e589ab00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004197c2fbaa3529d6124898367f53f14487364f23723eb90dca1996ea4a193992b80726a7eb87901643006dbef61f4f925a25325c89a6bb0fcddd93a41d4fe97d5e1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf468097a0aa07a76545e0604ce698c3f89e589ab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f468097a0aa07a76545e0604ce698c3f89e589ab0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000823387a0bcc4b4a674a5f444a95db9ba49098a492ef89e88ff929f713199e6121735422a480e7ec4a64d60b5ee53f84595cd816bc34cf5b2006193bb0fb4ce10cd1b3ac76e6b4eb3ee212dcc816de22008696c01bf6f6a03b9fa4cb0e18d2fad284d0566ba4b22de3fb0a6a0667ebd5443c6b407707558f16188e60b219a07bb6b601b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf468097a0aa07a76545e0604ce698c3f89e589ab":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf468097a0aa07a76545e0604ce698c3f89e589ab8c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000f468097a0aa07a76545e0604ce698c3f89e589ab0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608c112ad6b59766aa528833b3a2f8f2787816d7e9a798beb3a70acfaf864f78122b750ccea0020e34c5bae2c00150c9a4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000413387a0bcc4b4a674a5f444a95db9ba49098a492ef89e88ff929f713199e6121735422a480e7ec4a64d60b5ee53f84595cd816bc34cf5b2006193bb0fb4ce10cd1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xf468097a0aa07a76545e0604ce698c3f89e589ab":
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
  args: ["0xf468097a0aa07a76545e0604ce698c3f89e589ab"]
  is: 694588379000000000
  says: "the Safe holds 0.69 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 32 ETH from one account"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: owners-then
  call: "0xf468097a0aa07a76545e0604ce698c3f89e589ab"
  fn: "getOwners()(address[])"
  is: ["0x354235df7bca3897218395a6e413d0aa8be853fc", "0xa8d1b3a7d33427301dfbe12780eef229a4e51c86", "0x0e1de34c343ecdcf3c2451525b52ec9b9ba2167d"]
  at: 14065016
  says: "0x354235df was an owner when it paid"
  for: [whose, notes]
- id: owner-had
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x73354235df7bca3897218395a6e413d0aa8be853fc3160005260206000f3"
  is: "0x0000000000000000000000000000000000000000000000215fa09e18a6636e00"
  at: 14014616
  says: "it held 616 ETH a week before (the code only reads that account's balance)"
  for: [whose, notes]
- id: owner-staked
  tx: "0x3e72df23a1dc9241caa12eb21e73d57efe6eaba2a4a67afcb1c2389eeee0400e"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the first of its 15 deposits of 32 ETH"
  for: [whose, notes]
- id: payer-funds
  tx: "0x12f81a88f66acc69b51851d4ab90fdd014d50804a84475810dbaeb055215224d"
  to: "0x0e1de34c343ecdcf3c2451525b52ec9b9ba2167d"
  ok: true
  says: "0x79b5c1b2 gives owner 0x0e1de34c 16.1 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe needs two of its three plain ECDSA owners, with no module and no guard; its 27 validators hold 864 ETH and two test keys order exit and merge while one key fewer is refused; it holds 0.69 ETH ($1,065) itself. whose operator: former owner 0x354235df staked 480 ETH in 15 deposits of 32 out of 616 ETH it held, and 0x79b5c1b2, never an owner, gave owner 0x0e1de34c 16.1 ETH before that owner's runs."
  claims: "ddafb849529f90ef6b98086f6667759cddaeb04f717f46741029c6676c96f98b"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 864 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1,065 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xf468097a0aa07a76545e0604ce698c3f89e589ab) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/f468097a.tsv) lists its 27 validators with 864 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 864.26 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,065 at the block (0.69 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0x354235df, an owner then, not today, 480 ETH; 0x79b5c1b2, never an owner, 384 ETH.
- Whose money: the owners' side's own. 0x354235df, an owner when it paid, staked 480 ETH out of 616 ETH it held (owners-then, owner-had). 0x79b5c1b2, which staked the other 384 ETH over two years, had given owner 0x0e1de34c 16.1 ETH before that owner ran the Safe (payer-funds).
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: `whose` set to operator: one payer was an owner when it paid, and the other gave an owner ETH (#7054).
