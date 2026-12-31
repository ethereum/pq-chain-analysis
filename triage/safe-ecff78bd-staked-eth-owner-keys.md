---
id: safe-ecff78bd-staked-eth-owner-keys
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
  address: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecff78bddfba5ddb5b2252a908db6043fae36abc#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1711532
  whose:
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
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  fn: "getOwners()(address[])"
  is: ["0xcb1497989d21768df72aae28b229080a738b0040", "0xe28e4f0a3b054efdc91bd4e79ca3a6e16adfa5f7", "0xf7dc9dcd0e224ef2a38874d932a0a91d0c8cf825", "0x0e50364bd25cc23d1813176e6727999c208f75ee", "0x670486f0ec4e8092371169222e243678af892d35"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xcb1497989d21768df72aae28b229080a738b0040"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xe28e4f0a3b054efdc91bd4e79ca3a6e16adfa5f7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xf7dc9dcd0e224ef2a38874d932a0a91d0c8cf825"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x0e50364bd25cc23d1813176e6727999c208f75ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x670486f0ec4e8092371169222e243678af892d35"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  fn: "nonce()(uint256)"
  is: 2
  says: "it has run 2 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cb1497989d21768df72aae28b229080a738b0040000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xecff78bddfba5ddb5b2252a908db6043fae36abc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cb1497989d21768df72aae28b229080a738b0040000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ecff78bd.tsv"
  says: "its 1 validator with 1,116 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecff78bddfba5ddb5b2252a908db6043fae36abc00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3af3680f315d14c50f7a6fed92e5937abbde429ad1072fb71bccfcce7478c1ad1249571b181305ff7fb29d8af2b8262a106478a7919f359f5395a93dce3ae5fe11cddaf61845d4173be9189ce1413bd2d2db0ebc032962b672b779ae1222b2a07a861f89bfefca5bf6bf5e928fcb7dcbfec24e2e448e4ec85ed3bf7aaed30f620061c1a6a0208eb23fd72298a394ede58f57e54c84f2341c0bd7d2338595bd122238f4369f33bfe1bb6b6e4b8dec2ab367c695fd731c9530bdf071c91dd0d6cc3dbc51b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecff78bddfba5ddb5b2252a908db6043fae36abc":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xecff78bddfba5ddb5b2252a908db6043fae36abcade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e30000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecff78bddfba5ddb5b2252a908db6043fae36abc00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3af3680f315d14c50f7a6fed92e5937abbde429ad1072fb71bccfcce7478c1ad1249571b181305ff7fb29d8af2b8262a106478a7919f359f5395a93dce3ae5fe11cddaf61845d4173be9189ce1413bd2d2db0ebc032962b672b779ae1222b2a07a861f89bfefca5bf6bf5e928fcb7dcbfec24e2e448e4ec85ed3bf7aaed30f620061c1a6a0208eb23fd72298a394ede58f57e54c84f2341c0bd7d2338595bd122238f4369f33bfe1bb6b6e4b8dec2ab367c695fd731c9530bdf071c91dd0d6cc3dbc51b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecff78bddfba5ddb5b2252a908db6043fae36abc00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038ade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082af3680f315d14c50f7a6fed92e5937abbde429ad1072fb71bccfcce7478c1ad1249571b181305ff7fb29d8af2b8262a106478a7919f359f5395a93dce3ae5fe11cddaf61845d4173be9189ce1413bd2d2db0ebc032962b672b779ae1222b2a07a861f89bfefca5bf6bf5e928fcb7dcbfec24e2e448e4ec85ed3bf7aaed30f620061c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecff78bddfba5ddb5b2252a908db6043fae36abc":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecff78bddfba5ddb5b2252a908db6043fae36abc0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e3958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c38f8534bf270948af1697d80df5b05bbd1a026a368223eba2d840865a849fb6811f4ec81948e976df81e20ce8556021aaadb2b44e3988b9ac97a627fb4cf823981c7fe24bb0be88643931fc9d8de4bdaef6b482c9d27d1f6e94e6b36024fdb2df8349d7ed17f75091d84690a4f90817185ab22ddb2aef884805f4632760a20652bd1ce0f913983550555a27c2f9a49b0e39088b2c6d7dfb7a5a214c76577d7ab1a5a73dff51348c4e7a1c3826c82e39ff5be22f3f62a5f2017be9da31dd50096957741b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecff78bddfba5ddb5b2252a908db6043fae36abc":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xecff78bddfba5ddb5b2252a908db6043fae36abcade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e3958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000ecff78bddfba5ddb5b2252a908db6043fae36abc0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060ade61cd39d1da51453b4178e909d1a46099e26309c49df4baccac759388d1465378ea6d5b47c0d564b389beda6ec61e3958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000828f8534bf270948af1697d80df5b05bbd1a026a368223eba2d840865a849fb6811f4ec81948e976df81e20ce8556021aaadb2b44e3988b9ac97a627fb4cf823981c7fe24bb0be88643931fc9d8de4bdaef6b482c9d27d1f6e94e6b36024fdb2df8349d7ed17f75091d84690a4f90817185ab22ddb2aef884805f4632760a20652bd1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xecff78bddfba5ddb5b2252a908db6043fae36abc":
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
  args: ["0xecff78bddfba5ddb5b2252a908db6043fae36abc"]
  is: 1340620013366875388
  says: "the Safe holds 1.3 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 1,100 ETH from one account"
  for: [notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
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

This Safe is the withdrawal address of validators with 1,116 ETH staked. It obeys three of its five ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $2,055 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xecff78bddfba5ddb5b2252a908db6043fae36abc) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/ecff78bd.tsv) lists its 1 validator with 1,116 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,116.38 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $2,055 at the block (1.3 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: the Safe itself 1,100 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Where it came from: all of it came into the Safe from `0x5295625a`, which isn't an owner.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of the accounts the ETH came from? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open (#7049).
