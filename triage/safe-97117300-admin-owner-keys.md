---
id: safe-97117300-admin-owner-keys
format: 2
title: "Five forged keys can take Centrifuge's fund tokens from holders after two days"
status: candidate
severity: MEDIUM
justification: "Five forged keys take the funds after two days; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  name: "Safe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9711730060c73ee7fcfe1890e8a0993858a7d225#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 355110400
  whose: 
  basis: market-cap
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
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  fn: "getOwners()(address[])"
  is: ["0xb307f0b2eddb84ef63f3f9dc99a3a1a66d68eb3a", "0x044671acf58340ac9d7ab782d3f93d1943fe24bf", "0x701da7a0c8ee46521955cc29d32943d47e2c02b9", "0x5e7a86178252aeae9cbda30f9c342c71799a3ee1", "0xe9441b34f71659cca2bfe90d98ee0e57d9cad28f", "0xbe6b03a6f5a022861d40343c5670b6db3e703421", "0x080001dbe12fa46a1d7c03fa0cbf1839e367f155", "0x9665d127dc5b72bc00e06c97c3a3c6813f184e24", "0x9edec77dd2651ce062ab17e941347018ad4eaea9"]
  says: "its nine owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xb307f0b2eddb84ef63f3f9dc99a3a1a66d68eb3a"
  is: contract
  says: "this owner is a Safe itself"
  for: [what, evidence-1, notes]
- id: owner-2
  code: "0x044671acf58340ac9d7ab782d3f93d1943fe24bf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x701da7a0c8ee46521955cc29d32943d47e2c02b9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x5e7a86178252aeae9cbda30f9c342c71799a3ee1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xe9441b34f71659cca2bfe90d98ee0e57d9cad28f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xbe6b03a6f5a022861d40343c5670b6db3e703421"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x080001dbe12fa46a1d7c03fa0cbf1839e367f155"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x9665d127dc5b72bc00e06c97c3a3c6813f184e24"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x9edec77dd2651ce062ab17e941347018ad4eaea9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  fn: "nonce()(uint256)"
  is: 12
  says: "it has run 12 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b307f0b2eddb84ef63f3f9dc99a3a1a66d68eb3a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b307f0b2eddb84ef63f3f9dc99a3a1a66d68eb3a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: root
  call: "0xceb7ed5d5b3bad3088f6a1697738b60d829635c6"
  fn: "root()(address)"
  is: "0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"
  says: "this guardian contract gives orders to Centrifuge's Root"
  for: [what, evidence-2, notes]
- id: guardian-safe
  call: "0xceb7ed5d5b3bad3088f6a1697738b60d829635c6"
  fn: "safe()(address)"
  is: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  says: "and obeys this Safe"
  for: [what, evidence-2]
- id: wait
  call: "0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"
  fn: "delay()(uint256)"
  is: 172800
  says: "a new right starts after two days, in seconds"
  for: [what, evidence-3, justification, notes]
- id: root-guardian
  call: "0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"
  fn: "wards(address)(uint256)"
  args: ["0xceb7ed5d5b3bad3088f6a1697738b60d829635c6"]
  is: 1
  says: "Root takes orders from the guardian contract"
  for: [evidence-2, notes]
- id: token-root
  call: "0x5a0f93d040de44e78f251b03c43be9cf317dcf64"
  fn: "wards(address)(uint256)"
  args: ["0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"]
  is: 1
  says: "Root has full rights on JAAA"
  for: [what, evidence-2, notes]
- id: supply
  call: "0x5a0f93d040de44e78f251b03c43be9cf317dcf64"
  fn: "totalSupply()(uint256)"
  is: 334127525681316
  says: "there are 334,127,526 JAAA"
  for: [notes]
- id: late
  source: "0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"
  file: "src/common/Root.sol"
  line: 93
  has: "function executeScheduledRely(address target) external {"
  says: "once the wait is over, anyone may start the new right"
  for: [notes]
- id: full
  source: "0x7ed48c31f2fdc40d37407cbabf0870b2b688368f"
  file: "src/common/Root.sol"
  line: 108
  has: "function relyContract(address target, address user) external auth {"
  says: "whoever has full rights on Root can give himself rights on every contract that obeys it"
  for: [what, notes]
- id: move
  source: "0x5a0f93d040de44e78f251b03c43be9cf317dcf64"
  file: "src/token/Tranche.sol"
  line: 117
  has: "function authTransferFrom(address sender, address from, address to, uint256 value)"
  says: "an account with rights on the token moves shares of any holder"
  for: [what, notes]
