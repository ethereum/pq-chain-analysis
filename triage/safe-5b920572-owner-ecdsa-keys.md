---
id: safe-5b920572-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-13 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can disable the modules and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b9205728b797c0ee826234ac1371f6eaec95b70#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1704619
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the modules, or give them post-quantum members; then swap each owner for a post-quantum signer contract."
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "getOwners()(address[])"
  is: ["0xbad8708c9d089f3dd3a4ba9e68c46eb16a490de9", "0x7adbc206f8eae56406f489c8769c19365b096f60", "0xbf7a61f1367787290dd00f38732c7a49cdb2797b", "0xa4d9f9937678c87c2688990858011acf4c34dbaa", "0xe11485692ff72a903cf9c4740d8f2a242e861350", "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46", "0x612b67725e278252b37f73010014f2229acfa5fe", "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x954c6cedd23f08846e050228befcc3c64cd0183d", "0x0aa2616f5cd4181cdef9dc3c33f25bf03c62727c", "0x24d574c15d50ab44261a5913a2129673bc8476b1"]
  says: "the thirteen owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbad8708c9d089f3dd3a4ba9e68c46eb16a490de9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7adbc206f8eae56406f489c8769c19365b096f60"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbf7a61f1367787290dd00f38732c7a49cdb2797b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa4d9f9937678c87c2688990858011acf4c34dbaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe11485692ff72a903cf9c4740d8f2a242e861350"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x612b67725e278252b37f73010014f2229acfa5fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x11d9e6411c54b9ff6e06bf6c4fc10c820900e55b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x954c6cedd23f08846e050228befcc3c64cd0183d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x0aa2616f5cd4181cdef9dc3c33f25bf03c62727c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x24d574c15d50ab44261a5913a2129673bc8476b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10-need
  call: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xeae548564aaa3822213284011a0c68f200fb7795", "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "two modules are enabled: a Zodiac Delay module, the Allowance Module"
  for: [what, action, notes]
