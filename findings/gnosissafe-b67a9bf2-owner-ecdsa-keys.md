---
id: gnosissafe-b67a9bf2-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb67a9bf270fb32a8706cfc826a884f174c18cfe1#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7799326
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
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  fn: "getOwners()(address[])"
  is: ["0x8e7d745f275f71ca643992f641484d9844a82579", "0x31f04151eeb0b2e622077c4f01fb25ca2d35d468", "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b", "0x82e3ceac531c59e90ec57e884dc509330997853d"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8e7d745f275f71ca643992f641484d9844a82579"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x31f04151eeb0b2e622077c4f01fb25ca2d35d468"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x82e3ceac531c59e90ec57e884dc509330997853d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  fn: "nonce()(uint256)"
  is: 21
  says: "the Safe has run 21 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xb67a9bf270fb32a8706cfc826a884f174c18cfe1", 0, 50]
  is: [["0x31f04151eeb0b2e622077c4f01fb25ca2d35d468", "0x82e3ceac531c59e90ec57e884dc509330997853d", "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b"], 0]
  says: "three accounts are listed as delegates"
  for: [what, action, notes]
- id: delegate-1
  code: "0x31f04151eeb0b2e622077c4f01fb25ca2d35d468"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb67a9bf270fb32a8706cfc826a884f174c18cfe1", "0x31f04151eeb0b2e622077c4f01fb25ca2d35d468", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976427, 2]
  says: "0x31f04151 may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-1-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b67a9bf270fb32a8706cfc826a884f174c18cfe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000031f04151eeb0b2e622077c4f01fb25ca2d35d46800000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x31f04151eeb0b2e622077c4f01fb25ca2d35d468"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b67a9bf270fb32a8706cfc826a884f174c18cfe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000031f04151eeb0b2e622077c4f01fb25ca2d35d46800000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x82e3ceac531c59e90ec57e884dc509330997853d"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb67a9bf270fb32a8706cfc826a884f174c18cfe1", "0x82e3ceac531c59e90ec57e884dc509330997853d", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976426, 1]
  says: "0x82e3ceac may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-2-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b67a9bf270fb32a8706cfc826a884f174c18cfe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e3ceac531c59e90ec57e884dc509330997853d00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x82e3ceac531c59e90ec57e884dc509330997853d"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb67a9bf270fb32a8706cfc826a884f174c18cfe1", "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976358, 2]
  says: "0xd99bcea3 may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-3-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b67a9bf270fb32a8706cfc826a884f174c18cfe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d99bcea3e0ab8bdb62c0170fe8bc77ff5094808b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b"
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
- id: module-off
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"]
  is: 5033605041884416126185
  says: "the Safe holds 5,034 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000110df4d7c694fdf2ce900000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea94efd205e30ae551dc60e7935e4ab82ebb821c5bd44f9ba28342e1b002484373b766015710c5bdc7f8d645e73789454ce7aee2508f74fcb173365ebc215011b098dfe26bbc9a4196428016edef64ed77a3d5a2398b593ef67ace69e8c8bea6c7c12391415b42a0de57915dc42ea4ea9ff6c2ad09dc343d9d2dc6ffcdfc6daab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000110df4d7c694fdf2ce900000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea94efd205e30ae551dc60e7935e4ab82ebb821c5bd44f9ba28342e1b002484373b766015710c5bdc7f8d645e73789454ce7aee2508f74fcb173365ebc215011b098dfe26bbc9a4196428016edef64ed77a3d5a2398b593ef67ace69e8c8bea6c7c12391415b42a0de57915dc42ea4ea9ff6c2ad09dc343d9d2dc6ffcdfc6daab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000110df4d7c694fdf2ce900000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea94efd205e30ae551dc60e7935e4ab82ebb821c5bd44f9ba28342e1b002484373b766015710c5bdc7f8d645e73789454ce7aee2508f74fcb173365ebc215011b098dfe26bbc9a4196428016edef64ed77a3d5a2398b593ef67ace69e8c8bea6c7c12391415b42a0de57915dc42ea4ea9ff6c2ad09dc343d9d2dc6ffcdfc6daab1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008e7d745f275f71ca643992f641484d9844a82579000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008e7d745f275f71ca643992f641484d9844a82579000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out"
  for: [notes]
