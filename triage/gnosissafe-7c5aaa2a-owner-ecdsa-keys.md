---
id: gnosissafe-7c5aaa2a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c5aaa2a20b01df027ad032f7a768ac015e77b86#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 27359261
  whose:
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
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  fn: "getOwners()(address[])"
  is: ["0x47c4d6e3c7ba18ebda89fef28109d79390b4bec8", "0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6", "0x8ffd6a5c4ae3e73d75da67883dd41b7846831840"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x47c4d6e3c7ba18ebda89fef28109d79390b4bec8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8ffd6a5c4ae3e73d75da67883dd41b7846831840"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  fn: "nonce()(uint256)"
  is: 29
  says: "the Safe has run 29 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe00000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b8600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000034e7d686494e261fc18608de065851444a299dd30000000000000000000000008ffd6a5c4ae3e73d75da67883dd41b7846831840000000000000000000000000ef575c35b84d1bd3d9af7cbd0be89bf3772433f600000000000000000000000013b9a188b5de2e77361656b57ed3b39b24997898"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0x34e7d686494e261fc18608de065851444a299dd3"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x7c5aaa2a20b01df027ad032f7a768ac015e77b86", "0x34e7d686494e261fc18608de065851444a299dd3", "0x0000000000000000000000000000000000000000"]
  is: [2000000000000000000, 0, 1440, 29976063, 1]
  says: "0x34e7d686 may send 2 ETH a day"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000034e7d686494e261fc18608de065851444a299dd300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x34e7d686494e261fc18608de065851444a299dd3"
  is: "0x"
  says: "that key alone sends 2 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000034e7d686494e261fc18608de065851444a299dd300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x8ffd6a5c4ae3e73d75da67883dd41b7846831840"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x7c5aaa2a20b01df027ad032f7a768ac015e77b86", "0x8ffd6a5c4ae3e73d75da67883dd41b7846831840", "0x0000000000000000000000000000000000000000"]
  is: [2000000000000000000, 0, 1440, 29976058, 3]
  says: "0x8ffd6a5c may send 2 ETH a day"
  for: [what, action, notes]
- id: allowance-2-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000001bc16d674ec80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ffd6a5c4ae3e73d75da67883dd41b784683184000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8ffd6a5c4ae3e73d75da67883dd41b7846831840"
  is: "0x"
  says: "that key alone sends 2 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x7c5aaa2a20b01df027ad032f7a768ac015e77b86", "0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6", "0x0000000000000000000000000000000000000000"]
  is: [2000000000000000000, 0, 1440, 29976052, 1]
  says: "0xef575c35 may send 2 ETH a day"
  for: [what, action, notes]
- id: allowance-3-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000001bc16d674ec8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ef575c35b84d1bd3d9af7cbd0be89bf3772433f600000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6"
  is: "0x"
  says: "that key alone sends 2 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-4
  code: "0x13b9a188b5de2e77361656b57ed3b39b24997898"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-4-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x7c5aaa2a20b01df027ad032f7a768ac015e77b86", "0x13b9a188b5de2e77361656b57ed3b39b24997898", "0x0000000000000000000000000000000000000000"]
  is: [2000000000000000000, 0, 1440, 29976040, 2]
  says: "0x13b9a188 may send 2 ETH a day"
  for: [what, action, notes]
- id: allowance-4-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000007c5aaa2a20b01df027ad032f7a768ac015e77b860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013b9a188b5de2e77361656b57ed3b39b2499789800000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x13b9a188b5de2e77361656b57ed3b39b24997898"
  is: "0x"
  says: "that key alone sends 2 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"]
  is: 14351729982800347607655
  says: "the Safe holds 14,352 rETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000030a02436ca1f1b93267000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a47d439f5b110a12f35232b14ec4649c96a6f1692a8179b24f5426e757b40a13426dd2a5904acf8e1b8b72d7c75d9bb74fb8b6acd7cda05d0888c0c7cd3e26131b64fa8f72920937b42e6b267f0144f3a44fcd42a6f916ac3ed4aeb201748bb1f2535f51a863185d0be57d63164a0957b1d5c72aa8c58eee171c752b216534f8af1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the rETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000030a02436ca1f1b93267000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a47d439f5b110a12f35232b14ec4649c96a6f1692a8179b24f5426e757b40a13426dd2a5904acf8e1b8b72d7c75d9bb74fb8b6acd7cda05d0888c0c7cd3e26131b64fa8f72920937b42e6b267f0144f3a44fcd42a6f916ac3ed4aeb201748bb1f2535f51a863185d0be57d63164a0957b1d5c72aa8c58eee171c752b216534f8af1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000030a02436ca1f1b93267000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a47d439f5b110a12f35232b14ec4649c96a6f1692a8179b24f5426e757b40a13426dd2a5904acf8e1b8b72d7c75d9bb74fb8b6acd7cda05d0888c0c7cd3e26131b64fa8f72920937b42e6b267f0144f3a44fcd42a6f916ac3ed4aeb201748bb1f2535f51a863185d0be57d63164a0957b1d5c72aa8c58eee171c752b216534f8af1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047c4d6e3c7ba18ebda89fef28109d79390b4bec8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7c5aaa2a20b01df027ad032f7a768ac015e77b86"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047c4d6e3c7ba18ebda89fef28109d79390b4bec8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/563a1514734b27eba276f48c0977360db7af15b6/safe-cards/whose/group-h0.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 14,352 rETH. Four keys can each also send 2 ETH a day alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7c5aaa2a20b01df027ad032f7a768ac015e77b86#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [rETH](https://etherscan.io/address/0xae78736cd615f374d3085123a210448e74fc6393?a=0x7c5aaa2a20b01df027ad032f7a768ac015e77b86) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x7c5aaa2a20b01df027ad032f7a768ac015e77b86: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 1,167.39 ETH + 2 priced tokens = $27,359,261
- The Allowance Module is a second way in, with four delegates (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: rETH $25.56M, ETH $1.80M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x267be1c1 ($36.7M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
