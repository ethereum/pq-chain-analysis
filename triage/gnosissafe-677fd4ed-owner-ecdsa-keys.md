---
id: gnosissafe-677fd4ed-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can mint ONDO and take the 5.2 billion the Safe holds"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys give any order, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  name: "GnosisSafe"
  project: ondo
  label:
  code: verified
  code_url: https://etherscan.io/address/0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner), and put a delay before minting."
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
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  fn: "getOwners()(address[])"
  is: ["0xa9c8ac45a2b82ed222827b876beab8f382000640", "0x089108993adb5cb0059c885e88877335817d0b76", "0x1648f68209bf2aaed0ce57e2571cc5e232ae91c2", "0xdb13b128c72e8feb1a4beb97385fdc7b93566b8e", "0xb61192ad512ae4dd4e7f309f26b7fff276a3dc5e", "0xdf8cb55dca10592431755a38c29391646f59354b", "0xcc3abe9967e0a831d6f8b5eca1b9ad3e29de9b5e", "0x4bf633d2a2ca3297a97544ceff1e26a67b2fd615"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa9c8ac45a2b82ed222827b876beab8f382000640"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x089108993adb5cb0059c885e88877335817d0b76"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1648f68209bf2aaed0ce57e2571cc5e232ae91c2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdb13b128c72e8feb1a4beb97385fdc7b93566b8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xb61192ad512ae4dd4e7f309f26b7fff276a3dc5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xdf8cb55dca10592431755a38c29391646f59354b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xcc3abe9967e0a831d6f8b5eca1b9ad3e29de9b5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x4bf633d2a2ca3297a97544ceff1e26a67b2fd615"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3-sent
  nonce: "0x1648f68209bf2aaed0ce57e2571cc5e232ae91c2"
  is: 2
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-4-sent
  nonce: "0xdb13b128c72e8feb1a4beb97385fdc7b93566b8e"
  is: 15
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-5-sent
  nonce: "0xb61192ad512ae4dd4e7f309f26b7fff276a3dc5e"
  is: 5
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-6-sent
  nonce: "0xdf8cb55dca10592431755a38c29391646f59354b"
  is: 4
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-8-sent
  nonce: "0x4bf633d2a2ca3297a97544ceff1e26a67b2fd615"
  is: 1
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: version
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  fn: "nonce()(uint256)"
  is: 190
  says: "the Safe has run 190 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"]
  is: 5179207574161644239393946019
  says: "the Safe holds 5,179,207,574 ONDO"
  for: [what, notes]
- id: taken
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000010bc23dd2ed73bbcbda879a30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044db2454eb1869a9c8801951848b1546a5e18e67bb5f88362d6764f31bbd8cd95421b9f424b300e3922a6c7070a91dc81c83c473945196c50f0e1bb30b0629f0b1c1f6e2e90d17e7bc41ac77b84367d124a628cf25fc9dc0cc3bdf0b9cdf675ef3e100cd6c10397ee64ad029dad48d6f2e20c4a352ad02727deec50c4b108e834891b391628f347b577e94ae1e02fa42e83a4de30e5ff97c34757b11d6e6059b61eae72b7a5abdc91188d8043c5419a305d8591bf470db289e60693c080690b1493251cac58a531f608074459511e42972d5c20592067e1859a89d12f0bb0eb14c4faf969334770952b1ae8dc58e477258b89ab361fd24fc9d9f6e2bf3c2171555743d81b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ONDO to a stranger"
  for: [what, notes]
