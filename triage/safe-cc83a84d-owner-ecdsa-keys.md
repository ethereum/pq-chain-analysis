---
id: safe-cc83a84d-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-11 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can disable the modules and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc83a84db062c48f755b7048e1127674240ef68a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4394002
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable both modules, or give them post-quantum members; then swap each owner for a post-quantum signer contract."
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  fn: "getOwners()(address[])"
  is: ["0xbf7a61f1367787290dd00f38732c7a49cdb2797b", "0x24d574c15d50ab44261a5913a2129673bc8476b1", "0x7ea59c87ed22450f40e5955aa56df4ebb0489128", "0x6d679a9d9fb07f273360e77f84b9369483cf1e20", "0x7adbc206f8eae56406f489c8769c19365b096f60", "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b", "0x8005eadab82a4da1d811ced29c2c5be3ffb1fb58", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0xb75edfa15d0400658955270101472c2c406f640c", "0x81a33bd7362539abcc5ed6cf86bda1ea00d6d643", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46"]
  says: "the eleven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbf7a61f1367787290dd00f38732c7a49cdb2797b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x24d574c15d50ab44261a5913a2129673bc8476b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7ea59c87ed22450f40e5955aa56df4ebb0489128"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6d679a9d9fb07f273360e77f84b9369483cf1e20"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7adbc206f8eae56406f489c8769c19365b096f60"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x8005eadab82a4da1d811ced29c2c5be3ffb1fb58"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xb75edfa15d0400658955270101472c2c406f640c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x81a33bd7362539abcc5ed6cf86bda1ea00d6d643"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8-need
  call: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  fn: "nonce()(uint256)"
  is: 14
  says: "the Safe has run 14 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe177bb03568b94e174516799ee4e7f5b2d7dc731", "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "two modules are enabled, a Zodiac Delay module and the Allowance Module"
  for: [what, action, notes]
- id: delay-members
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7c62405253f418b3040ae3b154ddd4221467dffb"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0x7c62405253f418b3040ae3b154ddd4221467dffb"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "0x7c624052 is a Safe that acts on four owner approvals"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0x7c62405253f418b3040ae3b154ddd4221467dffb"
  fn: "getOwners()(address[])"
  is: ["0xaaf6edcdde9239e9151a7c29489c5afb64e46f7c", "0xbf7a61f1367787290dd00f38732c7a49cdb2797b", "0x24d574c15d50ab44261a5913a2129673bc8476b1", "0x7ea59c87ed22450f40e5955aa56df4ebb0489128", "0x6d679a9d9fb07f273360e77f84b9369483cf1e20", "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b", "0x536ec6f57994f5d5b6260078d514b4043f1e0379", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46", "0x67c1414e399f0e12359b32051a4f163c6119fc81", "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa"]
  says: "the ten owners of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  fn: "txCooldown()(uint256)"
  is: 1814400
  says: "a queued transaction waits 1,814,400 seconds, 21 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  fn: "owner()(address)"
  is: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  fn: "target()(address)"
  is: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  data: "0x468721a70000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x7c62405253f418b3040ae3b154ddd4221467dffb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x7c624052 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xe177bb03568b94e174516799ee4e7f5b2d7dc731"
  data: "0x468721a70000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe0000000000000000000000000cc83a84db062c48f755b7048e1127674240ef68a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000008280f5c5a589ce4af6705535691d976fd8b395fe"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  call: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "this delegate is itself a Safe; the signatures it needs"
  for: [what, notes]
- id: allowance-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xcc83a84db062c48f755b7048e1127674240ef68a", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [50000000000000000000, 0, 43200, 29937588, 1]
  says: "0x8280f5c5 may send 50 stETH a month (30 days)"
  for: [what, action, notes]
- id: allowance-1-wbtc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xcc83a84db062c48f755b7048e1127674240ef68a", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"]
  is: [200000000, 0, 43200, 29937588, 1]
  says: "0x8280f5c5 may send 2 WBTC a month (30 days)"
  for: [what, action, notes]
