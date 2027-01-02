---
id: safe-13134b8d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13134b8d770907ecb263cb88a67f9af833007afc#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 23290250
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  fn: "getOwners()(address[])"
  is: ["0xa5be3cba6d6b393779d9d0f833fdf7a0e74f684e", "0xbbaea96e7b3f03ec198dae1d590cb4d782709522", "0x65d8659703411d96deab2deeb7c9f43a993dc89c", "0x8785aa39d795017770e9f9d31db224362096cccd", "0x4e8256cb6bbeec535c42a4bf4c34694300118525", "0x307b2a5491b6011dafd9429fe61ceee09c83e9a5"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa5be3cba6d6b393779d9d0f833fdf7a0e74f684e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbbaea96e7b3f03ec198dae1d590cb4d782709522"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x65d8659703411d96deab2deeb7c9f43a993dc89c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8785aa39d795017770e9f9d31db224362096cccd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4e8256cb6bbeec535c42a4bf4c34694300118525"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x307b2a5491b6011dafd9429fe61ceee09c83e9a5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  fn: "nonce()(uint256)"
  is: 127
  says: "the Safe has run 127 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegate-1
  code: "0xa5be3cba6d6b393779d9d0f833fdf7a0e74f684e"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: delegate-2
  code: "0x307b2a5491b6011dafd9429fe61ceee09c83e9a5"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: delegate-3
  code: "0xbbaea96e7b3f03ec198dae1d590cb4d782709522"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc", "0xa5be3cba6d6b393779d9d0f833fdf7a0e74f684e", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [100000000000, 0, 10080, 29968545, 3]
  says: "0xa5be3cba may send 100,000 USDT each week (10,080 minutes)"
  for: [what, action, notes]
- id: allowance-2
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc", "0x307b2a5491b6011dafd9429fe61ceee09c83e9a5", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29976022, 13]
  says: "0x307b2a54 may send 100,000 USDC each week (10,080 minutes)"
  for: [what, action, notes]
- id: allowance-3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc", "0xbbaea96e7b3f03ec198dae1d590cb4d782709522", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29975706, 1]
  says: "0xbbaea96e may send 100,000 USDC each week (10,080 minutes)"
  for: [what, action, notes]
- id: allowance-4
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc", "0xbbaea96e7b3f03ec198dae1d590cb4d782709522", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [100000000000, 0, 10080, 29975980, 6]
  says: "0xbbaea96e may send 100,000 USDT each week (10,080 minutes)"
  for: [what, action, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc"]
  is: 27661115458486360515920739
  says: "the Safe holds 27,661,115 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000016e17812dc3e966cf5c3630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38500d108b1a976c383b5da91988fabb8e88e01bc3c35c3206cf363f3a05172a3341b1089aabd3607e958e76be60f84c7fe4f91813c9937a3a9a62e6d7551fa811ce71361ceb37b481abf0cab1f7e73ef6f0b09468f6829ceb49f830a375195ba8400339fcdfac101eb920adbd6ae9d12bd44feda7168ac4bb2d96965cd9e3ad64d1b30aadaa40a8b1620d81802974ede9c2375b9a41f9e6b07ab674312e7c8bfd91b6f5cc56ff4297e82d528737865d1b9f70fdede1c2066c5f9b3350b3e887698941c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x13134b8d770907ecb263cb88a67f9af833007afc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000016e17812dc3e966cf5c3630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38500d108b1a976c383b5da91988fabb8e88e01bc3c35c3206cf363f3a05172a3341b1089aabd3607e958e76be60f84c7fe4f91813c9937a3a9a62e6d7551fa811ce71361ceb37b481abf0cab1f7e73ef6f0b09468f6829ceb49f830a375195ba8400339fcdfac101eb920adbd6ae9d12bd44feda7168ac4bb2d96965cd9e3ad64d1b30aadaa40a8b1620d81802974ede9c2375b9a41f9e6b07ab674312e7c8bfd91b6f5cc56ff4297e82d528737865d1b9f70fdede1c2066c5f9b3350b3e887698941c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000016e17812dc3e966cf5c3630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38500d108b1a976c383b5da91988fabb8e88e01bc3c35c3206cf363f3a05172a3341b1089aabd3607e958e76be60f84c7fe4f91813c9937a3a9a62e6d7551fa811ce71361ceb37b481abf0cab1f7e73ef6f0b09468f6829ceb49f830a375195ba8400339fcdfac101eb920adbd6ae9d12bd44feda7168ac4bb2d96965cd9e3ad64d1b30aadaa40a8b1620d81802974ede9c2375b9a41f9e6b07ab674312e7c8bfd91b6f5cc56ff4297e82d528737865d1b9f70fdede1c2066c5f9b3350b3e887698941c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x13134b8d770907ecb263cb88a67f9af833007afc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a5be3cba6d6b393779d9d0f833fdf7a0e74f684e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a5be3cba6d6b393779d9d0f833fdf7a0e74f684e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc"]
  is: 15724343142
  says: "the Safe holds 157 WBTC"
  for: [what, notes]
- id: taken-2
  call: "0x13134b8d770907ecb263cb88a67f9af833007afc"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000003a93e6f660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a7f95704955e6d1b4110cee917d4a915cad3ff72262e90a0f1652bdf643ad2c237b4b9ec718076bcac9c9909d243fb432464638603c30521ef7e93d694d95ef51c22aa39721767814a868809a7b3d19f73b72b67fdedc5363063ddfe15f5a5482f03183d0df81156013a6056c84c2679ba2259857a861c27ece8daeecd254c97091cd65521dcfe84e3c5d909dc182c26dc5068d64158a9bac44369d1051816722e8e17611771c0e8e66cb6fec952c6e7204afe73da1b4f1b1085c0679d8d04d994de1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x13134b8d770907ecb263cb88a67f9af833007afc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 157 WBTC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x13134b8d770907ecb263cb88a67f9af833007afc"]
  is: 6857622204489
  says: "the Safe holds 6,857,622 aEthUSDT"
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
  note: "tools/verify_card.py, another model, from --prepare: Three test owner keys send all 27,661,115 USDY at the block; the real Safe refuses it, and the four allowances of the module are read at the block."
  claims: "534b1d9cb33ccce6bd4715ce90d6318cbe8e0c81c405536054d5c5eb0756ca3a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDY $32.0M (oracle 1.1585), 157 WBTC $7.53M, 6,857,622 aEthUSDT $6.86M, stETH $4.64M, ETH $2.93M match the node; Aave debt is 0; the run moves all 157 WBTC; checks hold."
  claims: "4182d04471bc0b6019892feb5b03b7752f31cb4de580e3e37d53c8fc0efbb5fc"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $23,290,250 equals the tool's figure (verify --value, deposits net of debt); aEthUSDT $6.9M on deposit plus the priced ETH and tokens; changed sentences match; nothing else changed."
  claims: "84b3db2ecc3a1da08bbb2914be80ab02b921b7d34c3cec7fd1f663b632914e0d"
related: []
---

## What happens

This Safe obeys three of its six owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 27,661,115 USDY, 157 WBTC and 6,857,622 aEthUSDT. Its Allowance Module also lets three of the owners each send 100,000 USDC or USDT a week, on one signature.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x13134b8d770907ecb263cb88a67f9af833007afc#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0x13134b8d770907ecb263cb88a67f9af833007afc) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x13134b8d770907ecb263cb88a67f9af833007afc: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 1,909.37 ETH + 7 priced tokens = $23,290,250, of it $6,850,833 on deposit, net of debt
- The Allowance Module obeys three of the owners, each alone; one of them may send both tokens. It keeps obeying those keys when the owners change, so it has to be disabled too. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 27,661,115 USDY ($32.0M), 157 WBTC ($7.5M), 6,857,622 aEthUSDT ($6.9M), 3,027 stETH ($4.6M), 1,909 ETH ($2.9M), 972,252 USDC ($1.0M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read for #6709 from Etherscan's full lists of the Safe's transfers up to block 26,738,500, by full address and with every payment counted, not re-run here. It covers ETH, the tokens Aave's oracle prices and their Aave deposits, at that block's prices. The owners' accounts paid in $6.0M and took out $0.4M; in tokens that oracle doesn't price, they paid in 32,661,115 USDY and took out 14,340,227 USDY and 416 stETH. Other accounts left $109.0M, the largest 0x20ccdedb with $32.3M, and none of the large ones funded an owner. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-30: read and confirmed for #6709; the amounts under Checks recounted.
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