- id: refused
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000010bc23dd2ed73bbcbda879a30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044db2454eb1869a9c8801951848b1546a5e18e67bb5f88362d6764f31bbd8cd95421b9f424b300e3922a6c7070a91dc81c83c473945196c50f0e1bb30b0629f0b1c1f6e2e90d17e7bc41ac77b84367d124a628cf25fc9dc0cc3bdf0b9cdf675ef3e100cd6c10397ee64ad029dad48d6f2e20c4a352ad02727deec50c4b108e834891b391628f347b577e94ae1e02fa42e83a4de30e5ff97c34757b11d6e6059b61eae72b7a5abdc91188d8043c5419a305d8591bf470db289e60693c080690b1493251cac58a531f608074459511e42972d5c20592067e1859a89d12f0bb0eb14c4faf969334770952b1ae8dc58e477258b89ab361fd24fc9d9f6e2bf3c2171555743d81b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000010bc23dd2ed73bbcbda879a30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044db2454eb1869a9c8801951848b1546a5e18e67bb5f88362d6764f31bbd8cd95421b9f424b300e3922a6c7070a91dc81c83c473945196c50f0e1bb30b0629f0b1c1f6e2e90d17e7bc41ac77b84367d124a628cf25fc9dc0cc3bdf0b9cdf675ef3e100cd6c10397ee64ad029dad48d6f2e20c4a352ad02727deec50c4b108e834891b391628f347b577e94ae1e02fa42e83a4de30e5ff97c34757b11d6e6059b61eae72b7a5abdc91188d8043c5419a305d8591bf470db289e60693c080690b1493251cac58a531f608074459511e42972d5c20592067e1859a89d12f0bb0eb14c4faf969334770952b1ae8dc58e477258b89ab361fd24fc9d9f6e2bf3c2171555743d81b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a9c8ac45a2b82ed222827b876beab8f382000640000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a9c8ac45a2b82ed222827b876beab8f382000640000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: minter-role
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"]
  is: true
  says: "the Safe has the role that may mint ONDO"
  for: [what, evidence-2, project, justification, notes]
- id: token-name
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  fn: "name()(string)"
  is: "Ondo"
  says: "the token is Ondo's"
  for: [what, project]
- id: mint
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1"
  is: "0x"
  says: "the Safe can mint 10 billion ONDO in one call"
  for: [what, evidence-3, justification, notes]
- id: mint-stranger
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: limit
  source: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  file: "contracts/tokens/Ondo.sol"
  line: 837
  has: "uint96 amount = safe96(rawAmount"
  says: "ONDO counts in 96 bits, which is about 79 billion ONDO"
  for: [what, notes]
- id: supply
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  fn: "totalSupply()(uint256)"
  is: 10000000000000000000000000000
  says: "there are 10 billion ONDO"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt"
  says: "the run on a fork: what the forged keys mint, and that one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/Ctrl.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/README.md"
  says: "the supply, its price or why there is none, and the path step by step"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe may mint the token ONDO, and it holds 5,179,207,574 of the 10 billion there are. It obeys four of its eight owners, all ECDSA keys. A quantum attacker who derives four can at once take what it holds and mint more, up to about 79 billion, the most the token can count.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1#readProxyContract) needs four of its eight owners, none with code. [ONDO](https://etherscan.io/address/0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3#readContract) gives it the minter's role.
- In simulations, four test keys in the owners' places send all its [ONDO](https://etherscan.io/address/0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3?a=0x677fd4ed8ae623f2f625deb2d64f2070e46ca1a1) to a stranger and [mint 10 billion more](https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt). With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $0: our tool has no price for ONDO. At DefiLlama's price for the block's time, $0.14552, the Safe's ONDO are $753.7M. Selling half of all ONDO would push that price far down.
- **The tokens it can mint are not held and not counted.** Holders could lose up to the token's supply, 10 billion ONDO, $1.46 billion at that price. That is a ceiling and not what an attacker gets.
- Whether the ONDO in the Safe are Ondo's own or set aside for others was not read, and the card doesn't say. `value.usd` is 0, so `whose` is empty.
- Five of the eight owners have sent transactions, so five public keys are known from that alone, one more than needed.
- No timelock and no second account on the path, and the Safe has no module and no guard.
- The Safe shares no owner with the wallet behind Ondo's USDY, 0x1a694a09.

### History

- 2027-01-02: written from the run on the token it controls (#7194).