- id: allowance-1-cusdcv3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xcc83a84db062c48f755b7048e1127674240ef68a", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0xc3d688b66703497daa19211eedff47f25384cdc3"]
  is: [100000000000, 0, 43200, 29937588, 1]
  says: "0x8280f5c5 may send 100,000 cUSDCv3 a month (30 days)"
  for: [what, action, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0xe009cfde000000000000000000000000e177bb03568b94e174516799ee4e7f5b2d7dc731000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: module-off-2
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e177bb03568b94e174516799ee4e7f5b2d7dc731"
  from: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcc83a84db062c48f755b7048e1127674240ef68a"]
  is: 5280000001
  says: "the Safe holds 52.80 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000013ab66801000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f7ee3fb9b40753de1875a310d73cf193d0f5d93c35b67541ec86e27a2514d1aa26a99a88854dcc7963a41646476be9b2bb84c61e2792e497d0b74f5bf79e99241c49a32d902ff88ddbf02d52a519a34c856a2d4f0e9e7d356307b7547b6cd8e35c3c6e53d1075a3cc459b55bc66cbc26c2b09869f04b7e555fcecfbe595d1e23251b1066a5d7efc547f476f7f94e1e2babc0b816902f5d504ba3b558d34a9ac51a783859172c3c6c104dcadb91cb764d02f3d53a976eabc37f0239e333915b542c8d1ccc65816a10def7cbfb929cb5284e63903168546a9e44342c6ac7b2a978272c411c75564c7376a894add28553b322a9e0a883fe86335554a7f55b1fef61a717fe1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcc83a84db062c48f755b7048e1127674240ef68a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000013ab66801000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f7ee3fb9b40753de1875a310d73cf193d0f5d93c35b67541ec86e27a2514d1aa26a99a88854dcc7963a41646476be9b2bb84c61e2792e497d0b74f5bf79e99241c49a32d902ff88ddbf02d52a519a34c856a2d4f0e9e7d356307b7547b6cd8e35c3c6e53d1075a3cc459b55bc66cbc26c2b09869f04b7e555fcecfbe595d1e23251b1066a5d7efc547f476f7f94e1e2babc0b816902f5d504ba3b558d34a9ac51a783859172c3c6c104dcadb91cb764d02f3d53a976eabc37f0239e333915b542c8d1ccc65816a10def7cbfb929cb5284e63903168546a9e44342c6ac7b2a978272c411c75564c7376a894add28553b322a9e0a883fe86335554a7f55b1fef61a717fe1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000013ab66801000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f7ee3fb9b40753de1875a310d73cf193d0f5d93c35b67541ec86e27a2514d1aa26a99a88854dcc7963a41646476be9b2bb84c61e2792e497d0b74f5bf79e99241c49a32d902ff88ddbf02d52a519a34c856a2d4f0e9e7d356307b7547b6cd8e35c3c6e53d1075a3cc459b55bc66cbc26c2b09869f04b7e555fcecfbe595d1e23251b1066a5d7efc547f476f7f94e1e2babc0b816902f5d504ba3b558d34a9ac51a783859172c3c6c104dcadb91cb764d02f3d53a976eabc37f0239e333915b542c8d1ccc65816a10def7cbfb929cb5284e63903168546a9e44342c6ac7b2a978272c411c75564c7376a894add28553b322a9e0a883fe86335554a7f55b1fef61a717fe1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcc83a84db062c48f755b7048e1127674240ef68a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bf7a61f1367787290dd00f38732c7a49cdb2797b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcc83a84db062c48f755b7048e1127674240ef68a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bf7a61f1367787290dd00f38732c7a49cdb2797b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "getOwners()(address[])"
  is: ["0xbad8708c9d089f3dd3a4ba9e68c46eb16a490de9", "0x7adbc206f8eae56406f489c8769c19365b096f60", "0xbf7a61f1367787290dd00f38732c7a49cdb2797b", "0xa4d9f9937678c87c2688990858011acf4c34dbaa", "0xe11485692ff72a903cf9c4740d8f2a242e861350", "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46", "0x612b67725e278252b37f73010014f2229acfa5fe", "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x954c6cedd23f08846e050228befcc3c64cd0183d", "0x0aa2616f5cd4181cdef9dc3c33f25bf03c62727c", "0x24d574c15d50ab44261a5913a2129673bc8476b1"]
  says: "Safe 0x5b920572 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: shared-2
  call: "0xef1b699775ed1615a1062ac4205f1c7f3aea9d67"
  fn: "getOwners()(address[])"
  is: ["0x7adbc206f8eae56406f489c8769c19365b096f60", "0x742d72a0741b307157f71debb88aace2b5de92ae", "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa", "0xf3d6ccbb0f41fef8313be6634eb1a580e23b919e", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46", "0xf8669f3a57f9f656705bfbd77a6a1ec552e245c3", "0x612b67725e278252b37f73010014f2229acfa5fe", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x54bbe05d02d29a02d86e2d7798157df9a2cfdba6", "0xf19e45c7b808a8c583fcd51677d28081cb15c9d5", "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b", "0x67c1414e399f0e12359b32051a4f163c6119fc81"]
  says: "Safe 0xef1b6997 has four of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xef1b699775ed1615a1062ac4205f1c7f3aea9d67"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-5b920572-owner-ecdsa-keys, safe-ef1b6997-owner-ecdsa-keys]
---

## What happens

This Safe obeys four of its eleven owners; ten are ECDSA keys. Whoever derives four can take all it holds, above all 52.80 WBTC. Two other Safes act through modules: 0x7c624052 queues anything, after 21 days; 0x8280f5c5 sends fixed sums monthly. Four of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcc83a84db062c48f755b7048e1127674240ef68a#readProxyContract) needs four of its eleven owners; ten are keys and one is itself a Safe.
- In a simulation, four test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0xcc83a84db062c48f755b7048e1127674240ef68a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xcc83a84db062c48f755b7048e1127674240ef68a: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 4.68 ETH + 5 priced tokens = $4,394,002
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- Delay module 0xe177bb03: another Safe (4 of 10) can queue any transaction. It waits 21 days, in which the Safe can skip it.
- The Allowance Module is another way in, with one delegate (checks allowance-…). Swapping the owners leaves the delegates their limits. The delegate 0x8280f5c5 is a Safe; who controls it is on no check here beyond its threshold. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: WBTC $2.54M, stETH $1.84M, ETH $7k, COMP $2k. `value.usd` doesn't count cUSDCv3 $789k, steCRV-gauge $164k. Prices outside our list: DefiLlama, at the block's time.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x5b920572 (safe-5b920572-owner-ecdsa-keys); 0xef1b6997 (safe-ef1b6997-owner-ecdsa-keys), $4.9M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Sixteen former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x00069d99 ($2.5M), 0x0833dd50 ($1.8M), 0xf0022c30 ($57k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: source and time of prices named (#7395).
