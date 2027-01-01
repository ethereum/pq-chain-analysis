---
id: safe-8b43b285-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b43b2852fc5031d01ddfcdf702973d93a2ff593#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 156694
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getOwners()(address[])"
  is: ["0xcb83ef506989534463a0e3f6e5526a8fe26897b3", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcb83ef506989534463a0e3f6e5526a8fe26897b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x26f8034babfbca2233350a0dca1ccce3d01fa41f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "nonce()(uint256)"
  is: 77
  says: "the Safe has run 77 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"]
  is: 1936914500513968130649
  says: "the Safe holds 1,937 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000a80024399b7d2c1080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8547ce4ae31a3159485cc58063fb1279456cf44d9efcfc6ed4c2d6626278577a0b4353f6dcac642463b1314b2d0b69f82b18e4e579f019c8aed12953a52c151b1e1ea592a73a9764adccded13f5245a6401b1df1074b513b2489a831c13acaaa64a56ddc0099d7b8198d5c4cff671ac55c8eccaa80978d393d0a33c0590737411be74f49359fbc97be0df2e224171d8f979ca3213668e9ae2e61d97a355fc84ccd2bd4d6bc05d8029c18dded3e3156ec86cc48cf54315cf48030ad37b3609c140a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 194 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000a80024399b7d2c1080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8547ce4ae31a3159485cc58063fb1279456cf44d9efcfc6ed4c2d6626278577a0b4353f6dcac642463b1314b2d0b69f82b18e4e579f019c8aed12953a52c151b1e1ea592a73a9764adccded13f5245a6401b1df1074b513b2489a831c13acaaa64a56ddc0099d7b8198d5c4cff671ac55c8eccaa80978d393d0a33c0590737411be74f49359fbc97be0df2e224171d8f979ca3213668e9ae2e61d97a355fc84ccd2bd4d6bc05d8029c18dded3e3156ec86cc48cf54315cf48030ad37b3609c140a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000a80024399b7d2c1080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8547ce4ae31a3159485cc58063fb1279456cf44d9efcfc6ed4c2d6626278577a0b4353f6dcac642463b1314b2d0b69f82b18e4e579f019c8aed12953a52c151b1e1ea592a73a9764adccded13f5245a6401b1df1074b513b2489a831c13acaaa64a56ddc0099d7b8198d5c4cff671ac55c8eccaa80978d393d0a33c0590737411be74f49359fbc97be0df2e224171d8f979ca3213668e9ae2e61d97a355fc84ccd2bd4d6bc05d8029c18dded3e3156ec86cc48cf54315cf48030ad37b3609c140a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cb83ef506989534463a0e3f6e5526a8fe26897b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cb83ef506989534463a0e3f6e5526a8fe26897b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"]
  is: [297068003107338, 209313374742047, 31311707774896, 8400, 8100, 1192169983966326776]
  says: "Aave counts $3.0M of this Safe's deposits and $2.1M of its debt"
  for: [what, justification, notes]
