---
id: safe-5e834523-staked-eth-owner-keys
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
  address: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e834523d203077b8565caf7ab7d1a3a89e60e7e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 511002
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
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  fn: "getOwners()(address[])"
  is: ["0x202fc52c3dfb37eb04321ae2f6d096b3eab815bf", "0x45f48c06b50de2a05fb453cae8d6e167444d1029", "0x3c7ed21cfb186698d71b594444c9a7d2c37069af"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x202fc52c3dfb37eb04321ae2f6d096b3eab815bf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x45f48c06b50de2a05fb453cae8d6e167444d1029"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x3c7ed21cfb186698d71b594444c9a7d2c37069af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  fn: "nonce()(uint256)"
  is: 25
  says: "it has run 25 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000202fc52c3dfb37eb04321ae2f6d096b3eab815bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000202fc52c3dfb37eb04321ae2f6d096b3eab815bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/5e834523.tsv"
  says: "its 1 validator with 333 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005e834523d203077b8565caf7ab7d1a3a89e60e7e00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082853d5b0b3c621c600fb6e9bb3b132296c1c0810e31d4f0d517cfadd386fe46d8059b073c5b49e316e75267a946d12b5616e0f86a1354a623fe281cefc1d6bb041b17205ec86e0a713ae61730c184ec041b1826bce948736a384cc14dae3fe852ff01bbb8c4bbd89c1d3ec626de2ccfb655a68ba3e948a3d3596cf7cd3ea15c2d791c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7ea8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b02390000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005e834523d203077b8565caf7ab7d1a3a89e60e7e00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082853d5b0b3c621c600fb6e9bb3b132296c1c0810e31d4f0d517cfadd386fe46d8059b073c5b49e316e75267a946d12b5616e0f86a1354a623fe281cefc1d6bb041b17205ec86e0a713ae61730c184ec041b1826bce948736a384cc14dae3fe852ff01bbb8c4bbd89c1d3ec626de2ccfb655a68ba3e948a3d3596cf7cd3ea15c2d791c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005e834523d203077b8565caf7ab7d1a3a89e60e7e00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041853d5b0b3c621c600fb6e9bb3b132296c1c0810e31d4f0d517cfadd386fe46d8059b073c5b49e316e75267a946d12b5616e0f86a1354a623fe281cefc1d6bb041b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005e834523d203077b8565caf7ab7d1a3a89e60e7e0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082ef67b59bf6bb88f494d31ab46cbef5d6b54d1cd6608485d1156b26c8e90c033f6268820713f86d8defb9601df69f7828eec9593c80fd27a63c9c3d1693bc855d1c5c1625019f2715100e068bb405bb4af256212e701ea77fcf8746c7479d5a999b27a766c08dd6f8f1ca99c1f06843e6298070a247fcf9ec63492a84b8131b6cad1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7ea8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005e834523d203077b8565caf7ab7d1a3a89e60e7e0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a8487de398e7c7b8a349d8ea4d57a9a4c9647a98ab380dd521d497947e5e5468ad7be6193808d6d67f7ee4203c2b0239958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041ef67b59bf6bb88f494d31ab46cbef5d6b54d1cd6608485d1156b26c8e90c033f6268820713f86d8defb9601df69f7828eec9593c80fd27a63c9c3d1693bc855d1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e":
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
  says: "who paid the stake's deposits: 528 ETH from six accounts"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: whose-reading
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/afd6a6fec430a47058f5a976d07ae0adeb62c8f2/whose-7049/owners.txt"
  says: "who funds the owners, and what the Safe's last deposit was made of"
  for: [whose, notes]
- id: whose-deposits
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/paid.tsv"
  says: "every deposit that named the Safe, with who sent it"
  for: [whose, notes]
- id: whose-ties
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/afd6a6fec430a47058f5a976d07ae0adeb62c8f2/whose-7049/ties.txt"
  says: "what the owners and each payer paid in and took out, and the payers' tie tests"
  for: [whose, notes]
- id: tie-gift
  tx: "0x97a881b552285f0dff5300566c1cd869012d05a95bdcadbbfb2d917c5054c3ad"
  to: "0x202fc52c3dfb37eb04321ae2f6d096b3eab815bf"
  ok: true
  says: "0xac397143 sends the owner 0x202fc52c the 0.2 ETH it runs the Safe with"
  for: [whose, notes]
- id: tie-runs
  tx: "0xcad9cd1c3f68e09520737d637e8234e2f6db3158124fea6efe4371fb54a91c01"
  to: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  ok: true
  says: "the owner's execTransaction that makes the Safe's last deposit, 58 ETH"
  for: [whose, notes]
- id: paid-tied
  tx: "0x4af2471689654a09cfd932c60700c441a0787ea8fc452dba2ba4d7b672fd245a"
  to: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  ok: true
  says: "0xac397143 pays 30 ETH into the Safe at block 25,628,276"
  for: [whose, notes]
- id: paid-other
  tx: "0xd3a1d42acf2311869e0535904202958f22e4ccf20d1c3456f766bd656524a454"
  to: "0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"
  ok: true
  says: "0x21134002, no owner and untied, pays 28 ETH in at block 25,628,480"
  for: [whose, notes]
- id: held-before
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"]
  at: 25628275
  is: 372776270928470179
  says: "the Safe held 0.37 ETH before the two payments"
  for: [whose, notes]
- id: held-tied
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"]
  at: 25628276
  is: 30372776270928470179
  says: "30.37 ETH after 0xac397143's"
  for: [whose, notes]
- id: held-both
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"]
  at: 25628480
  is: 58372776270928470179
  says: "58.37 ETH after 0x21134002's"
  for: [whose, notes]
- id: held-after
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e834523d203077b8565caf7ab7d1a3a89e60e7e"]
  at: 25631379
  is: 372776270928470179
  says: "and 0.37 ETH after the 58 ETH deposit"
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
  note: "tools/verify_card.py, another model, from --prepare: All 45 checks ran; the node ones pass. Whose is mixed: 0xac397143, which funds the owners, and the untied 0x21134002 paid the last deposit."
  claims: "f462ac387f7c63e834171e3aa03b6f55026c97cbc0909b6b8c0381e3aa773181"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 333 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x5e834523d203077b8565caf7ab7d1a3a89e60e7e) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/5e834523.tsv) lists its 1 validator with 333 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 333.31 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $600 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): the Safe itself 293 ETH; 0xf9875c16, never an owner, 32 ETH.
- Whose money it is, read by the census's rulings (whose-reading): mixed. 0xac397143 ties to the owners: it sent each of the three 0.2 ETH, the only ETH 0x202fc52c ever received, and 0x202fc52c runs the Safe with it. Just before the Safe's last deposit of 58 ETH, 0xac397143 paid in 30 ETH and the untied 0x21134002 28 ETH. The Safe's 235 ETH came from validator withdrawals; the deposits that named it before were sent by 0xac397143 (96 ETH), the owner 0x45f48c06 with ETH from 0xac397143 (32) and two untied accounts (64) (whose-deposits). 0xf9875c16's 32 ETH was the Safe's, sent to it just before. The owners took out $15.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
- 2027-01-01: whose money it is is read as mixed, through the owners' funder and the Safe's last deposit (#7049).