- id: whose-stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/b67a9bf2.txt"
  says: "its 5,024.3 ETH validator exit is the stake it paid at blocks 17,038,013 and 17,038,046, and where that ETH came from"
  for: [whose, notes]
- id: whose-reading
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/holdings.txt"
  says: "what it holds today by source: 0x97960149 85.5%, validator rewards 10.5%, 0xc065f11c 3.9% proportionally"
  for: [whose, notes]
- id: whose-wf
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/withdrawals-first.txt"
  says: "the same shares with the owners' withdrawals taken off their side first"
  for: [whose, notes]
- id: whose-passthrough
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/passthrough.txt"
  says: "each payment's own part, and 62.9% / 59.8% / 62.9% with all that came in the week before passed through"
  for: [whose, notes]
- id: stake-1
  tx: "0x6a57db6b5548edf56e3b2059ce6627fb9b14fcfc6f33f5931a3de73b9f6e5aac"
  to: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  ok: true
  says: "the Safe runs its first stake through P2P's depositor, block 17,038,013"
  for: [whose, notes]
- id: pay-3000
  tx: "0x43b923d3af2bdd04220180ff1e641a89403a9a5847d23e3d120ecb1fc549503a"
  to: "0xb67a9bf270fb32a8706cfc826a884f174c18cfe1"
  ok: true
  says: "0x97960149 pays the Safe 3,000 ETH, block 13,829,269"
  for: [whose, notes]
- id: tie-1
  tx: "0x3f00f99449ee6ca5eef2ad04df2edcfb988e87efee0e78d3c495510fc2734ec7"
  to: "0x82e3ceac531c59e90ec57e884dc509330997853d"
  ok: true
  says: "0x97960149 sends owner 0x82e3ceac 0.1 ETH, block 13,804,232"
  for: [whose, notes]
- id: tie-2
  tx: "0xfb688dec323a450dad1d2af1f0864602cda0e3ac65b0b42724757d0fb4247358"
  to: "0xd99bcea3e0ab8bdb62c0170fe8bc77ff5094808b"
  ok: true
  says: "0x97960149 sends owner 0xd99bcea3 0.15 ETH, block 13,804,246"
  for: [whose, notes]
- id: tie-nonce
  nonce: "0x97960149fc611508748de01202974d372a677632"
  is: 181
  says: "0x97960149 is a key that has sent 181 transactions, not a paying service"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose mixed settled: whose-7292 records give tied payer 0x97960149 85.5/85.1/85.5% (62.9/59.8/62.9% passed through) and untied 0xc065f11c 3.9-4.4%; taken run moves all 5,033.6 ETH"
  claims: "f64d26bd20ce878f510b54c108cfa109e0c22c19f874a478ae9a55e36650c1ce"
related: []
---

## What happens

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 5,034 ETH. Three of the owners can also each send 10 ETH a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb67a9bf270fb32a8706cfc826a884f174c18cfe1#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xb67a9bf270fb32a8706cfc826a884f174c18cfe1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- Sourcify for 0xb67a9bf270fb32a8706cfc826a884f174c18cfe1: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,740,000: 5,033.61 ETH + 6 priced tokens = $7,799,326
- The Allowance Module is a second way in: three delegates, all of them owners, and each can send 10 ETH a day alone. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $7.7M, stETH $50k, BAL $4k; $7.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money (who-paid, whose-stake, whose-reading, whose-wf, whose-passthrough): all but 9 ETH of the 5,034 ETH is the 5,024.3 ETH exit of the stake the Safe paid through P2P at blocks 17,038,013 and 17,038,046 (stake-1). That ETH came from 0x97960149 (3,350 ETH in 2021, such as pay-3000, and 1,465 ETH in 2022) and 221 ETH from 0xc065f11c. 0x97960149, a key, gave owners 0x82e3ceac and 0xd99bcea3 their first ETH (tie-1, tie-2): all 0x82e3ceac held at each of its runs, and all 0xd99bcea3 held at its first run, the stake itself. So the owners' side is 85.5% proportional, 85.1% newest first and 85.5% owners' withdrawals first; 62.9% / 59.8% / 62.9% when all that reached 0x97960149 in the week before counts as passed through. The untied rest, 0xc065f11c (3.9-4.4%) and the stake's rewards (10.5%), makes it `mixed`.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: confirmed; `whose` is `mixed`: today's ETH is the exit of the stake the Safe paid with ETH from 0x97960149, which funded two owners' runs (#7292).
