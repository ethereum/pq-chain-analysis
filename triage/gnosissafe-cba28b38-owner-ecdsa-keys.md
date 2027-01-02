---
id: gnosissafe-cba28b38-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can mint MORPHO without limit and take the Safe's tokens"
status: candidate
severity: MEDIUM
justification: "Six forged owner keys give any order, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  name: "GnosisSafe"
  project: morpho
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcba28b38103307ec8da98377fff9816c164f9afa#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 145
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner), and put a delay before minting."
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
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  fn: "getOwners()(address[])"
  is: ["0xad0e1b385a6e2d5aa4c72f37dcdd4dafd63ced8f", "0xe0aeb6811d33df42a09066857cdafca16b506086", "0x84d3e4ee550dd5f99e76a548ac59a6be1c8dcf79", "0xc100c251bdd297a66795112f04356e6ba5f89d80", "0x264c86dbbd2e4165fbbf0c35b0ddf0e00aec6b31", "0x30e7c016fc702cde9a50720a469d418490b7b652", "0x8f02b4a44eacd9b8ee7739aa0ba58833dd45d002", "0xcf263cee139763114faafc5f52865135412f50ec", "0x69fcefde2b48503d675181448b3d4272128bca9c", "0x13ca8756e9470b71b8e998352c8741706217f963"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xad0e1b385a6e2d5aa4c72f37dcdd4dafd63ced8f"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe0aeb6811d33df42a09066857cdafca16b506086"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x84d3e4ee550dd5f99e76a548ac59a6be1c8dcf79"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc100c251bdd297a66795112f04356e6ba5f89d80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x264c86dbbd2e4165fbbf0c35b0ddf0e00aec6b31"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x30e7c016fc702cde9a50720a469d418490b7b652"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x8f02b4a44eacd9b8ee7739aa0ba58833dd45d002"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xcf263cee139763114faafc5f52865135412f50ec"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x69fcefde2b48503d675181448b3d4272128bca9c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x13ca8756e9470b71b8e998352c8741706217f963"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-need
  call: "0xad0e1b385a6e2d5aa4c72f37dcdd4dafd63ced8f"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: owner-2-sent
  nonce: "0xe0aeb6811d33df42a09066857cdafca16b506086"
  is: 23
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-3-sent
  nonce: "0x84d3e4ee550dd5f99e76a548ac59a6be1c8dcf79"
  is: 244
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-4-sent
  nonce: "0xc100c251bdd297a66795112f04356e6ba5f89d80"
  is: 265
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-5-sent
  nonce: "0x264c86dbbd2e4165fbbf0c35b0ddf0e00aec6b31"
  is: 526
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-6-sent
  nonce: "0x30e7c016fc702cde9a50720a469d418490b7b652"
  is: 112
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-7-sent
  nonce: "0x8f02b4a44eacd9b8ee7739aa0ba58833dd45d002"
  is: 72
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-8-sent
  nonce: "0xcf263cee139763114faafc5f52865135412f50ec"
  is: 731
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-10-sent
  nonce: "0x13ca8756e9470b71b8e998352c8741706217f963"
  is: 12
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: version
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  fn: "nonce()(uint256)"
  is: 286
  says: "the Safe has run 286 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcba28b38103307ec8da98377fff9816c164f9afa"]
  is: 578871100000000000000000
  says: "the Safe holds 578,871 MORPHO"
  for: [what, notes]
