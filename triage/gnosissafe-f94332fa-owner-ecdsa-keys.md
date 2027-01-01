---
id: gnosissafe-f94332fa-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf94332fa154adbd22e61f901010c9d2ad70c2886#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1425566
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
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe553e0afffd47dde12883c54cfe0e86dac19451a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x351df491a901fc53c2b3a7766269c08d0e58cd9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x07d9d872eb5cf65f734a28307ee0d457d8daefae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x03e73c992444f4308602fb97d03f42a3028cad8d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  fn: "nonce()(uint256)"
  is: 130
  says: "the Safe has run 130 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf94332fa154adbd22e61f901010c9d2ad70c2886"]
  is: 902719515203500000000
  says: "the Safe holds 903 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030efbff843bd74430000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32efe438bec0c68d0c8c40bd3334be5265dd291d38a4c63a93bd5274292ab026822ac2bb2b0c4afede0d6151ccc3e5fe8020ede760244745b202da935d60f79191b792bba0c147bd937919cd3fa7a6b8547eb8282675d90f38a338f977d37914e264c6a28b1fb0efddd5b13d6842ed43fd990a6330a37831bbfdb594c4a683c041a1c50c500284c313b85a879877116b1acb74498bbf1469bf46755cc6d5e445907bb37dc1919d8519a6c885d29dfca835fa5e2be82e74c40ffcb71d64ca1765f4b041b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf94332fa154adbd22e61f901010c9d2ad70c2886":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030efbff843bd74430000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32efe438bec0c68d0c8c40bd3334be5265dd291d38a4c63a93bd5274292ab026822ac2bb2b0c4afede0d6151ccc3e5fe8020ede760244745b202da935d60f79191b792bba0c147bd937919cd3fa7a6b8547eb8282675d90f38a338f977d37914e264c6a28b1fb0efddd5b13d6842ed43fd990a6330a37831bbfdb594c4a683c041a1c50c500284c313b85a879877116b1acb74498bbf1469bf46755cc6d5e445907bb37dc1919d8519a6c885d29dfca835fa5e2be82e74c40ffcb71d64ca1765f4b041b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030efbff843bd74430000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32efe438bec0c68d0c8c40bd3334be5265dd291d38a4c63a93bd5274292ab026822ac2bb2b0c4afede0d6151ccc3e5fe8020ede760244745b202da935d60f79191b792bba0c147bd937919cd3fa7a6b8547eb8282675d90f38a338f977d37914e264c6a28b1fb0efddd5b13d6842ed43fd990a6330a37831bbfdb594c4a683c041a1c50c500284c313b85a879877116b1acb74498bbf1469bf46755cc6d5e445907bb37dc1919d8519a6c885d29dfca835fa5e2be82e74c40ffcb71d64ca1765f4b041b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf94332fa154adbd22e61f901010c9d2ad70c2886":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf94332fa154adbd22e61f901010c9d2ad70c2886"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d1f01c68e82958f8df345ac5113339d68d2bc4a8/safe-cards/whose/group-4x.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xd5448b06b01b432e56e45e05bb28e15e46b8c9d2"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xd5448b06 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xd5448b06b01b432e56e45e05bb28e15e46b8c9d2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0xffa35bd8a0d56380c9e3ab1aa0bc0dd9ba9456c1"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xffa35bd8 has six of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xffa35bd8a0d56380c9e3ab1aa0bc0dd9ba9456c1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-3
  call: "0x1ad23a52637faa4c6f0adf0bbe71a5cbb6daec83"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x1ad23a52 has six of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x1ad23a52637faa4c6f0adf0bbe71a5cbb6daec83"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-4
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xf0a18d81 has six of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0xf0a18d81c9cb70751896407f1ce0a3a514bc9358"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-5
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x18b0946d has six of the same owners"
  for: [what, notes]
- id: shared-5-need
  call: "0x18b0946d4b48c3fdee720093d336e4e52c0b7fd0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-6
  call: "0x36301dea4176d305060b3606701fc051230ea3bb"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x36301dea has six of the same owners"
  for: [what, notes]
- id: shared-6-need
  call: "0x36301dea4176d305060b3606701fc051230ea3bb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-7
  call: "0x44d15f70426e07714cee9a5b723cbdbb1ccf7abc"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x44d15f70 has six of the same owners"
  for: [what, notes]
- id: shared-7-need
  call: "0x44d15f70426e07714cee9a5b723cbdbb1ccf7abc"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-8
  call: "0x4249f7c4a15852a73cc1b3bc7f18974c4640c9b8"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x4249f7c4 has six of the same owners"
  for: [what, notes]
