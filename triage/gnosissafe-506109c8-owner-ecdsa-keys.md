---
id: gnosissafe-506109c8-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x506109c8c43b1838a466f37dc3f57019fa0537ca#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1857568
  whose: mixed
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
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "getOwners()(address[])"
  is: ["0xd0cf133441022fd7ed28019d8ebbccb98c9fce14", "0x0b8d3abb07291a74845a75aca47eb9d6a3ef19cf"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd0cf133441022fd7ed28019d8ebbccb98c9fce14"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0b8d3abb07291a74845a75aca47eb9d6a3ef19cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "nonce()(uint256)"
  is: 141
  says: "the Safe has run 141 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xde034cad2f21be4bac3cd9000c94ea1a312184db"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x9e8449a4a9d14a98f2e1507d104216086962928b"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x9e8449a4a9d14a98f2e1507d104216086962928b"
  is: empty
  says: "0x9e8449a4 has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "a queued transaction waits 4,838,400 seconds, 56 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  fn: "owner()(address)"
  is: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  fn: "target()(address)"
  is: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  data: "0x468721a7000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9e8449a4a9d14a98f2e1507d104216086962928b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x9e8449a4 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xde034cad2f21be4bac3cd9000c94ea1a312184db"
  data: "0x468721a7000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de034cad2f21be4bac3cd9000c94ea1a312184db"
  from: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 881466807823
  says: "the Safe holds 881,467 aEthEURC"
  for: [what, evidence-3]
- id: taken
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000cd3b84160f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821674fdba197ccc2d0d15b02a834b6ec9ec00ea7ebf165b89dce1c20ade6fedaa4f46fabf6039f53a9f19af4a83cb8e7b1f9db6292b1812cd3e12e18c126687931b31448a153889b3f7ddc1c4009403cddc5936d8aaaee45c36dd0ac2d665c9b282319b9a65c608123873dbac9a82787ab3d40cbf265ac1a36d72088a694166f8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x506109c8c43b1838a466f37dc3f57019fa0537ca":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthEURC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000cd3b84160f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821674fdba197ccc2d0d15b02a834b6ec9ec00ea7ebf165b89dce1c20ade6fedaa4f46fabf6039f53a9f19af4a83cb8e7b1f9db6292b1812cd3e12e18c126687931b31448a153889b3f7ddc1c4009403cddc5936d8aaaee45c36dd0ac2d665c9b282319b9a65c608123873dbac9a82787ab3d40cbf265ac1a36d72088a694166f8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000cd3b84160f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821674fdba197ccc2d0d15b02a834b6ec9ec00ea7ebf165b89dce1c20ade6fedaa4f46fabf6039f53a9f19af4a83cb8e7b1f9db6292b1812cd3e12e18c126687931b31448a153889b3f7ddc1c4009403cddc5936d8aaaee45c36dd0ac2d665c9b282319b9a65c608123873dbac9a82787ab3d40cbf265ac1a36d72088a694166f8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x506109c8c43b1838a466f37dc3f57019fa0537ca":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0cf133441022fd7ed28019d8ebbccb98c9fce14000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0cf133441022fd7ed28019d8ebbccb98c9fce14000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 383141991672015926534373
  says: "the Safe holds 383,142 sUSDS"
  for: [what, notes]
- id: taken-2
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000051222b42bc6d067320e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828b97aa40164aa10f0ec502687f5a0b45c5b17f17017fa04ee8c2a615b73a8f7308cfc3095c7375f87022d9dc7bf2112dd23249f6520587dc507cc0a10383ac241b91ad0751775769d279185c4dbf93d9ebb603e4a944009551e722e6f0191d4acf78df7a40340d76101f7d4b8c78e25e6fd790a86e64ef971a77bc3c96144e34991c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x506109c8c43b1838a466f37dc3f57019fa0537ca":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 383,142 sUSDS to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 146000000000000000000
  says: "the Safe holds 146 ETH"
  for: [what, notes]
- id: holds-note-1
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 203141023829
  says: "the Safe holds 203,141 aEthUSDC"
  for: [notes]
- id: holds-note-2
  call: "0x1abaea1f7c830bd89acc67ec4af516284b1bc33c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 35708213158
  says: "the Safe holds 35,708 EURC"
  for: [notes]
- id: holds-note-3
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x506109c8c43b1838a466f37dc3f57019fa0537ca"]
  is: 49841139
  says: "the Safe holds 0.50 WBTC"
  for: [notes]
- id: owners-then
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "getOwners()(address[])"
  is: ["0x653b98a11557f433289fc59ee52c764186c29d7f", "0x0b8d3abb07291a74845a75aca47eb9d6a3ef19cf"]
  at: 23260556
  says: "the two owners of this Safe when 0xcb4755ea paid in"
  for: [notes, whose]
- id: payer-owners-then
  call: "0xcb4755ea7c0c05b6041c2a58f07bd922a37401fd"
  fn: "getOwners()(address[])"
  is: ["0x653b98a11557f433289fc59ee52c764186c29d7f", "0x0b8d3abb07291a74845a75aca47eb9d6a3ef19cf"]
  at: 23260556
  says: "Safe 0xcb4755ea had the same two owners then"
  for: [notes, whose]
- id: payer-threshold-then
  call: "0xcb4755ea7c0c05b6041c2a58f07bd922a37401fd"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 23260556
  says: "and needed both"
  for: [notes, whose]
- id: threshold-then
  call: "0x506109c8c43b1838a466f37dc3f57019fa0537ca"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 23260556
  says: "as this Safe did"
  for: [notes, whose]
- id: payer-pays
  logs: "0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cb4755ea7c0c05b6041c2a58f07bd922a37401fd", "0x000000000000000000000000506109c8c43b1838a466f37dc3f57019fa0537ca"]
  from: 23260556
  to: 23260556
  count: 1
  says: "in that block 0xcb4755ea paid 187,747 aEthEURC into this Safe"
  for: [notes, whose]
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

This Safe obeys both its owners, ECDSA keys. A quantum attacker who derives both can take all it holds, above all 881,467 aEthEURC, 383,142 sUSDS and 146 ETH. One more key can queue any transaction in its delay module; it runs after 56 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x506109c8c43b1838a466f37dc3f57019fa0537ca#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthEURC](https://etherscan.io/address/0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0?a=0x506109c8c43b1838a466f37dc3f57019fa0537ca) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x506109c8c43b1838a466f37dc3f57019fa0537ca: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 146.00 ETH + 4 priced tokens = $1,857,568, of it $1,141,021 on deposit, net of debt
- Delay module 0xde034cad: one more key can queue any transaction. It waits 56 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 881,467 aEthEURC ($0.9M), 383,142 sUSDS ($0.4M), 146 ETH ($0.2M), 203,141 aEthUSDC ($0.2M), 35,708 EURC ($38k), 0.50 WBTC ($24k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. The largest payer, Safe 0xcb4755ea, left $0.38M; accounts with no tie to an owner left about as much. When 0xcb4755ea paid in, it had the same two owners as this Safe and both needed both, so it is the same operator (census ruling on #6877). Its own money came partly from 0x0b8d3abb, an owner of both. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: who paid in read; `whose` stays open, because the payer sent the signer less than half of its ETH (#6716).
- 2026-12-31: `whose` set to mixed: a Safe of the same operator paid in (#6716).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