- id: payer-owners
  call: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  fn: "getOwners()(address[])"
  is: ["0xcb83ef506989534463a0e3f6e5526a8fe26897b3", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  at: 26738500
  says: "Safe 0x5429d8c7 has the same five owners as this Safe"
  for: [notes, whose]
- id: payer-threshold
  call: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 26738500
  says: "and needs three of them, as this Safe does"
  for: [notes, whose]
- id: payer-owners-then
  call: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  fn: "getOwners()(address[])"
  is: ["0x732d5f9155a524c29fe7b17a45c794c4f48abb9e", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  at: 25470502
  says: "before it paid in, it had five owners"
  for: [notes, whose]
- id: same-owners-then
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getOwners()(address[])"
  is: ["0x732d5f9155a524c29fe7b17a45c794c4f48abb9e", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  at: 25470502
  says: "and this Safe had the same five"
  for: [notes, whose]
- id: sale-pays-it
  call: "0xfa63c5b9220a7f0d21e156490ec0b296838e6605"
  fn: "fundsRecipient()(address)"
  is: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  at: 26738500
  says: "the auction 0xfa63c5b9 names that Safe as the one that gets its proceeds"
  for: [notes, whose]
- id: sale-opened
  tx: "0x8f39fe63f4929979253e53aaeb2cbf2e34e606e9f5e369cadebbfb73d281cbfa"
  to: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  ok: true
  says: "that Safe set up the token sale in block 25,771,631"
  for: [notes, whose]
- id: sale-proceeds
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fa63c5b9220a7f0d21e156490ec0b296838e6605", "0x0000000000000000000000005429d8c7fd14023f3c414126f94bbe25a05fc018"]
  from: 25789804
  to: 25789804
  count: 1
  says: "the auction paid it 532,426 USDC"
  for: [notes, whose]
- id: payer-pays
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005429d8c7fd14023f3c414126f94bbe25a05fc018", "0x0000000000000000000000008b43b2852fc5031d01ddfcdf702973d93a2ff593"]
  from: 25875535
  to: 25875535
  count: 1
  says: "it then paid USDC into this Safe"
  for: [notes, whose]
- id: payer-owners
  call: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  fn: "getOwners()(address[])"
  is: ["0x732d5f9155a524c29fe7b17a45c794c4f48abb9e", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  at: 25581574
  says: "Safe 0x5429d8c7 had these five owners when it paid"
  for: [whose, notes]
- id: payer-need
  call: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 25581574
  says: "and needed three"
  for: [whose, notes]
- id: same-owners
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getOwners()(address[])"
  is: ["0x732d5f9155a524c29fe7b17a45c794c4f48abb9e", "0xa8c3c4b6ae7f31193057a6d8833980853ef71f85", "0xc3f8ebc47a4c47d91b643a4c64d34ea7b2584260", "0x26f8034babfbca2233350a0dca1ccce3d01fa41f", "0x7b4273f9291aeac9ea85f44093aca5fc873a7cf5"]
  at: 25581574
  says: "this Safe had the same five owners then"
  for: [whose, notes]
- id: same-need
  call: "0x8b43b2852fc5031d01ddfcdf702973d93a2ff593"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 25581574
  says: "and needed three too"
  for: [whose, notes]
- id: launch-paid
  tx: "0xb0f0a2cf33e9b8ee6bd7c0c5a51a6bd7ddc526d2e9ff7d1ac7fd2b82d3f23c86"
  ok: true
  says: "the FOLD launch contract paid Safe 0x5429d8c7 392.96 ETH with this transaction"
  for: [whose, notes]
- id: paid-eth
  tx: "0xf37f7f44c1873874a98ab012b61afe172bae71ab1bcede7cd71ac8d3de8357a2"
  ok: true
  says: "Safe 0x5429d8c7 then paid 392.95 ETH into this Safe"
  for: [whose, notes]
- id: auction
  tx: "0x8f39fe63f4929979253e53aaeb2cbf2e34e606e9f5e369cadebbfb73d281cbfa"
  to: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  ok: true
  says: "Safe 0x5429d8c7 created an auction of the token FOLD"
  for: [whose, notes]
- id: auction-pays
  call: "0xfa63c5b9220a7f0d21e156490ec0b296838e6605"
  fn: "fundsRecipient()(address)"
  is: "0x5429d8c7fd14023f3c414126f94bbe25a05fc018"
  says: "the auction pays its proceeds to that Safe"
  for: [whose, notes]
- id: auction-paid
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fa63c5b9220a7f0d21e156490ec0b296838e6605", "0x0000000000000000000000005429d8c7fd14023f3c414126f94bbe25a05fc018"]
  from: 25789804
  to: 25789804
  min: 1
  has: "0000000000000000000000000000000000000000000000000000007bf6ffae53"
  says: "the auction paid it 532,425 USDC"
  for: [whose, notes]
- id: paid-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005429d8c7fd14023f3c414126f94bbe25a05fc018", "0x0000000000000000000000008b43b2852fc5031d01ddfcdf702973d93a2ff593"]
  from: 25875535
  to: 25875535
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005cf93fcb62"
  says: "and it paid 399,319 USDC of that into this Safe"
  for: [whose, notes]
- id: outside-paid
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fbe874e5d9bc5afd18880232f97b3c2c34045f64", "0x0000000000000000000000008b43b2852fc5031d01ddfcdf702973d93a2ff593"]
  from: 25401658
  to: 25401658
  min: 1
  has: "0000000000000000000000000000000000000000000000000000003a35294400"
  says: "Safe 0xfbe874e5, tied to no owner, paid in 250,000 USDT"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 1,937 aEthWETH, less the $2.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8b43b2852fc5031d01ddfcdf702973d93a2ff593#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 194 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x8b43b2852fc5031d01ddfcdf702973d93a2ff593) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8b43b2852fc5031d01ddfcdf702973d93a2ff593: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 50.00 ETH + 2 priced tokens = $156,694
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,970,680 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $3.0M of deposits against $2.1M of debt, so $0.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, not re-run here beyond the checks. Safe 0x5429d8c7 has the same five owners as this Safe and needs three, so it is the same operator (payer-owners to same-need). It paid in the proceeds of its own sale of the token FOLD: the launch's ETH, and the part of the auction's USDC it had left (launch-paid to paid-usdc). It had received no other money of value. An issuer's sale proceeds are its own (census rulings, #6922 and #6753). By another session's replay, 27% of what this Safe holds today comes from there, by both accountings. Accounts tied to no owner paid in too (outside-paid). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: who paid in read; `whose` stays open until the census answers (#6753).
- 2027-01-01: `whose` from open to mixed, by the census's ruling on #6753.
