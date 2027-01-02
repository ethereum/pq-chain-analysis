---
id: gnosissafe-dc297ee7-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-49 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc297ee7be40259bbb6d75e16551c0c170fb20d1#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 197354
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  fn: "getOwners()(address[])"
  is: ["0xc89d1ed55bfbddf88c39de041240b4021eccf6ab", "0x171c53d55b1bcb725f660677d9e8bad7fd084282", "0xde6b2a06407575b98724818445178c1f5fd53361", "0xf2df969f59b2c86e4b230da88918cdebcfc4ccbc", "0x6f9bb7e454f5b3eb2310343f0e99269dc2bb8a1d", "0x3ec6732676db7996c1b34e64b0503f941025cb63", "0x11d67fa925877813b744abc0917900c2b1d6eb81", "0x8d945aca57cbe793507bccaba8cd77bfe117f255", "0x8d939149b0753bb8ddb0368641d001a775a789d8", "0xc8af118f910eb0f76a6459c948a7f259b569f4b0", "0xac159ba4e67ccd58949ae33f4c2f0b79b779e73f", "0xebaf2878df0a209134f97ce62920613f51c5a8c0", "0x82ad10d094b42be059e25a700a855fad363931ce", "0x4b1517759c0c0619aae876ad1626136a6f3bfd3b", "0x2528534964420e130911455592bfc7df731c6972", "0xa091010915829b13e0352b4f7ac47f04c5ec017f", "0xabd5247fffe5c1210f50992c4e58cc5ef018c39d", "0x90a6aa098d58ebadd67e31df69bd121a2c3af4c5", "0x8693e6286cd93682b21da4da2f79992dc35ba319", "0x18f85a0d435ee53b3141b9424b8868302729e294", "0xf86a18072b78f2e00fb32d93b93bf7b19ca11cd6", "0x8cf45a8b913448616916b2306cf65b9729397a07", "0x1e90ee0eefb2f5e8470fc5a2bccec85962be89e4", "0xc254466ffff3488e7a5c801bee56027ba4a475fe", "0x8d5ae25c9cd747b0c00a438f1dcb04dea523f222", "0x040c8c787f0ce14934c98f06ad630c7e27f221e8", "0xe8ada59aee55487d800fd6c68e1256b8f6a328d9", "0x975812288b763aaac4c2b01dac4781795e13cb8a", "0xb748856fa4b67d0c066bb5bed708732915d09e03", "0x2382eaffd2950ce0cedd98ed001bdbfb51fc3731", "0x1ea8745864d19ac23cdd97ce379d6c480b7a5eaa", "0xaa522c47cdf48701d1e59324c3b0ae564d68edc5", "0x9dca05df7a8bebb26d3c9694eb5aee5b73e277c7", "0x6613156aa8f043057d46acf9c8233d3f5c4ad5f8", "0xc21994c3bc1fd767f9fd95d00ff5dd2619658e40", "0x49fc9e8a8f372b964b77617f004fe63172544ede", "0xb9bfb44b952d8460fb3e1574fbdd39bb0cf36a6b", "0x29f51cdb9a33ceabbfac1358b34edb325576f8e1", "0xcb473ea846b1c5842e9bbf1413dbd9534d042684", "0x0488e63a9646370789d1a96ead04af651e8b8ea0", "0x0bc3333d241fd4c976e5b0f95b4cc097dbf0632c", "0xefcc7b2185e88e41e6fb6dc65e6728b02a6d5496", "0xf33ac6a7e2d550324f1d0db1eac8bdd4ebb1db27", "0xfa41500ce4b9b9fb1ef5978a5bd7d9a76eca7306", "0x4bfb308505c5e0907c9d7b94d761499410f571c0", "0x73051a64044fea61a6100eb0b55c9087be32cca3", "0x2326d4fb2737666dda96bd6314e3d4418246cfe8", "0xb72ed8401892466ea8af528c1af1d0524bc5e105", "0x5c9e30def85334e587cf36eb07bdd6a72bf1452d"]
  says: "the forty-nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc89d1ed55bfbddf88c39de041240b4021eccf6ab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x171c53d55b1bcb725f660677d9e8bad7fd084282"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xde6b2a06407575b98724818445178c1f5fd53361"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf2df969f59b2c86e4b230da88918cdebcfc4ccbc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6f9bb7e454f5b3eb2310343f0e99269dc2bb8a1d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3ec6732676db7996c1b34e64b0503f941025cb63"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x11d67fa925877813b744abc0917900c2b1d6eb81"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x8d945aca57cbe793507bccaba8cd77bfe117f255"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x8d939149b0753bb8ddb0368641d001a775a789d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xc8af118f910eb0f76a6459c948a7f259b569f4b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0xac159ba4e67ccd58949ae33f4c2f0b79b779e73f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0xebaf2878df0a209134f97ce62920613f51c5a8c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x82ad10d094b42be059e25a700a855fad363931ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-14
  code: "0x4b1517759c0c0619aae876ad1626136a6f3bfd3b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-15
  code: "0x2528534964420e130911455592bfc7df731c6972"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-16
  code: "0xa091010915829b13e0352b4f7ac47f04c5ec017f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-17
  code: "0xabd5247fffe5c1210f50992c4e58cc5ef018c39d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-18
  code: "0x90a6aa098d58ebadd67e31df69bd121a2c3af4c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-19
  code: "0x8693e6286cd93682b21da4da2f79992dc35ba319"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-20
  code: "0x18f85a0d435ee53b3141b9424b8868302729e294"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-21
  code: "0xf86a18072b78f2e00fb32d93b93bf7b19ca11cd6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-22
  code: "0x8cf45a8b913448616916b2306cf65b9729397a07"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-23
  code: "0x1e90ee0eefb2f5e8470fc5a2bccec85962be89e4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-24
  code: "0xc254466ffff3488e7a5c801bee56027ba4a475fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-25
  code: "0x8d5ae25c9cd747b0c00a438f1dcb04dea523f222"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-26
  code: "0x040c8c787f0ce14934c98f06ad630c7e27f221e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-27
  code: "0xe8ada59aee55487d800fd6c68e1256b8f6a328d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-28
  code: "0x975812288b763aaac4c2b01dac4781795e13cb8a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-29
  code: "0xb748856fa4b67d0c066bb5bed708732915d09e03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-30
  code: "0x2382eaffd2950ce0cedd98ed001bdbfb51fc3731"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-31
  code: "0x1ea8745864d19ac23cdd97ce379d6c480b7a5eaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-32
  code: "0xaa522c47cdf48701d1e59324c3b0ae564d68edc5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-33
  code: "0x9dca05df7a8bebb26d3c9694eb5aee5b73e277c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-34
  code: "0x6613156aa8f043057d46acf9c8233d3f5c4ad5f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-35
  code: "0xc21994c3bc1fd767f9fd95d00ff5dd2619658e40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-36
  code: "0x49fc9e8a8f372b964b77617f004fe63172544ede"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-37
  code: "0xb9bfb44b952d8460fb3e1574fbdd39bb0cf36a6b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-38
  code: "0x29f51cdb9a33ceabbfac1358b34edb325576f8e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-39
  code: "0xcb473ea846b1c5842e9bbf1413dbd9534d042684"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-40
  code: "0x0488e63a9646370789d1a96ead04af651e8b8ea0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-41
  code: "0x0bc3333d241fd4c976e5b0f95b4cc097dbf0632c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-42
  code: "0xefcc7b2185e88e41e6fb6dc65e6728b02a6d5496"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-43
  code: "0xf33ac6a7e2d550324f1d0db1eac8bdd4ebb1db27"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-44
  code: "0xfa41500ce4b9b9fb1ef5978a5bd7d9a76eca7306"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-45
  code: "0x4bfb308505c5e0907c9d7b94d761499410f571c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-46
  code: "0x73051a64044fea61a6100eb0b55c9087be32cca3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-47
  code: "0x2326d4fb2737666dda96bd6314e3d4418246cfe8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-48
  code: "0xb72ed8401892466ea8af528c1af1d0524bc5e105"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-49
  code: "0x5c9e30def85334e587cf36eb07bdd6a72bf1452d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4579a27af00a62c0eb156349f31b345c08386419"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"]
  is: 641640038628895414177322
  says: "the Safe holds 641,640 aEthsUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000004877224bc9ca65413ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414698637233785f17a2e55a602399de9be70d59aeb0d580d9592c42e6263433812db201b1f40c1d4b00a9218c07c82a2a1a494a1cf11b70b018daed2eea75ce2a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 21,388 of the aEthsUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000004877224bc9ca65413ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414698637233785f17a2e55a602399de9be70d59aeb0d580d9592c42e6263433812db201b1f40c1d4b00a9218c07c82a2a1a494a1cf11b70b018daed2eea75ce2a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c89d1ed55bfbddf88c39de041240b4021eccf6ab000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdc297ee7be40259bbb6d75e16551c0c170fb20d1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c89d1ed55bfbddf88c39de041240b4021eccf6ab000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1 of 49 owners, all ECDSA (one 7702-delegated); run moves aEthsUSDe within the debt; whose: owners 98.8%, untied 1.2% is above the 1% line"
  claims: "7d064925633fde944083a3d80f9670f320b02f2050bdbd2ef8a98bb474e6f250"
related: []
---

## What happens

This Safe runs any transaction that one of its forty-nine owners signs. All forty-nine owners are ECDSA keys. A quantum attacker who derives one of them can take all it holds, above all 641,640 aEthsUSDe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdc297ee7be40259bbb6d75e16551c0c170fb20d1#readProxyContract) needs one of its forty-nine owners; one of them carries an EIP-7702 delegation.
- In a simulation, one test key in the owner's place makes the Safe send 21,388 [aEthsUSDe](https://etherscan.io/address/0x4579a27af00a62c0eb156349f31b345c08386419?a=0xdc297ee7be40259bbb6d75e16551c0c170fb20d1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xdc297ee7be40259bbb6d75e16551c0c170fb20d1: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $197,354, of it $197,354 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: aEthsUSDe $812k, aEthUSDe $795k. It owes $1.41M.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x11d67fa9 paid in $200k; the owners took out nothing. No owner was ever removed. Of what it holds today, about 99% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x8353d558 ($19k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
