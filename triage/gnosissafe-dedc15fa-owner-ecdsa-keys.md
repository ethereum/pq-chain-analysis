---
id: gnosissafe-dedc15fa-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-10 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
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
  for: [what, evidence-3]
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
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdedc15fa923d4e147875c63c0a97f85f178dfe96"
  data: "0x6a76120200000000000000000000000057e114b691db790c35207b2e685d4a43181e60610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000096f05835edc31a4ea4a6a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b2d45b9f86f18d27d635871a644c302f14cb6dfb9522aad401c4a3b5bdd71d64728001a4e6828518fc6afee1476bf78a67da830712fb542bfaebac7b5f0e2d861bda76c5e3d3dd9cb253faec1aaaf6e34ff4ca1a6a4e9a3c23223df4c9e028b0d210620b25281431536e368b222e02baffcf5d16919f9fc579366e1366384f41d41c736f61b7ea0e9378980c042c36789236025a138fe770061933580e9f5b2eebff0e9ca8ae6ccd975a11a379ec5f07d81b581dda6754ab0095bed607e91066f2681c8c64b7599d2e1011fc4bd197b0a5437619e34ca712846c1955fcbb634dc5f18c0b2630dfacb17ccd6ab9664781c7db86991960645f6a129c33b079c84f5530d91c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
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
  for: [evidence-3, notes]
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
  for: [what, notes]
- id: shared-1-need
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [what, notes]
- id: shared-2
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "Safe 0x3b0aaf6e has eight of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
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

This Safe runs any transaction that four of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 11,404,617 ENA. Five of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdedc15fa923d4e147875c63c0a97f85f178dfe96#readProxyContract) needs four of its ten owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ENA](https://etherscan.io/address/0x57e114b691db790c35207b2e685d4a43181e6061?a=0xdedc15fa923d4e147875c63c0a97f85f178dfe96) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xdedc15fa923d4e147875c63c0a97f85f178dfe96: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.01 ETH + 0 priced tokens = $14
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: ENA $1.34M, sENA $25k. `value.usd` counts none of these: our tool has no price for them. Those prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC); a vault share is its rate times that price.
- Shared keys: one forgery of five keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x2b5ab591 (gnosissafe-2b5ab591-owner-ecdsa-keys); 0x3b0aaf6e (gnosissafe-3b0aaf6e-admin-owner-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Three former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xd4b34207 ($210.8M), 0x631ee55b ($66.1M), 0xcfc40d4e ($61.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