- id: shared-8-need
  call: "0x4249f7c4a15852a73cc1b3bc7f18974c4640c9b8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-9
  call: "0x09aca508dd4fd3c6df7be5961e4709fb0f81ea5f"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x09aca508 has six of the same owners"
  for: [what, notes]
- id: shared-9-need
  call: "0x09aca508dd4fd3c6df7be5961e4709fb0f81ea5f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-10
  call: "0x77ac934ddfdc14fb997f6008c1d5ecfae2cbaed7"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x77ac934d has six of the same owners"
  for: [what, notes]
- id: shared-10-need
  call: "0x77ac934ddfdc14fb997f6008c1d5ecfae2cbaed7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-11
  call: "0x2eb7f0443c17fabe096c48516ad6add260207973"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x2eb7f044 has six of the same owners"
  for: [what, notes]
- id: shared-11-need
  call: "0x2eb7f0443c17fabe096c48516ad6add260207973"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-12
  call: "0x2b9206999077b9b7af22daa8d5a935c942c3a4d5"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x2b920699 has six of the same owners"
  for: [what, notes]
- id: shared-12-need
  call: "0x2b9206999077b9b7af22daa8d5a935c942c3a4d5"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-13
  call: "0x025d2ee982d28bb516fad61b550e74e249355630"
  fn: "getOwners()(address[])"
  is: ["0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x025d2ee9 has six of the same owners"
  for: [what, notes]
- id: shared-13-need
  call: "0x025d2ee982d28bb516fad61b550e74e249355630"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-14
  call: "0x3bb66b847342209e8a584fa88fe843f263299e47"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x3bb66b84 has six of the same owners"
  for: [what, notes]
- id: shared-14-need
  call: "0x3bb66b847342209e8a584fa88fe843f263299e47"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-15
  call: "0xd469f29d114a0327afe9dbdcf03f35dafa0b2bce"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xd469f29d has six of the same owners"
  for: [what, notes]
- id: shared-15-need
  call: "0xd469f29d114a0327afe9dbdcf03f35dafa0b2bce"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-16
  call: "0xd3621b7ea5062dbcf6daa333c24c651894c5d2ea"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xd3621b7e has six of the same owners"
  for: [what, notes]
- id: shared-16-need
  call: "0xd3621b7ea5062dbcf6daa333c24c651894c5d2ea"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-17
  call: "0x0405b0a460a54320ed71c2df2a606271af8a2e4c"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x0405b0a4 has six of the same owners"
  for: [what, notes]
- id: shared-17-need
  call: "0x0405b0a460a54320ed71c2df2a606271af8a2e4c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-18
  call: "0x1891aad76b9905a4c5b7a0b601a0f454ce31f987"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x1891aad7 has six of the same owners"
  for: [what, notes]
- id: shared-18-need
  call: "0x1891aad76b9905a4c5b7a0b601a0f454ce31f987"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-19
  call: "0x31687cfdd56c6d8c9fe145f7fe5f2f58b1ae21d2"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x31687cfd has six of the same owners"
  for: [what, notes]
- id: shared-19-need
  call: "0x31687cfdd56c6d8c9fe145f7fe5f2f58b1ae21d2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-20
  call: "0x2873657a5f15097a5fecba7d13452e387deccb0d"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x2873657a has six of the same owners"
  for: [what, notes]
- id: shared-20-need
  call: "0x2873657a5f15097a5fecba7d13452e387deccb0d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-21
  call: "0x85303c8ea2da948ac96ecb5fd2798f686f4de9cf"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x85303c8e has six of the same owners"
  for: [what, notes]
- id: shared-21-need
  call: "0x85303c8ea2da948ac96ecb5fd2798f686f4de9cf"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-22
  call: "0x73757504e3f9b79c82617a4e0f1ef0592d101dc9"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x73757504 has six of the same owners"
  for: [what, notes]
- id: shared-22-need
  call: "0x73757504e3f9b79c82617a4e0f1ef0592d101dc9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-23
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xe1fdf98f has six of the same owners"
  for: [what, notes]
- id: shared-23-need
  call: "0xe1fdf98f0dc1695af061692346e53a622e0a599f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-24
  call: "0x13efe153d837721cbc8c0ef9735c4c65f4a947d9"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x13efe153 has six of the same owners"
  for: [what, notes]
- id: shared-24-need
  call: "0x13efe153d837721cbc8c0ef9735c4c65f4a947d9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-25
  call: "0x6ca0337c45dfb63c4c7fdfc41a1f6d9c52b44991"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x6ca0337c has six of the same owners"
  for: [what, notes]
- id: shared-25-need
  call: "0x6ca0337c45dfb63c4c7fdfc41a1f6d9c52b44991"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-26
  call: "0x9e62b3e22801628cbc72f7ae9724080bca05f931"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x9e62b3e2 has six of the same owners"
  for: [what, notes]
- id: shared-26-need
  call: "0x9e62b3e22801628cbc72f7ae9724080bca05f931"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-27
  call: "0x735bfd34e6a71f8eadacdef1bb8284ef01327ceb"
  fn: "getOwners()(address[])"
  is: ["0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0x735bfd34 has six of the same owners"
  for: [what, notes]
- id: shared-27-need
  call: "0x735bfd34e6a71f8eadacdef1bb8284ef01327ceb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-28
  call: "0xbd4400be6d0c0cb932755eaa4b6d6de7c0ab0c5d"
  fn: "getOwners()(address[])"
  is: ["0x07d9d872eb5cf65f734a28307ee0d457d8daefae", "0x82b9d9bd545abc7bbcfcdd5bda3d7f0bdaeb5665", "0xe553e0afffd47dde12883c54cfe0e86dac19451a", "0x351df491a901fc53c2b3a7766269c08d0e58cd9f", "0x8219aea8df45e9f90c4fafec73ea6f97aa0a99c4", "0x03e73c992444f4308602fb97d03f42a3028cad8d"]
  says: "Safe 0xbd4400be has six of the same owners"
  for: [what, notes]
- id: shared-28-need
  call: "0xbd4400be6d0c0cb932755eaa4b6d6de7c0ab0c5d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: key-group
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/423bbe17ab6a4a60d377f472abf59ab1b1b9b1e7/key-groups/bd4400be.md"
  says: "the 29 Safes of these six owners and what each reaches, $55 million together"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-bd4400be-owner-ecdsa-keys, safe-d5448b06-staked-eth-owner-keys, gnosissafe-ffa35bd8-staked-eth-owner-keys, safe-1ad23a52-staked-eth-owner-keys, safe-f0a18d81-staked-eth-owner-keys, safe-18b0946d-staked-eth-owner-keys, safe-36301dea-staked-eth-owner-keys, safe-44d15f70-staked-eth-owner-keys, safe-4249f7c4-staked-eth-owner-keys, safe-09aca508-owner-ecdsa-keys, gnosissafe-77ac934d-staked-eth-owner-keys, gnosissafe-2eb7f044-staked-eth-owner-keys, gnosissafe-2b920699-staked-eth-owner-keys, safe-025d2ee9-owner-ecdsa-keys, safe-3bb66b84-staked-eth-owner-keys, gnosissafe-d469f29d-staked-eth-owner-keys, gnosissafe-d3621b7e-owner-ecdsa-keys, gnosissafe-0405b0a4-staked-eth-owner-keys, gnosissafe-1891aad7-staked-eth-owner-keys, safe-31687cfd-staked-eth-owner-keys, safe-2873657a-staked-eth-owner-keys, safe-85303c8e-staked-eth-owner-keys, safe-73757504-staked-eth-owner-keys, safe-e1fdf98f-staked-eth-owner-keys, safe-13efe153-staked-eth-owner-keys, gnosissafe-6ca0337c-staked-eth-owner-keys, gnosissafe-9e62b3e2-staked-eth-owner-keys, safe-735bfd34-staked-eth-owner-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 903 ETH. Three of the same keys also open 28 more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf94332fa154adbd22e61f901010c9d2ad70c2886#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xf94332fa154adbd22e61f901010c9d2ad70c2886) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf94332fa154adbd22e61f901010c9d2ad70c2886: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 902.72 ETH + 3 priced tokens = $1,425,566
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $1.39M, USDC $36k.
- Shared keys: one forgery of three keys reaches 28 more Safes. 24 of them receive the withdrawals of staked ether, $43.6M with what they hold, and have their own cards, listed in `related`; taking stake needs weeks. The other four: 0xbd4400be, $5.0M; 0xd3621b7e, $3.0M; 0x09aca508, $1.3M; 0x025d2ee9, $1.1M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x0405b0a4, a wallet contract tied to the owners, paid in $49k; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x477b8d5e ($86.1M), 0xa9bff538 ($36.6M), 0x9a57014e ($9.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
