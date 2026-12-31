---
id: safe-f9862efc-admin-owner-keys
format: 2
title: "Four forged keys can empty CCIP's apxUSD and apyUSD pools at once"
status: candidate
severity: MEDIUM
justification: "Four forged keys take all two pools hold at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9862efc1704ac05e687f66e5cd8c130e5663ce2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 27619927
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  fn: "getOwners()(address[])"
  is: ["0x6c927e5b7b895e7f41fbe8b35328ad2d5e324e79", "0xb51f89dea7df709cebb4809b40c6431361e61d0d", "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f", "0xd6bb3f9718d4f30ed2851c713275def7529d1411", "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e", "0xb98cd8c868cf00cea934977dbe4ac090e808fb87", "0xd66a0fc924fab7476d35afe5941856ef76ba0839"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x6c927e5b7b895e7f41fbe8b35328ad2d5e324e79"
  is: contract
  says: "this owner is a contract, itself a Safe; the attack does not need it"
  for: [what, evidence-1]
- id: owner-2
  code: "0xb51f89dea7df709cebb4809b40c6431361e61d0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xb98cd8c868cf00cea934977dbe4ac090e808fb87"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xd66a0fc924fab7476d35afe5941856ef76ba0839"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2-live
  nonce: "0xb51f89dea7df709cebb4809b40c6431361e61d0d"
  min: 294
  says: "this key has sent 294 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f"
  min: 179
  says: "this key has sent 179 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  min: 341
  says: "this key has sent 341 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e"
  min: 576
  says: "this key has sent 576 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xb98cd8c868cf00cea934977dbe4ac090e808fb87"
  min: 2364
  says: "this key has sent 2,364 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xd66a0fc924fab7476d35afe5941856ef76ba0839"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  fn: "nonce()(uint256)"
  is: 1073
  says: "the Safe has run 1,073 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  fn: "owner()(address)"
  is: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  says: "this Safe owns CCIP's apxUSD pool"
  for: [what, evidence-2, justification]
- id: holds
  call: "0x98a878b1cd98131b271883b390f68d2c90674665"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"]
  is: 19968728246887695894190383
  says: "it holds 19,968,728.25 apxUSD"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  is: "0x"
  says: "the Safe can name any account the rebalancer"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: controls-2
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  fn: "owner()(address)"
  is: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  says: "this Safe owns CCIP's apyUSD pool"
  for: [what, evidence-2, justification]
- id: holds-2
  call: "0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0f1bac2ea0311130da778c1ca287204338739f73"]
  is: 5193535952029487360054926
  says: "it holds 5,193,535.95 apyUSD"
  for: [what, evidence-3, whose, notes]
- id: order-2
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  is: "0x"
  says: "it can name that pool's rebalancer too"
  for: [what, evidence-2, notes]
- id: order-2-stranger
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: rebalancer-takes
  source: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  file: "LockReleaseTokenPool.sol"
  line: 2239
  has: "i_token.safeTransfer(msg.sender, amount);"
  says: "the pool sends its rebalancer the amount it asks for"
  for: [what, evidence-2, notes]
- id: rebalancer-takes-2
  source: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  file: "LockReleaseTokenPool.sol"
  line: 2239
  has: "i_token.safeTransfer(msg.sender, amount);"
  says: "the pool sends its rebalancer the amount it asks for"
  for: [what, evidence-2, notes]
