---
id: gnosissafe-3a583b2f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a583b2f552c8eb81e6fc1baa04362930e716232#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5163030
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  fn: "getOwners()(address[])"
  is: ["0x5bc0d5cb6ceca3f1a94bdc89510573ecf2f1c5b8", "0x33319f8a9b8534230e0e854caa03e7e77009dc55", "0x684c9ad4f369581b8eb1cde9604610ac28da06bb"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5bc0d5cb6ceca3f1a94bdc89510573ecf2f1c5b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x33319f8a9b8534230e0e854caa03e7e77009dc55"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x684c9ad4f369581b8eb1cde9604610ac28da06bb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  fn: "nonce()(uint256)"
  is: 50
  says: "the Safe has run 50 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x108e438029c34bcb245238fb16ef7f591baba89a"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0x108e438029c34bcb245238fb16ef7f591baba89a"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x108e4380 is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0x108e438029c34bcb245238fb16ef7f591baba89a"
  fn: "getOwners()(address[])"
  is: ["0x5bc0d5cb6ceca3f1a94bdc89510573ecf2f1c5b8", "0x684c9ad4f369581b8eb1cde9604610ac28da06bb", "0x33319f8a9b8534230e0e854caa03e7e77009dc55"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "a queued transaction waits 4,838,400 seconds, 56 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  fn: "owner()(address)"
  is: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  fn: "target()(address)"
  is: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  data: "0x468721a7000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x108e438029c34bcb245238fb16ef7f591baba89a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x108e4380 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x1efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  data: "0x468721a7000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001efa8c5c18799f13f19a9628b2ac01ffb3c3d12d"
  from: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeef088055857739c12cd3765f20b7679def0f51"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3a583b2f552c8eb81e6fc1baa04362930e716232"]
  is: 2928232694781551183091769
  says: "the Safe holds 2,928,233 steakUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000026c13cffd7615bb635839000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40aab45494e992e9de8df0d421ad7b1442c944a8782857cdff17bff4056aba8774896ebdedbdf5df52b1fe9ff782360a4e85db3cc00553566bd0c8e55ac5eff1ca3419675c70108145876e7d007308514fb311ddb0607adb68bdd656dccc3752d6a437f330418ee669f4c2f8f3698a45dd891f613a93cb3a7f0f9614960730c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3a583b2f552c8eb81e6fc1baa04362930e716232":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the steakUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000026c13cffd7615bb635839000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40aab45494e992e9de8df0d421ad7b1442c944a8782857cdff17bff4056aba8774896ebdedbdf5df52b1fe9ff782360a4e85db3cc00553566bd0c8e55ac5eff1ca3419675c70108145876e7d007308514fb311ddb0607adb68bdd656dccc3752d6a437f330418ee669f4c2f8f3698a45dd891f613a93cb3a7f0f9614960730c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000026c13cffd7615bb635839000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40aab45494e992e9de8df0d421ad7b1442c944a8782857cdff17bff4056aba8774896ebdedbdf5df52b1fe9ff782360a4e85db3cc00553566bd0c8e55ac5eff1ca3419675c70108145876e7d007308514fb311ddb0607adb68bdd656dccc3752d6a437f330418ee669f4c2f8f3698a45dd891f613a93cb3a7f0f9614960730c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3a583b2f552c8eb81e6fc1baa04362930e716232":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005bc0d5cb6ceca3f1a94bdc89510573ecf2f1c5b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005bc0d5cb6ceca3f1a94bdc89510573ecf2f1c5b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3a583b2f552c8eb81e6fc1baa04362930e716232"]
  is: 3356426465201
  says: "the Safe holds 3,356,426 USDC"
  for: [what, notes]
- id: taken-2
  call: "0x3a583b2f552c8eb81e6fc1baa04362930e716232"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000030d7a9b6fb1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8c493cd8024eaeed33420f9015bc883f1b9078c91d2f629b4c7f1f10218376e34be56a212e5efaf690e312b6b009e5baafcb497641abd4aab90548c387ed1f31c13cf4b343b5b084a7661c2d40c37c69ac63fa435a8641026758c291603ecc0023eb048913d33c5563fd630f90b892de8c179feba31186cd892657c2afcc854eb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3a583b2f552c8eb81e6fc1baa04362930e716232":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 3,356,426 USDC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3a583b2f552c8eb81e6fc1baa04362930e716232"]
  is: 1113065541020124923509
  says: "the Safe holds 1,113 ETH"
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,356,426 USDC and 2,928,233 steakUSDC. Another Safe (1 of 3) can queue any transaction in its delay module; it runs after 56 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3a583b2f552c8eb81e6fc1baa04362930e716232#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [steakUSDC](https://etherscan.io/address/0xbeef088055857739c12cd3765f20b7679def0f51?a=0x3a583b2f552c8eb81e6fc1baa04362930e716232) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x3a583b2f552c8eb81e6fc1baa04362930e716232: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 1,113.07 ETH + 5 priced tokens = $5,163,030
- Delay module 0x1efa8c5c: another Safe (1 of 3) can queue any transaction. It waits 56 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,356,426 USDC ($3.4M), 2,928,233 steakUSDC ($3.1M), 1,113 ETH ($1.7M), 397,542 EKUBO ($0.4M), 32,796 ENS ($90k), 33.95 wstETH ($65k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Who paid in, over its whole life, from Etherscan's lists, not re-run here: 0xae2d4617 $6.0M, an account that has sent 1.9 million transactions and names no owner. $3.4M of USDC came through Circle's cross-chain transfer, and the messages name one sender on Starknet, 0x057278d8…a182. 0xae09159c only relayed the largest of them. Owner 0x5bc0d5cb paid in 395,806 USDC and 178,542 EKUBO after the Safe had sent him 6,675,800 STRK and 220,602 EKUBO, worth more. So nothing shows that any of it is the owners' own.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open again: a cross-chain mint had been counted for the account that relayed it, and the owner had returned the Safe's own money (#6716).
