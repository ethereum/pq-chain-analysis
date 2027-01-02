---
id: safe-d995cf99-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd995cf995fbe2bf2304df2b94c9a7325f04f252e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1222077
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  fn: "getOwners()(address[])"
  is: ["0xc563c14c111e14fa04b575047de30a26d988026f", "0x8550f5e727d6b60a92884556b281a337629d4f2d", "0x386b05f9e603998a65614c77000211f5936f3d7d", "0xa992c9b28879c5647b921898d6669e9bdae0e8a6"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc563c14c111e14fa04b575047de30a26d988026f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8550f5e727d6b60a92884556b281a337629d4f2d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x386b05f9e603998a65614c77000211f5936f3d7d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa992c9b28879c5647b921898d6669e9bdae0e8a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  fn: "nonce()(uint256)"
  is: 96
  says: "the Safe has run 96 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", 0, 50]
  is: [["0xa992c9b28879c5647b921898d6669e9bdae0e8a6", "0x386b05f9e603998a65614c77000211f5936f3d7d", "0x8550f5e727d6b60a92884556b281a337629d4f2d", "0xc563c14c111e14fa04b575047de30a26d988026f"], 0]
  says: "four accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xa992c9b28879c5647b921898d6669e9bdae0e8a6"
  is: empty
  says: "0xa992c9b2 has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0xa992c9b28879c5647b921898d6669e9bdae0e8a6", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000000, 0, 1440, 29975918, 6]
  says: "0xa992c9b2 may send 10,000 USDC a day"
  for: [what, action, notes]
- id: allow-1-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0xa992c9b28879c5647b921898d6669e9bdae0e8a6", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [10000000000, 0, 1440, 29975918, 5]
  says: "0xa992c9b2 may send 10,000 USDT a day"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0x386b05f9e603998a65614c77000211f5936f3d7d"
  is: empty
  says: "0x386b05f9 has no code: a plain key"
  for: [what, action, notes]
- id: allow-2-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0x386b05f9e603998a65614c77000211f5936f3d7d", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [10000000000, 0, 1440, 29975707, 7]
  says: "0x386b05f9 may send 10,000 USDT a day"
  for: [what, action, notes]
- id: allow-2-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0x386b05f9e603998a65614c77000211f5936f3d7d", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000000, 10000000000, 1440, 29975707, 3]
  says: "0x386b05f9 may send 10,000 USDC a day"
  for: [what, action, notes]
- id: allow-delegate-3
  code: "0x8550f5e727d6b60a92884556b281a337629d4f2d"
  is: empty
  says: "0x8550f5e7 has no code: a plain key"
  for: [what, action, notes]
- id: allow-3-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0x8550f5e727d6b60a92884556b281a337629d4f2d", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [10000000000, 0, 1440, 29975175, 17]
  says: "0x8550f5e7 may send 10,000 USDT a day"
  for: [what, action, notes]
- id: allow-3-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0x8550f5e727d6b60a92884556b281a337629d4f2d", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000000, 0, 1440, 29975180, 3]
  says: "0x8550f5e7 may send 10,000 USDC a day"
  for: [what, action, notes]
- id: allow-delegate-4
  code: "0xc563c14c111e14fa04b575047de30a26d988026f"
  is: empty
  says: "0xc563c14c has no code: a plain key"
  for: [what, action, notes]
- id: allow-4-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0xc563c14c111e14fa04b575047de30a26d988026f", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [10000000000, 0, 1440, 29975175, 6]
  says: "0xc563c14c may send 10,000 USDT a day"
  for: [what, action, notes]
- id: allow-4-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e", "0xc563c14c111e14fa04b575047de30a26d988026f", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000000, 0, 1440, 29975180, 1]
  says: "0xc563c14c may send 10,000 USDC a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"]
  is: 1001241839562
  says: "the Safe holds 1,001,242 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e91eaa07ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecec5142ceaffe73e83e428c829fdc86b6a36ea9a3c64547592fce37e5524b896c52d16ca794a4d320681153d2cfeb2c552cf1be3a92f6ef845b004f08e272d91b9dfd823d776e7ca7058ef793066aa7d4a35903edb7a5f92a41c6a57e3b43c69f6c40ff51ea456a98a24c836fe4a093639943a8679152ff1cb10a6359cec0ed281c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e91eaa07ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecec5142ceaffe73e83e428c829fdc86b6a36ea9a3c64547592fce37e5524b896c52d16ca794a4d320681153d2cfeb2c552cf1be3a92f6ef845b004f08e272d91b9dfd823d776e7ca7058ef793066aa7d4a35903edb7a5f92a41c6a57e3b43c69f6c40ff51ea456a98a24c836fe4a093639943a8679152ff1cb10a6359cec0ed281c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e91eaa07ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecec5142ceaffe73e83e428c829fdc86b6a36ea9a3c64547592fce37e5524b896c52d16ca794a4d320681153d2cfeb2c552cf1be3a92f6ef845b004f08e272d91b9dfd823d776e7ca7058ef793066aa7d4a35903edb7a5f92a41c6a57e3b43c69f6c40ff51ea456a98a24c836fe4a093639943a8679152ff1cb10a6359cec0ed281c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c563c14c111e14fa04b575047de30a26d988026f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c563c14c111e14fa04b575047de30a26d988026f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"]
  is: 100050177646
  says: "the Safe holds 100,050 aEthUSDC"
  for: [what, notes]
- id: taken-2
  call: "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000174b748e6e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b507fd64ece519554d925e9c82f0ebe07bdad272ffed7aa2570bea024ad798e64bbb9d03ee4a6660f2d6c247788cd97abb3557ad578c9c9ea0bdda68cc39c6b91b6a4f5e1a482e77210d0a1cd6f7a85aee6d3f4962dfda61cf684332787aca8284162340855692b984cd21fe30c3991ac63d73a7dcc7e445452ed7fd74cf2b6f1b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd995cf995fbe2bf2304df2b94c9a7325f04f252e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 100,050 aEthUSDC to a stranger"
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

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,001,242 aEthUSDT and 100,050 aEthUSDC. Each owner alone can also send 10,000 USDC and 10,000 USDT a day, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd995cf995fbe2bf2304df2b94c9a7325f04f252e#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0xd995cf995fbe2bf2304df2b94c9a7325f04f252e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xd995cf995fbe2bf2304df2b94c9a7325f04f252e: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.02 ETH + 2 priced tokens = $1,222,077, of it $1,100,275 on deposit, net of debt
- Allowance Module: 0xa992c9b2 (a key) may send 10,000 USDC a day; 0xa992c9b2 (a key) may send 10,000 USDT a day; 0x386b05f9 (a key) may send 10,000 USDT a day; 0x386b05f9 (a key) may send 10,000 USDC a day; 0x8550f5e7 (a key) may send 10,000 USDT a day; 0x8550f5e7 (a key) may send 10,000 USDC a day; 0xc563c14c (a key) may send 10,000 USDT a day; 0xc563c14c (a key) may send 10,000 USDC a day.
- The four delegates are the four owners. The module keeps obeying those keys when the owners change, so it has to be disabled too. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,001,242 aEthUSDT ($1.0M), 100,050 aEthUSDC ($0.1M), 91,918 USDC ($92k), 29,902 USDT ($30k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0xd1353d4f left $36k and 0x4887096a left $20k, and each was an owner before. Other accounts left $5.9M, the largest 0xe01c425c with $2.0M, and nothing shows whose that is. The owners and those accounts brought about 1% of all that came in, too little to call part of the Safe the owners' own.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` back to open: the owners' part is under 1% (#6715).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