- id: power-1
  call: "0xceb7ed5d5b3bad3088f6a1697738b60d829635c6"
  data: "0x3b68746100000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  is: "0x"
  says: "the Safe can order full rights on Root for any account"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0xceb7ed5d5b3bad3088f6a1697738b60d829635c6"
  data: "0x3b68746100000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  data: "0x6a761202000000000000000000000000ceb7ed5d5b3bad3088f6a1697738b60d829635c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243b68746100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001459ae3f7057871fcbff9395353a04e58eaf5cb471a6563e5cc84be8f13a10900092457fec758991df47520586526fccb92b8104dd95ae04221bab0d38ebd230c1e1ca7e03a7e2b1c734b40b43cc015b489aad08521abd0a4bee7d996332f9dc7c9f73cf5bb508629046f5a9c51c2d2fca56fe2692a762ac06f8bf14c585b10f9302a1b71a40ede059e20bd1704d719c33b96c44d64d615b5914923ad594c6b3746cd335d2bbe4e7ab43f4c5985c7c7f0ef540e04d5a3dcd484093018739f1bc4fb64171cc3ea069471935b57603e8834aff18e5e9eda07801a789846f0a74d2df9f46f76128e2c6123f029ac4dc9246f1dcedf793efd4bef23a2fbf306099bdbc711fa961c3f973e1b6f061be207d698d3732c9dbcef5e759190341718ece4c0972af8d55550f259879b0a1eeccba3bd3bd5249427cb646a3c6f473b22c8dab4b3c0de62571c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9711730060c73ee7fcfe1890e8a0993858a7d225":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  data: "0x6a761202000000000000000000000000ceb7ed5d5b3bad3088f6a1697738b60d829635c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243b68746100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001459ae3f7057871fcbff9395353a04e58eaf5cb471a6563e5cc84be8f13a10900092457fec758991df47520586526fccb92b8104dd95ae04221bab0d38ebd230c1e1ca7e03a7e2b1c734b40b43cc015b489aad08521abd0a4bee7d996332f9dc7c9f73cf5bb508629046f5a9c51c2d2fca56fe2692a762ac06f8bf14c585b10f9302a1b71a40ede059e20bd1704d719c33b96c44d64d615b5914923ad594c6b3746cd335d2bbe4e7ab43f4c5985c7c7f0ef540e04d5a3dcd484093018739f1bc4fb64171cc3ea069471935b57603e8834aff18e5e9eda07801a789846f0a74d2df9f46f76128e2c6123f029ac4dc9246f1dcedf793efd4bef23a2fbf306099bdbc711fa961c3f973e1b6f061be207d698d3732c9dbcef5e759190341718ece4c0972af8d55550f259879b0a1eeccba3bd3bd5249427cb646a3c6f473b22c8dab4b3c0de62571c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  data: "0x6a761202000000000000000000000000ceb7ed5d5b3bad3088f6a1697738b60d829635c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243b68746100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049ae3f7057871fcbff9395353a04e58eaf5cb471a6563e5cc84be8f13a10900092457fec758991df47520586526fccb92b8104dd95ae04221bab0d38ebd230c1e1ca7e03a7e2b1c734b40b43cc015b489aad08521abd0a4bee7d996332f9dc7c9f73cf5bb508629046f5a9c51c2d2fca56fe2692a762ac06f8bf14c585b10f9302a1b71a40ede059e20bd1704d719c33b96c44d64d615b5914923ad594c6b3746cd335d2bbe4e7ab43f4c5985c7c7f0ef540e04d5a3dcd484093018739f1bc4fb64171cc3ea069471935b57603e8834aff18e5e9eda07801a789846f0a74d2df9f46f76128e2c6123f029ac4dc9246f1dcedf793efd4bef23a2fbf306099bdbc711fa961c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9711730060c73ee7fcfe1890e8a0993858a7d225":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5563483dc3629b82399e66ae6904f6d845c1cea3/multisig-power/fork/centrifuge.txt"
  says: "the run on a fork: five keys, and what leaves; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-9711-1-seen
  tx: "0x585eb86be2148eeb81943a1a3697a078d6069f65d5141f9feebd80c9aaa3be7e"
  to: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-9711-2-seen
  tx: "0x585eb86be2148eeb81943a1a3697a078d6069f65d5141f9feebd80c9aaa3be7e"
  to: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-9711-3-seen
  tx: "0x585eb86be2148eeb81943a1a3697a078d6069f65d5141f9feebd80c9aaa3be7e"
  to: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-9711-4-seen
  tx: "0x701c188e7b3529049d4ed16b9548b3c120e94b0e41446f9aa320eb8d57f8c6fe"
  to: "0x9711730060c73ee7fcfe1890e8a0993858a7d225"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: big-1
  call: "0x5a0f93d040de44e78f251b03c43be9cf317dcf64"
  fn: "balanceOf(address)(uint256)"
  args: ["0x491edfb0b8b608044e227225c715981a30f3a44e"]
  is: 124807013485611
  says: "Grove's contract holds 37.4% of JAAA"
  for: [notes]