- id: taken
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  data: "0x6a76120200000000000000000000000058d97b57bb95320f9a05dc918aef65434969c2b20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007a94aa4b3b7788060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186628d8706ac1b54f2e38734e8d6fddad47d23dbc1824ddcab05e8cdcae35982d612090665eaa494d04f87cbcc2576ead3f662d4c96eccfc5218f6cb00451eb6b71b6ece4c12a9f4badb1b153e4fb7adb1544b82b0faf613f84bc2d8ec5eb69899172a7522a55a5411b166c77028fed76af9383b63d6b556c2609001bd2a249475b61ccd4fab81332f9def97ba64d7bac1dae369e534b225887b36cd80662a9cdb8bae5e36c205e082739d996e3c6bbb8278be769838692fa78cc25e78295c1e66b8281b5a89a19596e3e540e0a8101a482cbcc0b3522fbd98c622f143d8ee451d7da6244fa76c104911e8f5d13bf818d1c902dbc56e0f8a02694d312196b5a6e66b42501b28bcf76c1d61691cd20e8c5b061924e920dbfa73ad80d1101e81ff6064e8852710d603e298a7ee737a4db9f933a978d3ac911a5599d52bb683fe96e7cb4b44441bf1d6a8898d41e8e7452c8a51199f039869f7498172e59f13128fd7a29192fee3637f5bb5c4cf052d53090621b0b4550b2afa98f30ca5562641bc04520bff1c951c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcba28b38103307ec8da98377fff9816c164f9afa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the MORPHO to a stranger"
  for: [what, notes]
- id: refused
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  data: "0x6a76120200000000000000000000000058d97b57bb95320f9a05dc918aef65434969c2b20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007a94aa4b3b7788060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186628d8706ac1b54f2e38734e8d6fddad47d23dbc1824ddcab05e8cdcae35982d612090665eaa494d04f87cbcc2576ead3f662d4c96eccfc5218f6cb00451eb6b71b6ece4c12a9f4badb1b153e4fb7adb1544b82b0faf613f84bc2d8ec5eb69899172a7522a55a5411b166c77028fed76af9383b63d6b556c2609001bd2a249475b61ccd4fab81332f9def97ba64d7bac1dae369e534b225887b36cd80662a9cdb8bae5e36c205e082739d996e3c6bbb8278be769838692fa78cc25e78295c1e66b8281b5a89a19596e3e540e0a8101a482cbcc0b3522fbd98c622f143d8ee451d7da6244fa76c104911e8f5d13bf818d1c902dbc56e0f8a02694d312196b5a6e66b42501b28bcf76c1d61691cd20e8c5b061924e920dbfa73ad80d1101e81ff6064e8852710d603e298a7ee737a4db9f933a978d3ac911a5599d52bb683fe96e7cb4b44441bf1d6a8898d41e8e7452c8a51199f039869f7498172e59f13128fd7a29192fee3637f5bb5c4cf052d53090621b0b4550b2afa98f30ca5562641bc04520bff1c951c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  data: "0x6a76120200000000000000000000000058d97b57bb95320f9a05dc918aef65434969c2b20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007a94aa4b3b7788060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186628d8706ac1b54f2e38734e8d6fddad47d23dbc1824ddcab05e8cdcae35982d612090665eaa494d04f87cbcc2576ead3f662d4c96eccfc5218f6cb00451eb6b71b6ece4c12a9f4badb1b153e4fb7adb1544b82b0faf613f84bc2d8ec5eb69899172a7522a55a5411b166c77028fed76af9383b63d6b556c2609001bd2a249475b61ccd4fab81332f9def97ba64d7bac1dae369e534b225887b36cd80662a9cdb8bae5e36c205e082739d996e3c6bbb8278be769838692fa78cc25e78295c1e66b8281b5a89a19596e3e540e0a8101a482cbcc0b3522fbd98c622f143d8ee451d7da6244fa76c104911e8f5d13bf818d1c902dbc56e0f8a02694d312196b5a6e66b42501b28bcf76c1d61691cd20e8c5b061924e920dbfa73ad80d1101e81ff6064e8852710d603e298a7ee737a4db9f933a978d3ac911a5599d52bb683fe96e7cb4b44441bf1d6a8898d41e8e7452c8a51199f039869f7498172e59f13128fd7a29192fee3637f5bb5c4cf052d53090621b0b4550b2afa98f30ca5562641bc04520bff1c951c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcba28b38103307ec8da98377fff9816c164f9afa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad0e1b385a6e2d5aa4c72f37dcdd4dafd63ced8f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad0e1b385a6e2d5aa4c72f37dcdd4dafd63ced8f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: token-owner
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "owner()(address)"
  is: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  says: "the Safe owns MORPHO"
  for: [what, evidence-2, project, justification, notes]
