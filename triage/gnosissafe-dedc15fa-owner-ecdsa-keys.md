---
id: gnosissafe-dedc15fa-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-10 Safe and five vesting contracts"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds or can withdraw; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdedc15fa923d4e147875c63c0a97f85f178dfe96#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 14
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner). Freeze the vesting contracts that need no more changes."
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
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  fn: "getOwners()(address[])"
  is: ["0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xfbe49a82cb2bff6fa4c2b1f0d165a5e1175aac83", "0xbbbcc19d55d4646a584f15417b05a6c46241df75", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x99682f56f4cccf61bd7e449924f2f62d395e1e45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x54d0d64f7326b128959bf37ed7b5f2510656a471"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x18d32b1ab042b5e9a3430e77fde8b4783a019234"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe3f95f2e1adec092337fb5d93c1fe87558658b11"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x66892c66711b2640360c3123e6c23c0cfa50550f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xfbe49a82cb2bff6fa4c2b1f0d165a5e1175aac83"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xbbbcc19d55d4646a584f15417b05a6c46241df75"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  fn: "nonce()(uint256)"
  is: 424
  says: "the Safe has run 424 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x57e114b691db790c35207b2e685d4a43181e6061"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdedc15fa923d4e147875c63c0a97f85f178dfe96"]
  is: 11404616756096134296521322
  says: "the Safe holds 11,404,617 ENA"
  for: [what, notes]
- id: taken
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0x6a76120200000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000096f05835edc31a4ea4a6a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b2d45b9f86f18d27d635871a644c302f14cb6dfb9522aad401c4a3b5bdd71d64728001a4e6828518fc6afee1476bf78a67da830712fb542bfaebac7b5f0e2d861bda76c5e3d3dd9cb253faec1aaaf6e34ff4ca1a6a4e9a3c23223df4c9e028b0d210620b25281431536e368b222e02baffcf5d16919f9fc579366e1366384f41d41c736f61b7ea0e9378980c042c36789236025a138fe770061933580e9f5b2eebff0e9ca8ae6ccd975a11a379ec5f07d81b581dda6754ab0095bed607e91066f2681c8c64b7599d2e1011fc4bd197b0a5437619e34ca712846c1955fcbb634dc5f18c0b2630dfacb17ccd6ab9664781c7db86991960645f6a129c33b079c84f5530d91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdedc15fa923d4e147875c63c0a97f85f178dfe96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ENA to a stranger"
  for: [what, justification, notes]
- id: refused
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0x6a76120200000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000096f05835edc31a4ea4a6a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b2d45b9f86f18d27d635871a644c302f14cb6dfb9522aad401c4a3b5bdd71d64728001a4e6828518fc6afee1476bf78a67da830712fb542bfaebac7b5f0e2d861bda76c5e3d3dd9cb253faec1aaaf6e34ff4ca1a6a4e9a3c23223df4c9e028b0d210620b25281431536e368b222e02baffcf5d16919f9fc579366e1366384f41d41c736f61b7ea0e9378980c042c36789236025a138fe770061933580e9f5b2eebff0e9ca8ae6ccd975a11a379ec5f07d81b581dda6754ab0095bed607e91066f2681c8c64b7599d2e1011fc4bd197b0a5437619e34ca712846c1955fcbb634dc5f18c0b2630dfacb17ccd6ab9664781c7db86991960645f6a129c33b079c84f5530d91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0x6a76120200000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000096f05835edc31a4ea4a6a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b2d45b9f86f18d27d635871a644c302f14cb6dfb9522aad401c4a3b5bdd71d64728001a4e6828518fc6afee1476bf78a67da830712fb542bfaebac7b5f0e2d861bda76c5e3d3dd9cb253faec1aaaf6e34ff4ca1a6a4e9a3c23223df4c9e028b0d210620b25281431536e368b222e02baffcf5d16919f9fc579366e1366384f41d41c736f61b7ea0e9378980c042c36789236025a138fe770061933580e9f5b2eebff0e9ca8ae6ccd975a11a379ec5f07d81b581dda6754ab0095bed607e91066f2681c8c64b7599d2e1011fc4bd197b0a5437619e34ca712846c1955fcbb634dc5f18c0b2630dfacb17ccd6ab9664781c7db86991960645f6a129c33b079c84f5530d91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdedc15fa923d4e147875c63c0a97f85f178dfe96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099682f56f4cccf61bd7e449924f2f62d395e1e45000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099682f56f4cccf61bd7e449924f2f62d395e1e45000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "Safe 0x2b5ab591 has eight of the same owners"
  for: [notes]
- id: shared-1-need
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [notes]
- id: shared-2
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "Safe 0x3b0aaf6e has eight of the same owners"
  for: [notes]
- id: shared-2-need
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [notes]
- id: vesting-1-owner
  call: "0x2146aa5807d96e6b2922a149cee870f17347f1d0"
  fn: "owner()(address)"
  is: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  says: "the Safe owns vesting contract 1"
  for: [what, evidence-2, justification, notes]
- id: vesting-1-holds
  call: "0x57e114b691db790c35207b2e685d4a43181e6061"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2146aa5807d96e6b2922a149cee870f17347f1d0"]
  is: 1157784934026558690351793972
  says: "it holds 1,157,784,934 ENA"
  for: [what, evidence-2, notes]
- id: vesting-1-withdraw
  call: "0x2146aa5807d96e6b2922a149cee870f17347f1d0"
  data: "0x06b091f900000000000000000000000057e114b691db790c35207b2e685d4a43181e6061000000000000000000000000000000000000000003bdb27f09814a641df64734"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe can withdraw all of it in one call"
  for: [what, justification, notes]
- id: vesting-1-stranger
  call: "0x2146aa5807d96e6b2922a149cee870f17347f1d0"
  data: "0x06b091f900000000000000000000000057e114b691db790c35207b2e685d4a43181e6061000000000000000000000000000000000000000003bdb27f09814a641df64734"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
- id: vesting-1-open
  call: "0x2146aa5807d96e6b2922a149cee870f17347f1d0"
  fn: "frozen()(bool)"
  is: false
  says: "it is not frozen"
  for: [action, notes]
- id: vesting-1-code
  bytecode: "0x2146aa5807d96e6b2922a149cee870f17347f1d0"
  has: "b7486b5bd2d14714950b082eafebe9822a1d96ee"
  says: "it forwards to the same unpublished code"
  for: [notes]
- id: vesting-2-owner
  call: "0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"
  fn: "owner()(address)"
  is: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  says: "the Safe owns vesting contract 2"
  for: [what, evidence-2, justification, notes]
- id: vesting-2-holds
  call: "0x57e114b691db790c35207b2e685d4a43181e6061"
  fn: "balanceOf(address)(uint256)"
  args: ["0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"]
  is: 81634934439382593513359968
  says: "it holds 81,634,934 ENA"
  for: [what, evidence-2, notes]
- id: vesting-2-withdraw
  call: "0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"
  data: "0x06b091f900000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000004386dea9dac6d20ef28a60"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe can withdraw all of it in one call"
  for: [what, justification, notes]
- id: vesting-2-stranger
  call: "0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"
  data: "0x06b091f900000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000004386dea9dac6d20ef28a60"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
- id: vesting-2-open
  call: "0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"
  fn: "frozen()(bool)"
  is: false
  says: "it is not frozen"
  for: [action, notes]
- id: vesting-2-code
  bytecode: "0x54b8c65f0635fd91c8729dd3269c630d9aed54e5"
  has: "b7486b5bd2d14714950b082eafebe9822a1d96ee"
  says: "it forwards to the same unpublished code"
  for: [notes]
- id: vesting-3-owner
  call: "0x00d851badd3432adeeaf65dedc309c9f078f4c5a"
  fn: "owner()(address)"
  is: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  says: "the Safe owns vesting contract 3"
  for: [what, evidence-2, justification, notes]
- id: vesting-3-holds
  call: "0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x00d851badd3432adeeaf65dedc309c9f078f4c5a"]
  is: 18905411410000000000000000
  says: "it holds 18,905,411 sENA"
  for: [what, evidence-2, notes]
