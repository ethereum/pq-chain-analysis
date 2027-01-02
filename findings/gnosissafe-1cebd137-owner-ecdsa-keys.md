---
id: gnosissafe-1cebd137-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cebd13797636b94c5cad7108cebe42d2fce7732#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4540047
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
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getOwners()(address[])"
  is: ["0xd141c6079a3cf776eb86e7c5211f4af685fbbc92", "0x9d7bd8de21c21fef18c09d337df78d7ebee05a11", "0x42a285ab44114ee4d76054056e4c7c78ae01befb", "0x6859da14835424957a1e6b397d8026b1d9ff7e1e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd141c6079a3cf776eb86e7c5211f4af685fbbc92"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9d7bd8de21c21fef18c09d337df78d7ebee05a11"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x42a285ab44114ee4d76054056e4c7c78ae01befb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6859da14835424957a1e6b397d8026b1d9ff7e1e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "nonce()(uint256)"
  is: 1535
  says: "the Safe has run 1,535 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x2958582207cd570a85c4a0630cbc3dfed599935d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [what, notes]
- id: module-code
  code: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  is: contract
  says: "the module is a contract; Etherscan and Sourcify have no source for it"
  for: [what, notes]
- id: module-calls
  bytecode: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  has: "6357b89883"
  says: "the one call the module makes through the Safe is claimRewardsToSelf, which pays the Safe itself"
  for: [what, notes]
- id: module-target
  bytecode: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  has: "7f0000000000000000000000008164cc65827dcfe994ab23944cbc90e0aa80bfcb"
  says: "it goes to a fixed address, Aave's rewards contract 0x8164cc65"
  for: [what, notes]
- id: module-claim
  call: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  data: "0x491c18fa0000000000000000000000000000000000000000000000000000000000000060ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000032a6268f9ba3642dda7892add74f1d34469a4259000000000000000000000000000000000000000000000000000000000000000200000000000000000000000032a6268f9ba3642dda7892add74f1d34469a42590000000000000000000000001c0e06a0b1a4c160c17545ff2a951bfca57c0002"
  from: "0x4b2332ee92531ae2c6f032a20f247fcaacd9bd30"
  is: "0x"
  says: "the approved account 0x4b2332ee can make that claim"
  for: [notes]
- id: module-claim-other
  call: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  data: "0x491c18fa0000000000000000000000000000000000000000000000000000000000000060ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000032a6268f9ba3642dda7892add74f1d34469a4259000000000000000000000000000000000000000000000000000000000000000200000000000000000000000032a6268f9ba3642dda7892add74f1d34469a42590000000000000000000000001c0e06a0b1a4c160c17545ff2a951bfca57c0002"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000022161000000000000000000000000000000000000000000000000000000000000"
  says: "any other account is refused"
  for: [what, notes]
- id: module-no-add
  call: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  data: "0x5422224e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x4b2332ee92531ae2c6f032a20f247fcaacd9bd30"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000022161000000000000000000000000000000000000000000000000000000000000"
  says: "the approved account cannot approve another one"
  for: [notes]
- id: module-no-run
  call: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  data: "0xd8a6e4e3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4b2332ee92531ae2c6f032a20f247fcaacd9bd30"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000022161000000000000000000000000000000000000000000000000000000000000"
  says: "nor use the module's function that calls any address: that one is the Safe's alone"
  for: [what, notes]
- id: module-off
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002958582207cd570a85c4a0630cbc3dfed599935d"
  from: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [notes]
- id: no-guard
  storage: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1cebd13797636b94c5cad7108cebe42d2fce7732"]
  is: 30215100092
  says: "the Safe holds 302 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cebd13797636b94c5cad7108cebe42d2fce7732":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 30.22 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cebd13797636b94c5cad7108cebe42d2fce7732":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d141c6079a3cf776eb86e7c5211f4af685fbbc92000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d141c6079a3cf776eb86e7c5211f4af685fbbc92000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x1cebd13797636b94c5cad7108cebe42d2fce7732"]
  is: [1792162417879229, 1348834352171692, 102817206310483, 8480, 8100, 1126805309608521100]
  says: "Aave counts $17.9M of this Safe's deposits and $13.5M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1cebd13797636b94c5cad7108cebe42d2fce7732"]
  is: 2258789484713173457413
  says: "the Safe holds 2,259 aEthWETH"
  for: [what, notes]
- id: taken-2
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000003d398026622e2b0d02000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f648d3134e89ac591ccfe812563f7a5af6362cda54ca958573e52474ee5bcd61681949278dce0e06c3d06353e63569ff43859a8ce57d0d8b2499ae05cffd1e061c6b873ab378d57171fa50fbf66556816b838f06f3d3cfe3df5496d0ed06048e3e3bc1610908832b40c0ade1c57340d248ee9a661ee8d9e7dc0e7b03835b406e131c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cebd13797636b94c5cad7108cebe42d2fce7732":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 1,129 aEthWETH to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two test owner keys send 10% of the aEthcbBTC at the block and the real owners' Safe refuses the same call; the one module can only claim Aave rewards to the Safe."
  claims: "b71fdea57f80217270e490bc501ad9975fcb9cda6715373480d6401815a0ee56"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holding 2,259 aEthWETH ($3.46M at ETH $1533.11) and 302 aEthcbBTC ($14.48M at BTC $47,919) match the node; Aave debt $13.49M; Aave collateral $17.92M is these two; checks hold."
  claims: "5581fa81776681c1a6bed4ea18ec541c9a9391718bc8550ef34e83ed5634e7b3"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $4,540,047 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "f280ed47d9662ea17ee2cbde74b9a63e59fdd277b8028479e28cd1b6d002a2d7"
related: []
---

## What happens

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 302 aEthcbBTC and 2,259 aEthWETH, less the $13.5M it owes Aave. Its one module can only claim the Safe's own Aave rewards, to the Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1cebd13797636b94c5cad7108cebe42d2fce7732#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 30.22 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0x1cebd13797636b94c5cad7108cebe42d2fce7732) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 10 priced tokens = $4,540,047, of it $4,540,047 on deposit, net of debt
- The module 0x29585822 has no published source; read from its bytecode, it moves nothing out. An approved account may call one function, 0x491c18fa, which has the Safe call claimRewardsToSelf at Aave's rewards contract. Its four other functions answer the Safe alone. 0x4b2332ee, the only account seen using it, did so 176 times. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 302 aEthcbBTC ($14.5M), 2,259 aEthWETH ($3.5M). It owes $13.5M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $17.9M of deposits against $13.5M of debt, so $4.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read for #6709 from Etherscan's full lists of the Safe's transfers up to block 26,738,500, by full address and with every payment counted, not re-run here. It covers ETH, the tokens Aave's oracle prices and their Aave deposits, at that block's prices. The owners' accounts paid in $133.0M and took out $84.8M, and protocols paid $4.2M more straight to them. The largest other account, 0xa9d1e08c, left $174.5M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-30: read for #6709: the module only claims rewards to the Safe, so it is no second way in; the reason and the action no longer name it; the amounts under Checks recounted.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
