---
id: gnosissafe-e094a223-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5324990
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
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  fn: "getOwners()(address[])"
  is: ["0x1134616ec51e6546b6822cd5a02a97e0751093ed", "0xc2d02a5f752f92b183b3c3769c0905abbf368a01", "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc", "0x162567ab6477cd22e41b76a2527418e75cf28134", "0x178a4f8f203968c01ef31a0555209a311514443a"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1134616ec51e6546b6822cd5a02a97e0751093ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc2d02a5f752f92b183b3c3769c0905abbf368a01"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x162567ab6477cd22e41b76a2527418e75cf28134"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x178a4f8f203968c01ef31a0555209a311514443a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  fn: "nonce()(uint256)"
  is: 475
  says: "the Safe has run 475 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegate-1
  code: "0x162567ab6477cd22e41b76a2527418e75cf28134"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x162567ab6477cd22e41b76a2527418e75cf28134", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976388, 1]
  says: "0x162567ab may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-1-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000e094a22330b1eb7d69bb6342a63c59c07c1a5b4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162567ab6477cd22e41b76a2527418e75cf2813400000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x162567ab6477cd22e41b76a2527418e75cf28134"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000e094a22330b1eb7d69bb6342a63c59c07c1a5b4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162567ab6477cd22e41b76a2527418e75cf2813400000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976317, 3]
  says: "0x186e5050 may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-2-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000e094a22330b1eb7d69bb6342a63c59c07c1a5b4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186e505097bfa1f3cf45c2c9d7a79de6632c3cdc00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0x178a4f8f203968c01ef31a0555209a311514443a"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x178a4f8f203968c01ef31a0555209a311514443a", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976386, 1]
  says: "0x178a4f8f may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-3-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000e094a22330b1eb7d69bb6342a63c59c07c1a5b4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000178a4f8f203968c01ef31a0555209a311514443a00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x178a4f8f203968c01ef31a0555209a311514443a"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: allowance-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x162567ab6477cd22e41b76a2527418e75cf28134", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976355, 1]
  says: "0x162567ab may also send 10 stETH each day"
  for: [notes]
- id: allowance-2-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976387, 1]
  says: "0x186e5050 may also send 10 stETH each day"
  for: [notes]
- id: allowance-3-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c", "0x178a4f8f203968c01ef31a0555209a311514443a", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976409, 1]
  says: "0x178a4f8f may also send 10 stETH each day"
  for: [notes]
- id: steth-held
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"]
  is: 226736133153026356
  says: "the Safe holds 0.2267 stETH"
  for: [notes]
- id: module-off
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"]
  is: 4832769117208
  says: "the Safe holds 4,832,769 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000465377c8c180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bc8802836c031613e6da249da8570249fcbc3ae72c44f062623ae1649d1a01871f2bf6d0da2a95dcf79d2e92251423943ce0b9ab660dce88e5d0e76804af9561c294693358d2a648e03339445a29cbed5f38c619b90d9404bd11f79bab69ce6226040235518d89a110c701be78dfc7ec9a39977d173af40ddebc8ad9fc1825a3f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000465377c8c180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bc8802836c031613e6da249da8570249fcbc3ae72c44f062623ae1649d1a01871f2bf6d0da2a95dcf79d2e92251423943ce0b9ab660dce88e5d0e76804af9561c294693358d2a648e03339445a29cbed5f38c619b90d9404bd11f79bab69ce6226040235518d89a110c701be78dfc7ec9a39977d173af40ddebc8ad9fc1825a3f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000465377c8c180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bc8802836c031613e6da249da8570249fcbc3ae72c44f062623ae1649d1a01871f2bf6d0da2a95dcf79d2e92251423943ce0b9ab660dce88e5d0e76804af9561c294693358d2a648e03339445a29cbed5f38c619b90d9404bd11f79bab69ce6226040235518d89a110c701be78dfc7ec9a39977d173af40ddebc8ad9fc1825a3f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001134616ec51e6546b6822cd5a02a97e0751093ed000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001134616ec51e6546b6822cd5a02a97e0751093ed000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d152-261f-70ac-8eac-9fc1f317e407, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 2-of-5 Safe of plain ECDSA owners; its Allowance Module lets three owner-delegates spend 10 ETH or 10 stETH a day and the Safe can disable it; swapOwner and the legacy selector hold; the two-key run empties 4.83M USDC; whose mixed 85-88%."
  claims: "3182e8dd35863e7497a1e9c5f21e285cefa19ed99e69b16ed9584446203ba32d"
related: []
---

## What happens

This Safe obeys two of its five owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,832,769 USDC. Three of the owner keys can also each send 10 ETH a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 320.00 ETH + 8 priced tokens = $5,324,990
- The Allowance Module is a separate key set of three delegates, each also an owner. Each may also send 10 stETH a day; the Safe holds 0.23 stETH. Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $4.83M, ETH $493k. `value.usd` doesn't count COW $367k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $21.2M and took out $26.5M, 0x186e5050 the most. Two former owners count as owners. Of what it holds today, 85 to 88% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x65c4b6fe ($27.7M), 0xc57bd40f ($20.0M), 0xb671e841 ($19.5M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
