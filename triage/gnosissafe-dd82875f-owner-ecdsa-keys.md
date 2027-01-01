---
id: gnosissafe-dd82875f-owner-ecdsa-keys
format: 2
title: "Eight forged owner keys can empty the Safe that holds USD0's reserve"
status: candidate
severity: MEDIUM
justification: "Eight forged owner keys move the reserve behind USD0; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  name: "GnosisSafe"
  project: usual
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd82875f0840aad58a455a70b88eed9f59cec7c7#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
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
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "getThreshold()(uint256)"
  is: 8
  says: "eight owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "getOwners()(address[])"
  is: ["0xebc9b8f11da82cc17ffec763de7eb1daa735bb3c", "0xda1a7e2d400f09292f22d02343e9bf8445eaa71c", "0x8d08338c592cf18c586c43d6b567cb938614f6b8", "0x6bc737ad5213ea26a3a1bb73431598af2167cdbd", "0xd09c7955c38b9acdc293e006bd5d0c059a57699a", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0x0bb03bdf016c9f99aae32fb2da303e79a9e6fec7", "0x533c0b7959eb6f042e19ca40700a7af22f69e2d8", "0x72e581d9ac8e98e7732d6e656636db0c61702fc0", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x3b9eaf01facee23846cea722a92e853bee064d69", "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52", "0x1f7f8786d8699cc4d722aeaed5797a6d8a6815d5", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0x2881eddf8635e6dde17d971ff05f934b67aa9ad1"]
  says: "the fifteen owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xebc9b8f11da82cc17ffec763de7eb1daa735bb3c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xda1a7e2d400f09292f22d02343e9bf8445eaa71c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8d08338c592cf18c586c43d6b567cb938614f6b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6bc737ad5213ea26a3a1bb73431598af2167cdbd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd09c7955c38b9acdc293e006bd5d0c059a57699a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x0bb03bdf016c9f99aae32fb2da303e79a9e6fec7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x533c0b7959eb6f042e19ca40700a7af22f69e2d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x72e581d9ac8e98e7732d6e656636db0c61702fc0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x3b9eaf01facee23846cea722a92e853bee064d69"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x1f7f8786d8699cc4d722aeaed5797a6d8a6815d5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-14
  code: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-15
  code: "0x2881eddf8635e6dde17d971ff05f934b67aa9ad1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "nonce()(uint256)"
  is: 26
  says: "the Safe has run 26 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xfe7c47895edb12a990b311df33b90cfea1d44c24"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd82875f0840aad58a455a70b88eed9f59cec7c7"]
  is: 444700000000000000000000000
  says: "the Safe holds 444,700,000 U0R"
  for: [what, evidence-3]
- id: taken
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  data: "0x6a761202000000000000000000000000fe7c47895edb12a990b311df33b90cfea1d44c240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000016fd8e34e22952ff9800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000208d5d3841d185f533de0e7f494ed7d5732d357873179f60045a4ba2daa43be037c123f97c3d00fb345091b9189c6df589d2a085840da1750e003172c7b4cbb4b9b1bde481274a475cd85c4449bda675737714e8953535e10a8b736ef85925f65524048d7e1e6e9a1f5ffa27fb8d0a10a35b2c3323ab7d73f0a071854df41062045821cba974f9eb424461b8166d5d33182ed053fb7df66cb76539c1bea274c921f8c933789134f1db98d7b96d7a9fe7bb85e0417edbfd4a1efcffe8d2848dfa9dd68421c802766e304f0b31fcedaf5d01944a1cc28194cf9d6167f5a65c76acf077a1e3a47e5157d26baed0fb03796e7eb8de8c89f91cd026045928857afee6332afd8b01b31163b847c794a2350af59e1165bb4f9d124235b547545c659c9756c7ac23f7f4dd28943b0d954060f0a8613427167d9cee2affc19c1a01871f745678c1f44a61b2290fb9f49e9affc7730ad9c8ef19d6db7c849bbbd538e011ec889823c1cc768155b2f72aea4186240bedde8973188aa17aab8985598d5c79044e14231909bbc1b0e51f5ae7485f3be447088f118381abe330a931c616ed1d852ee613cfcd38494330b6543f45b2b0fa4908544515934dbcf316ff43b7330d472bf6909b49486e31b1b77c2468f2ae271c3e9232e14a0081e94f6d035cb04194a31cedb26a8be534f7c3b09535552f75fa48463504c9508094d90ae13fec36c1b4d6ac0e63ef7ac561c000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdd82875f0840aad58a455a70b88eed9f59cec7c7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6f42c169476e56af46b41f5534925ca0e6b78b043f44e06dcfc5f3bd89762dc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with eight test keys set as owners, their signatures send all of the U0R to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  data: "0x6a761202000000000000000000000000fe7c47895edb12a990b311df33b90cfea1d44c240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000016fd8e34e22952ff9800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000208d5d3841d185f533de0e7f494ed7d5732d357873179f60045a4ba2daa43be037c123f97c3d00fb345091b9189c6df589d2a085840da1750e003172c7b4cbb4b9b1bde481274a475cd85c4449bda675737714e8953535e10a8b736ef85925f65524048d7e1e6e9a1f5ffa27fb8d0a10a35b2c3323ab7d73f0a071854df41062045821cba974f9eb424461b8166d5d33182ed053fb7df66cb76539c1bea274c921f8c933789134f1db98d7b96d7a9fe7bb85e0417edbfd4a1efcffe8d2848dfa9dd68421c802766e304f0b31fcedaf5d01944a1cc28194cf9d6167f5a65c76acf077a1e3a47e5157d26baed0fb03796e7eb8de8c89f91cd026045928857afee6332afd8b01b31163b847c794a2350af59e1165bb4f9d124235b547545c659c9756c7ac23f7f4dd28943b0d954060f0a8613427167d9cee2affc19c1a01871f745678c1f44a61b2290fb9f49e9affc7730ad9c8ef19d6db7c849bbbd538e011ec889823c1cc768155b2f72aea4186240bedde8973188aa17aab8985598d5c79044e14231909bbc1b0e51f5ae7485f3be447088f118381abe330a931c616ed1d852ee613cfcd38494330b6543f45b2b0fa4908544515934dbcf316ff43b7330d472bf6909b49486e31b1b77c2468f2ae271c3e9232e14a0081e94f6d035cb04194a31cedb26a8be534f7c3b09535552f75fa48463504c9508094d90ae13fec36c1b4d6ac0e63ef7ac561c000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  data: "0x6a761202000000000000000000000000fe7c47895edb12a990b311df33b90cfea1d44c240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000016fd8e34e22952ff9800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000208d5d3841d185f533de0e7f494ed7d5732d357873179f60045a4ba2daa43be037c123f97c3d00fb345091b9189c6df589d2a085840da1750e003172c7b4cbb4b9b1bde481274a475cd85c4449bda675737714e8953535e10a8b736ef85925f65524048d7e1e6e9a1f5ffa27fb8d0a10a35b2c3323ab7d73f0a071854df41062045821cba974f9eb424461b8166d5d33182ed053fb7df66cb76539c1bea274c921f8c933789134f1db98d7b96d7a9fe7bb85e0417edbfd4a1efcffe8d2848dfa9dd68421c802766e304f0b31fcedaf5d01944a1cc28194cf9d6167f5a65c76acf077a1e3a47e5157d26baed0fb03796e7eb8de8c89f91cd026045928857afee6332afd8b01b31163b847c794a2350af59e1165bb4f9d124235b547545c659c9756c7ac23f7f4dd28943b0d954060f0a8613427167d9cee2affc19c1a01871f745678c1f44a61b2290fb9f49e9affc7730ad9c8ef19d6db7c849bbbd538e011ec889823c1cc768155b2f72aea4186240bedde8973188aa17aab8985598d5c79044e14231909bbc1b0e51f5ae7485f3be447088f118381abe330a931c616ed1d852ee613cfcd38494330b6543f45b2b0fa4908544515934dbcf316ff43b7330d472bf6909b49486e31b1b77c2468f2ae271c3e9232e14a0081e94f6d035cb04194a31cedb26a8be534f7c3b09535552f75fa48463504c9508094d90ae13fec36c1b4d6ac0e63ef7ac561c000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdd82875f0840aad58a455a70b88eed9f59cec7c7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ebc9b8f11da82cc17ffec763de7eb1daa735bb3c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ebc9b8f11da82cc17ffec763de7eb1daa735bb3c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xe4880249745eac5f1ed9d8f7df844792d560e750"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd82875f0840aad58a455a70b88eed9f59cec7c7"]
  is: 3419739010455
  says: "the Safe holds 34,197,390 USTBL"
  for: [what, notes]
- id: usd0-reserve
  call: "0x0594cb5ca47efe1ff25c7b8b43e221683b4db34c"
  fn: "getContract(bytes32)(address)"
  args: ["0x3c74554757c1203534218042b8d76bc79e3c883a6630fe8cc9cc4374e80f3864"]
  is: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  says: "Usual's registry names this Safe as CONTRACT_TREASURY"
  for: [what, project, whose, justification, notes]
- id: usd0-token
  call: "0x0594cb5ca47efe1ff25c7b8b43e221683b4db34c"
  fn: "getContract(bytes32)(address)"
  args: ["0x99fc6866b8a0382ea875d05d6adb7080c9f332c7f87adc01f2bd8c1dc2991c77"]
  is: "0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5"
  says: "the same registry names USD0 as CONTRACT_USD0"
  for: [what, project, whose, notes]
- id: usd0-minter
  call: "0x0594cb5ca47efe1ff25c7b8b43e221683b4db34c"
  fn: "getContract(bytes32)(address)"
  args: ["0x4f356db52a3dddcbe89571733c0bddda11f57a673d3425aed25dc4cd8c7139fa"]
  is: "0xde6e1f680c4816446c8d515989e2358636a38b04"
  says: "and the contract that mints and redeems USD0 as CONTRACT_DAO_COLLATERAL"
  for: [what, whose, notes]
- id: usd0-minter-code
  storage: "0xde6e1f680c4816446c8d515989e2358636a38b04"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000eec861d49f15f585d6bb4301fc4f89bce22af4e"
  says: "the code that contract runs, cited below"
  for: [whose, notes]
- id: usd0-in
  source: "0x0eec861d49f15f585d6bb4301fc4f89bce22af4e"
  file: src/daoCollateral/DaoCollateral.sol
  lines: [425, 427]
  has: safeTransferFrom(msg.sender, $.treasury, amount);
  says: "whoever mints USD0 pays the collateral into the treasury"
  for: [what, whose, justification, notes]
- id: usd0-out
  source: "0x0eec861d49f15f585d6bb4301fc4f89bce22af4e"
  file: src/daoCollateral/DaoCollateral.sol
  line: 549
  has: safeTransferFrom($.treasury, msg.sender, returnedCollateral);
  says: "whoever redeems USD0 is paid out of the treasury"
  for: [what, whose, justification, notes]
- id: usd0-supply
  call: "0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5"
  fn: "totalSupply()(uint256)"
  is: 534228804527280679790628228
  says: "534,228,804 USD0 exist"
  for: [what, whose, notes]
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

This Safe holds the reserve behind the 534,228,804 USD0 in circulation: minters pay in here and redeemers are paid from here. It runs any transaction that eight of its fifteen ECDSA owners sign. A quantum attacker who derives eight keys can take the reserve, above all 444,700,000 U0R.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdd82875f0840aad58a455a70b88eed9f59cec7c7#readProxyContract) needs eight of its fifteen owners, none with code.
- In a simulation, eight test keys in the owners' places make the Safe send all its [U0R](https://etherscan.io/address/0xfe7c47895edb12a990b311df33b90cfea1d44c24?a=0xdd82875f0840aad58a455a70b88eed9f59cec7c7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 8 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdd82875f0840aad58a455a70b88eed9f59cec7c7: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 444,700,000 U0R ($444.3M), 34,197,390 USTBL ($37.9M), 14,867,267 eUSD0-4 ($15.5M), 8,506,226 USYC ($9.8M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- It also holds 34,197,390 USTBL, which moves only to accounts the issuer allows.
- Whose money: Usual's registry 0x0594cb5ca47eFE1Ff25C7B8B43E221683B4Db34c names this Safe as CONTRACT_TREASURY. DaoCollateral 0xde6e1f680c4816446c8d515989e2358636a38b04 moves what a minter of USD0 pays into that treasury and pays redemptions out of it. So it is the money of USD0's holders.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-01: named as the treasury of Usual's USD0 from Usual's own registry; `whose` from open to `users`, the question is answered (#6677).