- id: vesting-3-withdraw
  call: "0x00d851badd3432adeeaf65dedc309c9f078f4c5a"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b90000000000000000000000000000000000000000000fa36067f7a876f9150000"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe can withdraw all of it in one call"
  for: [what, justification, notes]
- id: vesting-3-stranger
  call: "0x00d851badd3432adeeaf65dedc309c9f078f4c5a"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b90000000000000000000000000000000000000000000fa36067f7a876f9150000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
- id: vesting-3-open
  call: "0x00d851badd3432adeeaf65dedc309c9f078f4c5a"
  fn: "frozen()(bool)"
  is: false
  says: "it is not frozen"
  for: [action, notes]
- id: vesting-3-code
  bytecode: "0x00d851badd3432adeeaf65dedc309c9f078f4c5a"
  has: "b7486b5bd2d14714950b082eafebe9822a1d96ee"
  says: "it forwards to the same unpublished code"
  for: [notes]
- id: vesting-4-owner
  call: "0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"
  fn: "owner()(address)"
  is: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  says: "the Safe owns vesting contract 4"
  for: [what, evidence-2, justification, notes]
- id: vesting-4-holds
  call: "0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"]
  is: 13490885800000000000000000
  says: "it holds 13,490,886 sENA"
  for: [what, evidence-2, notes]
- id: vesting-4-withdraw
  call: "0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b90000000000000000000000000000000000000000000b28ce6278cba1e4440000"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe can withdraw all of it in one call"
  for: [what, justification, notes]
- id: vesting-4-stranger
  call: "0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b90000000000000000000000000000000000000000000b28ce6278cba1e4440000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
- id: vesting-4-open
  call: "0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"
  fn: "frozen()(bool)"
  is: false
  says: "it is not frozen"
  for: [action, notes]