- id: big-2
  call: "0x5a0f93d040de44e78f251b03c43be9cf317dcf64"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5d2c428e04f3a10b963f5c8f216071ddcdbdd03b"]
  is: 105030596876797
  says: "an account nobody has named holds 31.4%"
  for: [notes]
- id: big-2-key
  nonce: "0x5d2c428e04f3a10b963f5c8f216071ddcdbdd03b"
  is: 0
  says: "it has never sent a transaction"
  for: [notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/266b93169c240c3c176030a04571591c8a4d8c53/pool-money/README.md"
  says: "22 accounts hold JAAA; the five largest hold 97.2%"
  for: [notes]
- id: owners-replaced
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/34f9a3952ff39c0edb694968c5234769f20ce993/multisig-power/fork/replaced-owners.txt"
  says: "on a fork, as many forged keys as the Safe needs replace all its owners in one block; the old owners' next order is refused"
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

This Safe can order new rights in Centrifuge's Root contract, which has full rights on fund tokens such as JAAA. It obeys five of its nine owners, eight of them ECDSA keys. A quantum attacker who derives five gets those rights after two days and takes the tokens from their holders.

## Evidence

- [This Safe](https://etherscan.io/address/0x9711730060c73ee7fcfe1890e8a0993858a7d225) needs five of its nine owners, eight of them ECDSA keys. It has no guard or module.
- It gives orders to [Root](https://etherscan.io/address/0x7ed48c31f2fdc40d37407cbabf0870b2b688368f) through [a guardian contract](https://etherscan.io/address/0xceb7ed5d5b3bad3088f6a1697738b60d829635c6). Root has full rights on [JAAA](https://etherscan.io/address/0x5a0f93d040de44e78f251b03c43be9cf317dcf64) and on more than 200 other contracts.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5563483dc3629b82399e66ae6904f6d845c1cea3/multisig-power/fork/centrifuge.txt), five forged keys take 332 million JAAA from its eight largest holders. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The Safe has the guardian contract schedule full rights on Root for the attacker. After two days anyone may start them. He gives himself rights on JAAA, takes off its transfer rules and moves the holders' tokens to himself.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the market value of JAAA alone, 334,127,526 tokens at $1.0628 (DefiLlama), an upper bound. Root's other tokens aren't counted, among them JTRSY (13.6 million) and USHP (17.5 million). deJAAA wraps JAAA.
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- Who can stop it in the two days: nobody. Only this Safe can cancel the order, and the forged keys can first put new owners in the real ones' places, with no wait (swap-run). A single owner can pause Root, but executeScheduledRely doesn't ask whether it is paused.
- The run also minted CFG, Centrifuge's own token. It didn't get the 3.5 million USDT of the contract `0x987e6723` out.
- JAAA stands for shares of a fund off chain; its manager could refuse to pay a thief. The tokens would still be gone from the holders' accounts.
- Each key-seen check names a transaction whose signatures show an owner's public key.
- Holders: 22. Grove's contract has 37.4%, Aave Horizon's deposits 22.2%, and `0x5d2c428e` 31.4%. The fund's manager issued tokens to that account with no payment there, and later took 152 million back and cancelled them.

### History

- 2026-12-31: found by reading who holds the rights to move what contracts hold (#209).
- 2027-01-01: `whose` emptied: the holders were read, and one of them isn't known (#7105).

### Questions

- Whose tokens does `0x5d2c428e` hold: an investor's who pays off chain, or the fund manager's? The answer decides between `users` and `mixed`.
- 2027-01-01: the card counted on this Safe's real owners to cancel. The same forged keys can replace them first (#6869).