- id: taken-over
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  data: "0x6a7612020000000000000000000000000e9ca42bc60be25f9a67f52173067cc0bb405bb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104850604740ad6633967f38144d1da79a5f15580f85e6d8e1a566bac45d64f764e3bd2cba8de63cd780c9a6abafd7d3a98dec9230561ecddc57f7d05e93aeddd461b523c98e748c3a46e35fc52c2b509ffa6e2fd3f00268d43cc04f0f2c0465ba762562bca0c7176f5b195e74f08e4a45d61a46aca6c48e88994d58dcad1bf3d4e6f1c2e6ff08fc0cb2a5663c91a3feb1c6d2a3d580100e8d23415fc3e72344c2fc8665c8a56fb31b7fdc216a61f3233dd130121c02fcb7ed1eb37d615a6e668a182cc1cf88505ced9210c0164207772abe278297c4cc6a5641bb5590684c5b327add76d4d6ab602e94780f4f5acdea787cdf1a07ec301aa581736e996089c0a69f5d0981b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  data: "0x6a7612020000000000000000000000000e9ca42bc60be25f9a67f52173067cc0bb405bb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104850604740ad6633967f38144d1da79a5f15580f85e6d8e1a566bac45d64f764e3bd2cba8de63cd780c9a6abafd7d3a98dec9230561ecddc57f7d05e93aeddd461b523c98e748c3a46e35fc52c2b509ffa6e2fd3f00268d43cc04f0f2c0465ba762562bca0c7176f5b195e74f08e4a45d61a46aca6c48e88994d58dcad1bf3d4e6f1c2e6ff08fc0cb2a5663c91a3feb1c6d2a3d580100e8d23415fc3e72344c2fc8665c8a56fb31b7fdc216a61f3233dd130121c02fcb7ed1eb37d615a6e668a182cc1cf88505ced9210c0164207772abe278297c4cc6a5641bb5590684c5b327add76d4d6ab602e94780f4f5acdea787cdf1a07ec301aa581736e996089c0a69f5d0981b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  data: "0x6a7612020000000000000000000000000e9ca42bc60be25f9a67f52173067cc0bb405bb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104850604740ad6633967f38144d1da79a5f15580f85e6d8e1a566bac45d64f764e3bd2cba8de63cd780c9a6abafd7d3a98dec9230561ecddc57f7d05e93aeddd461b523c98e748c3a46e35fc52c2b509ffa6e2fd3f00268d43cc04f0f2c0465ba762562bca0c7176f5b195e74f08e4a45d61a46aca6c48e88994d58dcad1bf3d4e6f1c2e6ff08fc0cb2a5663c91a3feb1c6d2a3d580100e8d23415fc3e72344c2fc8665c8a56fb31b7fdc216a61f3233dd130121c02fcb7ed1eb37d615a6e668a182cc1cf88505ced9210c0164207772abe278297c4cc6a5641bb5590684c5b327add76d4d6ab602e94780f4f5acdea787cdf1a07ec301aa581736e996089c0a69f5d0981b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: four test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006c927e5b7b895e7f41fbe8b35328ad2d5e324e79000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006c927e5b7b895e7f41fbe8b35328ad2d5e324e79000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [lockreleasetokenpool-0e9ca42b-ccip-commit-signers, lockreleasetokenpool-0f1bac2e-ccip-commit-signers]
---

## What happens

This Safe owns the two CCIP pools that hold the apxUSD and apyUSD users have sent to other chains, about $27.6 million. It obeys four of its seven owners. A quantum attacker who derives four keys names itself both pools' rebalancer and takes everything at once.

## Evidence

- [This Safe](https://etherscan.io/address/0xf9862efc1704ac05e687f66e5cd8c130e5663ce2#readProxyContract) needs four of its seven owners, six of them ECDSA keys.
- It owns the [apxUSD](https://etherscan.io/address/0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5#code) and [apyUSD](https://etherscan.io/address/0x0f1bac2ea0311130da778c1ca287204338739f73#code) pools. Their owner can name any account the rebalancer, who takes tokens out with withdrawLiquidity.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), four test keys take all 19,968,728 apxUSD, and all 5,193,535 apyUSD; with three the Safe refuses.

## Reviewer notes

### Mechanism

setRebalancer is open to a pool's owner. The rebalancer may then call withdrawLiquidity for the whole balance, and the pool pays it. No message from another chain is needed.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf9862efc1704ac05e687f66e5cd8c130e5663ce2: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.33 ETH + 3 priced tokens = $51,977,294
- `value.usd` is what the runs took, all the two pools hold, by the tool's prices. The pools' own cards count the same money.
- No wait: the calls can run in one block, and nobody can cancel.
- One owner is itself a 1-of-2 Safe. The attack doesn't need it, because six owners are plain keys. Its owners have to change their keys too.
- No module and no guard is set, and swap-run shows the swap.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).
