---
id: safeproxy-d15c1c82-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the modules and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd15c1c82b8508b69506347126930d4359103bc3f#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6592165
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the modules, or give them post-quantum members; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  fn: "getOwners()(address[])"
  is: ["0x665c9a312cdfec6d6a698ab14a269183dcf2ff94", "0x234d25b293fcf6b045624d7a0cb54f83df94f469"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x665c9a312cdfec6d6a698ab14a269183dcf2ff94"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x234d25b293fcf6b045624d7a0cb54f83df94f469"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b", "0x4d885bd79ea15ed0702fca2ad25f7b9316f9b85b", "0x675d920fea20aa367efbfff9c0d8914d6427406a"], "0x0000000000000000000000000000000000000001"]
  says: "three modules are enabled: a Zodiac Delay module, a Zodiac Roles module, a Zodiac Delay module"
  for: [what, action, notes]
- id: delay1-members
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x71220bc4b798d6acff1288bb8c180bfc0f1f71e6"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay1-member-is
  call: "0x71220bc4b798d6acff1288bb8c180bfc0f1f71e6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "0x71220bc4 is a Safe that acts on three owner approvals"
  for: [what, action, notes]
- id: delay1-member-is-owners
  call: "0x71220bc4b798d6acff1288bb8c180bfc0f1f71e6"
  fn: "getOwners()(address[])"
  is: ["0x69f3cda2c3ceb841bdead30456eb107fb4d2ad35", "0xbec90ff2027df6aaa42e6208d8388ad9354a8d6a", "0x84e667bdf289b8e88537d85b66e364340a731f5f", "0x896ec89c11153fdd1d495ef82c500d627461d1c2"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: delay1-wait
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  fn: "txCooldown()(uint256)"
  is: 1209600
  says: "a queued transaction waits 1,209,600 seconds, 14 days"
  for: [what, action, notes]
- id: delay1-rule
  source: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay1-stop
  source: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay1-owner
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  fn: "owner()(address)"
  is: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay1-target
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  fn: "target()(address)"
  is: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay1-queue
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  data: "0x468721a70000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x71220bc4b798d6acff1288bb8c180bfc0f1f71e6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x71220bc4 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay1-queue-other
  call: "0xefae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  data: "0x468721a70000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: role-members
  call: "0x4d885bd79ea15ed0702fca2ad25f7b9316f9b85b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x665c9a312cdfec6d6a698ab14a269183dcf2ff94", "0x787299ed144ab15080554b1f2dde80c313c4f5c0", "0xc2438fcd62d4208779ee0a594d2b2bc1d9b38eb8", "0x234d25b293fcf6b045624d7a0cb54f83df94f469", "0x96c122e9c968e8246288c724838b1924410807fb"], "0x0000000000000000000000000000000000000001"]
  says: "five accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  code: "0x665c9a312cdfec6d6a698ab14a269183dcf2ff94"
  is: empty
  says: "0x665c9a31 has no code: a plain key"
  for: [what, action, notes]
- id: role-member-2
  code: "0x787299ed144ab15080554b1f2dde80c313c4f5c0"
  is: empty
  says: "0x787299ed has no code: a plain key"
  for: [what, action, notes]
- id: role-member-3
  code: "0xc2438fcd62d4208779ee0a594d2b2bc1d9b38eb8"
  is: empty
  says: "0xc2438fcd has no code: a plain key"
  for: [what, action, notes]
- id: role-member-4
  code: "0x234d25b293fcf6b045624d7a0cb54f83df94f469"
  is: empty
  says: "0x234d25b2 has no code: a plain key"
  for: [what, action, notes]
