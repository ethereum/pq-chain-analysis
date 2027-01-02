---
id: gnosissafe-5ef87dec-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-10 Safe"
status: confirmed
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 12041181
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
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  fn: "getOwners()(address[])"
  is: ["0xb6f71b5fb8f9ffb1723afd22298e4b472f1e4d1b", "0x32cf02a483ff38f619f54a7985141d83bfccbfa5", "0x94952da9312e7788d5146d753b9e21c5821a6b38", "0x6724ee57a4084e0539355278385be20848bdaa59", "0x71a2015aed795709cbc0bfd80661b7f4df4add19", "0x5f399d3ae13fe1ef8c3aee4b13062f1f4d281f93", "0x5bc2bc45f73d014047f26d232b87ab771c0b0515", "0xbbd892225b06f04b2d386c8280ba13d03534b446", "0x2c9f44dcfb2260ad7532934c889a168c72188e64", "0xcb2d191e2a6d79ea68e619f3efdb53eb1aa6251a"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb6f71b5fb8f9ffb1723afd22298e4b472f1e4d1b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x32cf02a483ff38f619f54a7985141d83bfccbfa5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x94952da9312e7788d5146d753b9e21c5821a6b38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6724ee57a4084e0539355278385be20848bdaa59"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x71a2015aed795709cbc0bfd80661b7f4df4add19"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5f399d3ae13fe1ef8c3aee4b13062f1f4d281f93"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x5bc2bc45f73d014047f26d232b87ab771c0b0515"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xbbd892225b06f04b2d386c8280ba13d03534b446"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x2c9f44dcfb2260ad7532934c889a168c72188e64"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xcb2d191e2a6d79ea68e619f3efdb53eb1aa6251a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  fn: "nonce()(uint256)"
  is: 130
  says: "the Safe has run 130 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"]
  is: 6004295825519
  says: "the Safe holds 6,004,296 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000575fbeb786f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018609b26c90751ba1e35635075414c1b806cdd76e86ec248a9ad0250372edb7f8eb3a74e5f8ac2c90bb226f546e05cd26514cb2c0237a7fdc2842513ddb1ee33a021c654d1444f22c01a07d3911202e89b9a0ac8aac19a9301793704fdbeed3defeca20fd7e5d0a9d3b2a4a026f21c553006d23a0679e614190e27994b71a9b9ece1a1ba9394a676ca65d7694e853e77b655cb6bf241db50df19400f0c896f5763089dd7b36dc25a8f4deea632ef7bc65eaaeabb3c59d3fb9753a8b0573b89ffe41d5061cbfdf2cd70f431f445a15d0300c9fee8495e33376eab9c21f5860bb8a5d8e3cd8496de2676296a7fe43e22a4a82cce6c35968d954a7516a9ff850bdd187e1e1681bdf8a378f19b9b956cb230ba8a86a7e8694bc2303fa4bac21536eb1bd3fc435eb209aad045070d6b9c1ab045d27e472f0486a8b95eef371275f90f979035adee61cbd6c76fc4e781c9b29678159e00adee27ff7652d2261b287c1c33bd9d5da483756521748720002bc17117ac3a6db1bba2b7cccf5d93160446d0e6639209c828b1c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000575fbeb786f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018609b26c90751ba1e35635075414c1b806cdd76e86ec248a9ad0250372edb7f8eb3a74e5f8ac2c90bb226f546e05cd26514cb2c0237a7fdc2842513ddb1ee33a021c654d1444f22c01a07d3911202e89b9a0ac8aac19a9301793704fdbeed3defeca20fd7e5d0a9d3b2a4a026f21c553006d23a0679e614190e27994b71a9b9ece1a1ba9394a676ca65d7694e853e77b655cb6bf241db50df19400f0c896f5763089dd7b36dc25a8f4deea632ef7bc65eaaeabb3c59d3fb9753a8b0573b89ffe41d5061cbfdf2cd70f431f445a15d0300c9fee8495e33376eab9c21f5860bb8a5d8e3cd8496de2676296a7fe43e22a4a82cce6c35968d954a7516a9ff850bdd187e1e1681bdf8a378f19b9b956cb230ba8a86a7e8694bc2303fa4bac21536eb1bd3fc435eb209aad045070d6b9c1ab045d27e472f0486a8b95eef371275f90f979035adee61cbd6c76fc4e781c9b29678159e00adee27ff7652d2261b287c1c33bd9d5da483756521748720002bc17117ac3a6db1bba2b7cccf5d93160446d0e6639209c828b1c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000575fbeb786f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018609b26c90751ba1e35635075414c1b806cdd76e86ec248a9ad0250372edb7f8eb3a74e5f8ac2c90bb226f546e05cd26514cb2c0237a7fdc2842513ddb1ee33a021c654d1444f22c01a07d3911202e89b9a0ac8aac19a9301793704fdbeed3defeca20fd7e5d0a9d3b2a4a026f21c553006d23a0679e614190e27994b71a9b9ece1a1ba9394a676ca65d7694e853e77b655cb6bf241db50df19400f0c896f5763089dd7b36dc25a8f4deea632ef7bc65eaaeabb3c59d3fb9753a8b0573b89ffe41d5061cbfdf2cd70f431f445a15d0300c9fee8495e33376eab9c21f5860bb8a5d8e3cd8496de2676296a7fe43e22a4a82cce6c35968d954a7516a9ff850bdd187e1e1681bdf8a378f19b9b956cb230ba8a86a7e8694bc2303fa4bac21536eb1bd3fc435eb209aad045070d6b9c1ab045d27e472f0486a8b95eef371275f90f979035adee61cbd6c76fc4e781c9b29678159e00adee27ff7652d2261b287c1c33bd9d5da483756521748720002bc17117ac3a6db1bba2b7cccf5d93160446d0e6639209c828b1c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b6f71b5fb8f9ffb1723afd22298e4b472f1e4d1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b6f71b5fb8f9ffb1723afd22298e4b472f1e4d1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xe1753f2e00940cc31213dd92013cf019dfe4ca1d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"]
  is: 4581976010359714017932303
  says: "the Safe holds 4,581,976 sGho"
  for: [what, notes]