- id: token-name
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "name()(string)"
  is: "Morpho Token"
  says: "the token is Morpho's"
  for: [what, project]
- id: mint
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  is: "0x"
  says: "the Safe can mint 10 billion MORPHO in one call"
  for: [what, evidence-3, justification, notes]
- id: mint-stranger
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: old-held
  call: "0x9994e35db50125e0df82e4c2dde62496ce330999"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcba28b38103307ec8da98377fff9816c164f9afa"]
  is: 173140344681801291821625421
  says: "the Safe holds 173,140,345 old MORPHO"
  for: [what, evidence-3, notes]
- id: wrapper-has
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d03bb2092270648d7480049d0e58d2fcf0e5123"]
  is: 249754833375098110534873415
  says: "the contract that changes old for new has 249.8 million new MORPHO ready"
  for: [notes]
- id: supply
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "totalSupply()(uint256)"
  is: 999999999801032726017310661
  says: "there are 1.0 billion MORPHO"
  for: [notes]
- id: blue-owner
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "owner()(address)"
  is: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  says: "the Safe also owns Morpho Blue, Morpho's lending contract"
  for: [notes]
- id: eth-in
  tx: "0x29279449252dbbfe79dba498a878fdd61b9d723926f8d9739988502c5610f33c"
  to: "0xcba28b38103307ec8da98377fff9816c164f9afa"
  ok: true
  says: "an owner pays 0.05 ETH into the Safe"
  for: [notes, whose]
- id: usdt-held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcba28b38103307ec8da98377fff9816c164f9afa"]
  is: 100000000
  says: "the Safe holds 100 USDT"
  for: [notes, whose]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt"
  says: "the run on a fork: what the forged keys mint, and that one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/Ctrl.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/README.md"
  says: "the supply, its price or why there is none, and the path step by step"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [morpho-bbbbbbbb-authorization-signature]
---

## What happens

This Safe runs the token MORPHO and obeys six of its ten owners, nine of them ECDSA keys. A quantum attacker who derives six can at once mint any amount of it. He can also take all the Safe holds: 578,871 MORPHO, and 173 million old MORPHO that change one for one into new ones.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcba28b38103307ec8da98377fff9816c164f9afa#readProxyContract) needs six of its ten owners; nine are keys and one is itself a Safe. [MORPHO](https://etherscan.io/address/0x58d97b57bb95320f9a05dc918aef65434969c2b2#readProxyContract) names it as its owner.
- In [simulations](https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt), six test keys in the owners' places mint 10 billion MORPHO, and change 173,140,345 old MORPHO into new ones for a stranger. With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $145, the ETH and other priced tokens the Safe holds. Our tool has no price for MORPHO. At DefiLlama's price for the block's time, $1.4620, the old MORPHO are $253.1M and the 578,871 new ones $846k.
- `whose` is about those $145. All its ETH, $45, came from an owner (0.05 ETH) and from an account that the Safe's creator funded (0.02); some was spent. The rest, 100 USDT, came from an account that pays out to many, and nothing on chain lets a payer ask for it back: `operator`. Whose the MORPHO are was not read.
- **The tokens it can mint are not held and not counted.** Holders could lose up to the token's supply, 1.0 billion MORPHO, $1.46 billion at that price. That is a ceiling and not what an attacker gets.
- No cap, no timelock and no second account on the path, and the Safe has no module and no guard.
- Eight of the nine plain owners have sent transactions, so their public keys are known.
- An owner that is itself a Safe isn't needed: nine plain keys are more than six.
- The Safe also owns Morpho Blue. Its owner sets fees, a fee's receiver and which rate models and limits may be used; it can't move deposits (read from the code, not run).
- It also owns the bridge contract for MORPHO, which held 46,194 MORPHO (read).

### History

- 2027-01-02: written from the run on the token it controls (#7194).