- id: vesting-4-code
  bytecode: "0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7"
  has: "b7486b5bd2d14714950b082eafebe9822a1d96ee"
  says: "it forwards to the same unpublished code"
  for: [notes]
- id: vesting-5-owner
  call: "0xa4d47a2ca5f11175323155e1258bb15932f0534c"
  fn: "owner()(address)"
  is: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  says: "the Safe owns vesting contract 5"
  for: [what, evidence-2, justification, notes]
- id: vesting-5-holds
  call: "0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4d47a2ca5f11175323155e1258bb15932f0534c"]
  is: 11243968480000000000000000
  says: "it holds 11,243,968 sENA"
  for: [what, evidence-2, notes]
- id: vesting-5-withdraw
  call: "0xa4d47a2ca5f11175323155e1258bb15932f0534c"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b9000000000000000000000000000000000000000000094d00c0aee5ce23300000"
  from: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  is: "0x"
  says: "the Safe can withdraw all of it in one call"
  for: [what, justification, notes]
- id: vesting-5-stranger
  call: "0xa4d47a2ca5f11175323155e1258bb15932f0534c"
  data: "0x06b091f90000000000000000000000008be3460a480c80728a8c4d7a5d5303c85ba7b3b9000000000000000000000000000000000000000000094d00c0aee5ce23300000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
- id: vesting-5-open
  call: "0xa4d47a2ca5f11175323155e1258bb15932f0534c"
  fn: "frozen()(bool)"
  is: false
  says: "it is not frozen"
  for: [action, notes]
- id: vesting-5-code
  bytecode: "0xa4d47a2ca5f11175323155e1258bb15932f0534c"
  has: "b7486b5bd2d14714950b082eafebe9822a1d96ee"
  says: "it forwards to the same unpublished code"
  for: [notes]
- id: vesting-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0d8f7248e73edc0d49e0453e455393e12f5d50b0/multisig-power/ethena-vesting/run.txt"
  says: "the run on a fork: all five emptied, who is refused, what a freeze stops, and a claim paid after it"
  for: [what, evidence-3, justification, action, notes]
- id: vesting-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0d8f7248e73edc0d49e0453e455393e12f5d50b0/multisig-power/ethena-vesting/EthenaVest.t.sol"
  says: "the test that made it"
  for: [evidence-3, action, notes]
- id: vesting-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0d8f7248e73edc0d49e0453e455393e12f5d50b0/multisig-power/ethena-vesting/README.md"
  says: "what was run and what was only read, the prices, and why the earned part cannot be read"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-2b5ab591-owner-ecdsa-keys, gnosissafe-3b0aaf6e-admin-owner-keys]
---

## What happens

This Safe obeys four of its ten owners, all ECDSA keys. A quantum attacker who derives four of them can take all it holds, and at once withdraw 1.24 billion ENA and 43.6 million sENA from five contracts it owns. Those tokens are set aside for people whose grants vest month by month.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdedc15fa923d4e147875c63c0a97f85f178dfe96#readProxyContract) needs four of its ten owners, none with code. It owns the five contracts; [the largest](https://etherscan.io/address/0x2146aa5807d96e6b2922a149cee870f17347f1d0) holds 1,157,784,934 ENA.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0d8f7248e73edc0d49e0453e455393e12f5d50b0/multisig-power/ethena-vesting/run.txt), four test keys in the owners' places empty all five into a stranger's account. The real owners' Safe, or one with a key fewer, refuses the same calls.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Value: $14 is what the tool prices, all of it ETH the Safe holds. The tool has no price for ENA or sENA, so `value.usd` counts $0 of the five contracts. At DefiLlama's prices for the block's time (2026-12-30 02:00 UTC: ENA $0.1171, sENA $0.1188) they hold $150.3M, and the Safe itself ENA for $1.34M and sENA for $25k. Selling 8% of all ENA would push the price far down.
- The vesting contracts share one unpublished code. Run on a fork: four keys empty all five, and can replace the list that claims are checked against. A stranger and three keys are refused. Only read from decompiled code: no wait, second role or pause. The Safe has no guard and no module.
- Freezing: the owner can call 0xe74e34a0 once. In the run, the Safe then can't withdraw or change the list or the module, and a recipient's real claim still pays. No function in the decompiled code undoes it, so Ethena also gives up correcting a grant.
- An owner contract answers the legacy isValidSignature(bytes,bytes).
- Shared keys: five of these keys also open 0x2b5ab591 (gnosissafe-2b5ab591-owner-ecdsa-keys) and 0x3b0aaf6e (gnosissafe-3b0aaf6e-admin-owner-keys).
- Who paid in (check who-paid, not re-run here): no owner did. The most came from 0xd4b34207 ($210.8M), 0x631ee55b ($66.1M) and 0xcfc40d4e ($61.5M).

### Questions

- Whose money is it? What recipients have earned is theirs, the rest the grantor's until it vests. A grant shows on chain only when its recipient claims, so the earned share can't be read. The rating does not depend on it.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: the five vesting contracts the Safe owns were run on a fork and added (#7481).