- id: taken-2
  call: "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000003ca456acff0d1d463740f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186309c7f4e65ddffe2ae34e0f31a04ea42cccd64bed0879c983c57bc7d166bef6d3da8fed5d14bfa884462efb9fe936d6298a6f5aeac173a75b71de9a4b97a008c1c4288e4491d7d5b8ffee2e4c265ac8415cc4c4e1bbfedc7e2787b4af66e9e9ea1124b593d9024218d9cce15dac23d70e9e4d1f2cb0fb90e635f95e994f8431e031b89600ced46216e88d738ed6ab489da25fe17e082fdb14dd4f347a67e2f93655461c7606c48d280654eed97601e06730c31e317aa0cb46d8c65bc53299921bb551c7904236cfd1eff4d4b092e54cf9cb6c1b41ea88d1d8e91483c0b84d0b16004c167e4accb80ec9541baa8749c24e4e41c6df47d67650e0bfc44f6506df683cd3d1c55f8c95f6d13bf21348cf6ae1ecc03f3c5bcf8f7bc77e66012c9ed25f8abe50f547db57630d66d0bd4c63b9c770f58356934e2ff1fd7902cace996d56bcae9c01b0e805465094f248a56f5a5e76de529a0a5174bec237ad2ce4a655b282b6911891689e21d1733a7112042c7a273aee95a6e176845bb4b82ddb3f7b987e395e7021b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,581,976 sGho to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xa9d17f6d3285208280a1fd9b94479c62e0aaba64"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef"]
  is: 684660235812935714568
  says: "the Safe holds 685 kpkwstETH"
  for: [what, notes]
- id: bridge-senders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/59ce707ce98f768eb1533d9a0cb1818643ed981b/safe-owner-payments/bridge-senders/README.md"
  says: "who sent the $2.0M an owner brought from Arbitrum, and the owners' share without it"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 38 checks re-ran ok: 6-of-10 Safe, ten plain keys; the owners paid in all but about $2k of the outside money."
  claims: "5132f2251938a4791eb99b4f69c3b4ca634f533120b282e103c28737778a019d"
- who: "skylenet:T-01a2d429-d68c-7129-a179-f179f9a76da9, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 38 checks re-ran ok, the record link opened: 6-of-10 Safe, ten plain keys; whose mixed at 64%, 67% and 64% without the untied $2.0M; value $12,041,181 with deposits."
  claims: "9da4d4774630e42e7b00e70d44a3e5860def4e7a0c51cbcb74c5c5d50cf18272"
related: []
---

## What happens

This Safe runs any transaction that six of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 6,004,296 aEthUSDC, 4,581,976 sGho and 685 kpkwstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef#readProxyContract) needs six of its ten owners, none with code.
- In a simulation, six test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x5ef87dec00a19d2b47ee0073d869f7d7feff26ef: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 10.00 ETH + 1 priced token = $12,041,181, of it $12,025,850 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 6,004,296 aEthUSDC ($6.0M), 4,581,976 sGho ($4.7M), 685 kpkwstETH ($1.3M), 795 kpkWETH ($1.2M). `value.usd` counts ETH, the tokens our tool prices and deposits in Aave and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $8.1M and took out $5k. Owner 0x6724ee57 had brought $2.0M of it from Arbitrum, where two accounts used once had just passed it to him; nothing ties them to an owner (bridge-senders). Outsiders paid in about $2k. The lending pools 0xe7146f53, 0x05a81127 and 0x4d56c9cb sent $5.6M, which is the Safe's own: it had their deposit shares and gave them back. Without the $2.0M, the owners' share of what the Safe holds is 64%, 67% and 64% by three counts. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` set to operator from a reading of who paid in; what lending pools paid back isn't outside money (#6881).
- 2027-01-02: `whose` from operator to mixed: the sender of $2.0M was read on Arbitrum (#6677). `value.usd` now counts deposits.