- id: role-member-5
  code: "0x96c122e9c968e8246288c724838b1924410807fb"
  is: empty
  says: "0x96c122e9 has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0x4d885bd79ea15ed0702fca2ad25f7b9316f9b85b"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0x4d885bd79ea15ed0702fca2ad25f7b9316f9b85b"
  fn: "owner()(address)"
  is: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: delay2-members
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x02a1cc77337046d5fc5ba6bdd4ef281a8c22684c"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay2-member-is
  call: "0x02a1cc77337046d5fc5ba6bdd4ef281a8c22684c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0x02a1cc77 is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: delay2-member-is-owners
  call: "0x02a1cc77337046d5fc5ba6bdd4ef281a8c22684c"
  fn: "getOwners()(address[])"
  is: ["0xbec90ff2027df6aaa42e6208d8388ad9354a8d6a", "0x69f3cda2c3ceb841bdead30456eb107fb4d2ad35", "0x84e667bdf289b8e88537d85b66e364340a731f5f", "0x896ec89c11153fdd1d495ef82c500d627461d1c2"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: delay2-wait
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  fn: "txCooldown()(uint256)"
  is: 1209600
  says: "a queued transaction waits 1,209,600 seconds, 14 days"
  for: [what, action, notes]
- id: delay2-rule
  source: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay2-stop
  source: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay2-owner
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  fn: "owner()(address)"
  is: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay2-target
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  fn: "target()(address)"
  is: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay2-queue
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  data: "0x468721a70000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x02a1cc77337046d5fc5ba6bdd4ef281a8c22684c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x02a1cc77 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay2-queue-other
  call: "0x675d920fea20aa367efbfff9c0d8914d6427406a"
  data: "0x468721a70000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000efae13ebb6ef2d97c9fe6dd3b93350038f679c1b"
  from: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: module-off-2
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0xe009cfde000000000000000000000000efae13ebb6ef2d97c9fe6dd3b93350038f679c1b0000000000000000000000004d885bd79ea15ed0702fca2ad25f7b9316f9b85b"
  from: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: module-off-3
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0xe009cfde0000000000000000000000004d885bd79ea15ed0702fca2ad25f7b9316f9b85b000000000000000000000000675d920fea20aa367efbfff9c0d8914d6427406a"
  from: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd15c1c82b8508b69506347126930d4359103bc3f"]
  is: 2641663023171399016342
  says: "the Safe holds 2,642 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008f34705b719fbb5f9600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008261edce791f954282410fdd84fdfac88847b42842cfff4cb22025af344a4ae2be6697cafb6824b92a9e12e19683024a2ec798448aa68b7d7135d20c2c5a30d9e81c2712bd440734a75abbebac0108b47f27a9adb7d93f456120e63565c3ebb0f9e84ac83e6c74a238b440e0f4ef65bd2c60862eb6ca4756ae5db625e5df77ba83c41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd15c1c82b8508b69506347126930d4359103bc3f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008f34705b719fbb5f9600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008261edce791f954282410fdd84fdfac88847b42842cfff4cb22025af344a4ae2be6697cafb6824b92a9e12e19683024a2ec798448aa68b7d7135d20c2c5a30d9e81c2712bd440734a75abbebac0108b47f27a9adb7d93f456120e63565c3ebb0f9e84ac83e6c74a238b440e0f4ef65bd2c60862eb6ca4756ae5db625e5df77ba83c41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008f34705b719fbb5f9600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008261edce791f954282410fdd84fdfac88847b42842cfff4cb22025af344a4ae2be6697cafb6824b92a9e12e19683024a2ec798448aa68b7d7135d20c2c5a30d9e81c2712bd440734a75abbebac0108b47f27a9adb7d93f456120e63565c3ebb0f9e84ac83e6c74a238b440e0f4ef65bd2c60862eb6ca4756ae5db625e5df77ba83c41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd15c1c82b8508b69506347126930d4359103bc3f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000665c9a312cdfec6d6a698ab14a269183dcf2ff94000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000665c9a312cdfec6d6a698ab14a269183dcf2ff94000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: payer-funded-owner
  tx: "0x78920bf6b688fcb103d6654799063fded97a17c3f1efd70050e613c7dedd8c92"
  to: "0x665c9a312cdfec6d6a698ab14a269183dcf2ff94"
  ok: true
  says: "0x96c122e9 sent 0.20 ETH to owner 0x665c9a31 with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0x4ed3eafa618d0adaf112d039cb9d84db66c2ea9bed264367317c93dd998e90b4"
  to: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  ok: true
  says: "owner 0x665c9a31 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-funder-1
  logs: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000096c122e9c968e8246288c724838b1924410807fb", "0x000000000000000000000000d15c1c82b8508b69506347126930d4359103bc3f"]
  from: 26449198
  to: 26449198
  min: 1
  has: "00000000000000000000000000000000000000000000007c064f592c4bddab85"
  says: "0x96c122e9 paid 2,288 aEthwstETH into the Safe"
  for: [whose, notes]
- id: paid-by-funder-2
  logs: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000096c122e9c968e8246288c724838b1924410807fb", "0x000000000000000000000000d15c1c82b8508b69506347126930d4359103bc3f"]
  from: 26449198
  to: 26449198
  min: 1
  has: "000000000000000000000000000000000000000000000000000001bf92d47b48"
  says: "0x96c122e9 paid 1,922,314 aEthUSDT into the Safe"
  for: [whose, notes]
- id: paid-by-funder-3
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000096c122e9c968e8246288c724838b1924410807fb", "0x000000000000000000000000d15c1c82b8508b69506347126930d4359103bc3f"]
  from: 26448609
  to: 26448609
  min: 1
  has: "00000000000000000000000000000000000000000000000000000077800e0bcd"
  says: "0x96c122e9 paid 513,250 aEthUSDC into the Safe"
  for: [whose, notes]
- id: holds-2
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd15c1c82b8508b69506347126930d4359103bc3f"]
  is: 1184617926029
  says: "the Safe holds 1,184,618 aEthUSDT"
  for: [what, notes]
- id: taken-2
  call: "0xd15c1c82b8508b69506347126930d4359103bc3f"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000113d0bb0d8d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008215ba3f9c0abd1ba4d76f51b871982ebc2ba6eec8f49806f4b0eae3f2f582ac605b72b2466bacf0db4e5e7011f9cd70286e05f033da1fb6dfac73cf921bacc0571beb81cd746d2411c34d0d9090adf5625465c524a69fd1ea22961842a62015fae97e57473dcc4aeeee682a53766abf3501b44af1a7a28f6837a863808245063ca91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd15c1c82b8508b69506347126930d4359103bc3f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,184,618 aEthUSDT to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 Safe 1.5.0, two plain keys; three modules (two 14-day Delay, one Roles), all disableable, no guard; take, one-short, swap-run ok. Aave $5.08M, no debt (I read). `operator` fits. MEDIUM."
  claims: "4c46a51cf5a76af2dae424dd1093bd93c44ae0f9698fa846e25da80eaf883766"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holds-2 (1,184,618 aEthUSDT) and taken-2 pass; the front names 2,642 aEthwstETH ($5.1M) first, then aEthUSDT and 225 stETH, which matches value.usd $345.6k; no debt (Aave read zero); MEDIUM unchanged."
  claims: "3c8c48c09e1e4341614f12f3ccbc1ccfc46f921f4e47b1ff778770f0cb5ecb23"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $6,592,165 (was $345,617), equal to the file: $6,246,548 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "aebeef4605ef655c3b2112cbb38835bf4848f4c24921a717e52bd5432f85af14"
related: []
---

## What happens

This Safe obeys both its owners, ECDSA keys. A quantum attacker who derives both can take all it holds, above all 2,642 aEthwstETH and 1,184,618 aEthUSDT. Two owners and three more keys can each act within set limits, and two other Safes can queue any transaction, with a wait of 14 days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd15c1c82b8508b69506347126930d4359103bc3f#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xd15c1c82b8508b69506347126930d4359103bc3f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xd15c1c82b8508b69506347126930d4359103bc3f: verified, name SafeProxy
- value at block 26,738,500: 0.29 ETH + 4 priced tokens = $6,592,165, of it $6,246,548 on deposit, net of debt
- Delay module 0xefae13eb: another Safe (3 of 4) can queue any transaction. It waits 14 days, in which the Safe can skip it.
- Roles module 0x4d885bd7: two of the owners and three more keys can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- Delay module 0x675d920f: another Safe (2 of 4) can queue any transaction. It waits 14 days, in which the Safe can skip it.
- The modules are separate key sets: changing this Safe's owners does not close them. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,642 aEthwstETH ($5.1M), 1,184,618 aEthUSDT ($1.2M), 225 stETH ($0.3M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: 0x96c122e9 paid in 2,288 aEthwstETH, 1,922,314 aEthUSDT and 513,250 aEthUSDC (checks paid-by-funder). 0x96c122e9 also sent owner 0x665c9a31 ETH, and that owner runs the Safe. At the block's prices that is worth about $6.8M, about as much as the $6.6M the Safe holds. About $640k left again after the first of these payments, by a count of all its transfers; the rest covers 90% of the balance or more. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