- id: delay-members
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x75fcf1c32fa6127027cb7d376881f41fb78fdb7d"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0x75fcf1c32fa6127027cb7d376881f41fb78fdb7d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "0x75fcf1c3 is a Safe that acts on four owner approvals"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0x75fcf1c32fa6127027cb7d376881f41fb78fdb7d"
  fn: "getOwners()(address[])"
  is: ["0xf19e45c7b808a8c583fcd51677d28081cb15c9d5", "0xbf7a61f1367787290dd00f38732c7a49cdb2797b", "0x7ea59c87ed22450f40e5955aa56df4ebb0489128", "0x6d679a9d9fb07f273360e77f84b9369483cf1e20", "0x271c28e61a5031b57cc0bfcfa548f1d660f668d2", "0x996758dd3bc2a980e96d9c1048d03b8a4d116c4d", "0x0a4334ba7b4e18d221949d1b9762df0441730d41", "0x67c1414e399f0e12359b32051a4f163c6119fc81", "0xfef49d5c7b8bfe0bedbc7d825dc7c1888486f7fa", "0x7adbc206f8eae56406f489c8769c19365b096f60"]
  says: "the ten owners of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xeae548564aaa3822213284011a0c68f200fb7795"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xeae548564aaa3822213284011a0c68f200fb7795"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  fn: "owner()(address)"
  is: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  fn: "target()(address)"
  is: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  data: "0x468721a7000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x75fcf1c32fa6127027cb7d376881f41fb78fdb7d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x75fcf1c3 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xeae548564aaa3822213284011a0c68f200fb7795"
  data: "0x468721a7000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70", 0, 50]
  is: [["0x8280f5c5a589ce4af6705535691d976fd8b395fe"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  call: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "0x8280f5c5 is a Safe that acts on four owner approvals"
  for: [what, action, notes]
- id: allow-delegate-1-owners
  call: "0x8280f5c5a589ce4af6705535691d976fd8b395fe"
  fn: "getOwners()(address[])"
  is: ["0x95715586826d0488cd31a6bc5c928f3b27df0673", "0x0aa2616f5cd4181cdef9dc3c33f25bf03c62727c", "0xaaf6edcdde9239e9151a7c29489c5afb64e46f7c", "0x954c6cedd23f08846e050228befcc3c64cd0183d", "0xc621bf8f10386c5a21f7c0682d3f35adfc88f329", "0x24d574c15d50ab44261a5913a2129673bc8476b1", "0xe11485692ff72a903cf9c4740d8f2a242e861350", "0x53b475f876a73122be903aa8d5c6e3ad0e230db8", "0x612b67725e278252b37f73010014f2229acfa5fe", "0x58e68ac51e22fc4b40ecdf9b31154039dfdead46"]
  says: "the ten owners of that Safe"
  for: [what, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 43200, 29955031, 1]
  says: "0x8280f5c5 may send 50 ETH every 30 days"
  for: [what, action, notes]
- id: allow-1-wbtc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"]
  is: [100000000, 0, 43200, 29937570, 1]
  says: "0x8280f5c5 may send 1 WBTC every 30 days"
  for: [what, action, notes]
- id: allow-1-cusdcv3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70", "0x8280f5c5a589ce4af6705535691d976fd8b395fe", "0xc3d688b66703497daa19211eedff47f25384cdc3"]
  is: [100000000000, 0, 43200, 29937570, 1]
  says: "0x8280f5c5 may send 100,000 cUSDCv3 every 30 days"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eae548564aaa3822213284011a0c68f200fb7795"
  from: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: module-off-2
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0xe009cfde000000000000000000000000eae548564aaa3822213284011a0c68f200fb7795000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70"]
  is: 2340396364676
  says: "the Safe holds 2,340,396 cUSDCv3"
  for: [what, evidence-3]
- id: taken
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000220ea7e7384000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b111b68eba86fa3003f5567a7fc6e616f3fc23a8a5e7df9a125501b2653874e272fa3a3050369ee4e47b754c04cb8daf7cae22fb2e6615dae07b672062b6a0671cd92d9c2cfed2e56a61684dbe41ba0508278e70bd98534cf2b1287c644e8419456804a3c7a7f879246db8b6aace3acc2174ea69aa1afc685d9bec5d96878a57ec1c53472805b3498b9a91bcb0495c44eae81ac06a034fb53a2acaacab23b2bc9f665beabf45ff2e2f8e9fd61048c938e580cb18f3990cb55749c6f75562a810b5f71b8a7c31ea2b037ebe625cdb59865f382007e12973433fea9aab4e07d70c8f4a3275b35be41a206ab2b365c2e72551f78732ee7aaaaf98367bab5db7ff3b32997b1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b9205728b797c0ee826234ac1371f6eaec95b70":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the cUSDCv3 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000220ea7e7384000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b111b68eba86fa3003f5567a7fc6e616f3fc23a8a5e7df9a125501b2653874e272fa3a3050369ee4e47b754c04cb8daf7cae22fb2e6615dae07b672062b6a0671cd92d9c2cfed2e56a61684dbe41ba0508278e70bd98534cf2b1287c644e8419456804a3c7a7f879246db8b6aace3acc2174ea69aa1afc685d9bec5d96878a57ec1c53472805b3498b9a91bcb0495c44eae81ac06a034fb53a2acaacab23b2bc9f665beabf45ff2e2f8e9fd61048c938e580cb18f3990cb55749c6f75562a810b5f71b8a7c31ea2b037ebe625cdb59865f382007e12973433fea9aab4e07d70c8f4a3275b35be41a206ab2b365c2e72551f78732ee7aaaaf98367bab5db7ff3b32997b1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000220ea7e7384000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b111b68eba86fa3003f5567a7fc6e616f3fc23a8a5e7df9a125501b2653874e272fa3a3050369ee4e47b754c04cb8daf7cae22fb2e6615dae07b672062b6a0671cd92d9c2cfed2e56a61684dbe41ba0508278e70bd98534cf2b1287c644e8419456804a3c7a7f879246db8b6aace3acc2174ea69aa1afc685d9bec5d96878a57ec1c53472805b3498b9a91bcb0495c44eae81ac06a034fb53a2acaacab23b2bc9f665beabf45ff2e2f8e9fd61048c938e580cb18f3990cb55749c6f75562a810b5f71b8a7c31ea2b037ebe625cdb59865f382007e12973433fea9aab4e07d70c8f4a3275b35be41a206ab2b365c2e72551f78732ee7aaaaf98367bab5db7ff3b32997b1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b9205728b797c0ee826234ac1371f6eaec95b70":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bad8708c9d089f3dd3a4ba9e68c46eb16a490de9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bad8708c9d089f3dd3a4ba9e68c46eb16a490de9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5b9205728b797c0ee826234ac1371f6eaec95b70"]
  is: 1108128119986150696563
  says: "the Safe holds 1,108 ETH"
  for: [what, notes]
- id: taken-2
  call: "0x5b9205728b797c0ee826234ac1371f6eaec95b70"
  data: "0x6a761202000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000003c125dee0353f3e67300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047e4bcce1904f7616ee83ce0ed5cf7bae454f50e24870b0e5c4616a32fc8a75e7078e03acf0991a94b35250977d4a8ce21250cf9c7ffb44a79c743c8cae57f5b01ced010f19de98a36737dd824599602f776bc28aa981d8fb6f22d1375bad11ba78169e900c9da30fcda09af530c205e93b7e526ea98b432581866a2150e3443b0e1c479316466bed9587b0cd1f096b3e64057a9a89939722fbe0bfd40ccb6e8e6fd65ddf30d3927e6a29b19a24863a45930670cea1abd20d9c6c350f6700b5f1980e1bc2022e3f9607132d90a45d33d151b068bb476b9ccd196f3d36f2ee71298d2d3e44672a78236db95aba4e546560a4409a3e7e5df3272a0e74dbb10d4c446617cf1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b9205728b797c0ee826234ac1371f6eaec95b70":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 1,108 ETH to a stranger"
  for: [what, notes]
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

This Safe obeys four of its thirteen owners; twelve are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,340,396 cUSDCv3 and 1,108 ETH. Two other Safes (4 of 10 each) can also act: one queues anything, after 28 days, one sends fixed sums a month.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5b9205728b797c0ee826234ac1371f6eaec95b70#readProxyContract) needs four of its thirteen owners; twelve are keys and one is itself a Safe.
- In a simulation, four test keys in the owners' places make the Safe send all its [cUSDCv3](https://etherscan.io/address/0xc3d688b66703497daa19211eedff47f25384cdc3?a=0x5b9205728b797c0ee826234ac1371f6eaec95b70) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x5b9205728b797c0ee826234ac1371f6eaec95b70: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 1,108.13 ETH + 2 priced tokens = $1,704,619
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- Delay module 0xeae54856: another Safe (4 of 10) can queue any transaction. It waits 28 days, in which the Safe can skip it.
- Allowance Module: 0x8280f5c5 (a Safe) may send 50 ETH every 30 days; 0x8280f5c5 (a Safe) may send 1 WBTC every 30 days; 0x8280f5c5 (a Safe) may send 100,000 cUSDCv3 every 30 days.
- The modules are separate key sets: changing this Safe's owners does not close them. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,340,396 cUSDCv3 ($2.3M), 1,108 ETH ($1.7M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
