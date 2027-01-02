---
id: safe-1676d237-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1676d23711186076fa74aa53511dda750a1f0d9a#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 43021638
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "getOwners()(address[])"
  is: ["0xed5ddb58f3131274597ee59c98a073ce3c5d1cb9", "0x964ae5ab627f1d536d5d5796734b7a44ad6531e3", "0x1b0c638616ed79db430edbf549ad9512ff4a8ed1", "0x4e288c2abc77a4d7c5583cdc9792731220a088cf", "0xbab04858c4ebbb226dd12b38639e59450820536f", "0x1781d4f0c167a68be78ce98c8a6a4ca96db4af0e"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xed5ddb58f3131274597ee59c98a073ce3c5d1cb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x964ae5ab627f1d536d5d5796734b7a44ad6531e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1b0c638616ed79db430edbf549ad9512ff4a8ed1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4e288c2abc77a4d7c5583cdc9792731220a088cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbab04858c4ebbb226dd12b38639e59450820536f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1781d4f0c167a68be78ce98c8a6a4ca96db4af0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "nonce()(uint256)"
  is: 198
  says: "the Safe has run 198 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1676d23711186076fa74aa53511dda750a1f0d9a"]
  is: 22281227167684391613847
  says: "the Safe holds 22,281 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012df789228082c80d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8cb5455d067817f5863bdd39920233b8a74941fdd5f3674103f3a671cab3a5237aa3c8bf6e576afb9bcbc03091a16d9ea2c8c2209b25f17fc394307227a4891b9c12541a87fb65a404d85e4f41f98f450655047db2866976a0d1ea739a6b845b09b45f83a4c9bce1bf26fa165d09dd61206d9a4fb26da4cd286bc2a42e85684f1ccfea47d6c40d6cb3fa48283698833992064844845d27446e71f22a9432b9016c6c0c482c29dd8000bbc262a101f06a8d586cee1c6d57f2d9a2a5572ee695bde01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1676d23711186076fa74aa53511dda750a1f0d9a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 5,570 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012df789228082c80d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8cb5455d067817f5863bdd39920233b8a74941fdd5f3674103f3a671cab3a5237aa3c8bf6e576afb9bcbc03091a16d9ea2c8c2209b25f17fc394307227a4891b9c12541a87fb65a404d85e4f41f98f450655047db2866976a0d1ea739a6b845b09b45f83a4c9bce1bf26fa165d09dd61206d9a4fb26da4cd286bc2a42e85684f1ccfea47d6c40d6cb3fa48283698833992064844845d27446e71f22a9432b9016c6c0c482c29dd8000bbc262a101f06a8d586cee1c6d57f2d9a2a5572ee695bde01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012df789228082c80d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3be8cb5455d067817f5863bdd39920233b8a74941fdd5f3674103f3a671cab3a5237aa3c8bf6e576afb9bcbc03091a16d9ea2c8c2209b25f17fc394307227a4891b9c12541a87fb65a404d85e4f41f98f450655047db2866976a0d1ea739a6b845b09b45f83a4c9bce1bf26fa165d09dd61206d9a4fb26da4cd286bc2a42e85684f1ccfea47d6c40d6cb3fa48283698833992064844845d27446e71f22a9432b9016c6c0c482c29dd8000bbc262a101f06a8d586cee1c6d57f2d9a2a5572ee695bde01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1676d23711186076fa74aa53511dda750a1f0d9a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ed5ddb58f3131274597ee59c98a073ce3c5d1cb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ed5ddb58f3131274597ee59c98a073ce3c5d1cb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x1676d23711186076fa74aa53511dda750a1f0d9a"]
  is: [4281213278112095, 2670516911141826, 1268199304721301, 9300, 9200, 1490920477617150245]
  says: "Spark counts $42.8M of this Safe's deposits and $26.7M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1676d23711186076fa74aa53511dda750a1f0d9a"]
  is: 11435146719501
  says: "the Safe holds 11,435,147 ciUSDCv3"
  for: [what, notes]
- id: taken-2
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  data: "0x6a761202000000000000000000000000207158a267cbd2598bb3d611d8cbdee2709f2f8c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000a6673dbb10d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c4826bd9dd1d8bfe7eb2855822d9139c706876ced6cfc8e103618c5a508670582b361b355bb0ac35196f896302724d548e5591e1d3011c65d1397f7f7b5221261b4888a85e38746c46883b3b0e8f091a3e6a392dc8f7977f487ca103df4f1840b71d2b03a29f15358c1a4ce248b7c5aaf4748361920882cc24bd234413f2ea900f1b79c3cb960f6576f9397851991e757660f1a5023d2c6a5c7d8e9b367e6167990e54e6e9adbdcb2eb86ea1e6aeea1ce888b4a42bc3c9664567ffda6ee338e9c46d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1676d23711186076fa74aa53511dda750a1f0d9a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 11,435,147 ciUSDCv3 to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1676d23711186076fa74aa53511dda750a1f0d9a"]
  is: 5748613845281745270909
  says: "the Safe holds 5,749 wstETH"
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

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 22,281 spwstETH, 11,435,147 ciUSDCv3 and 5,749 wstETH, less the $26.7M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1676d23711186076fa74aa53511dda750a1f0d9a#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 5,570 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0x1676d23711186076fa74aa53511dda750a1f0d9a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x1676d23711186076fa74aa53511dda750a1f0d9a: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 8 priced tokens = $43,021,638, of it $20,598,922 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 22,281 spwstETH ($42.8M), 11,435,147 ciUSDCv3 ($11.4M), 5,749 wstETH ($11.0M), 9,069,237 syrupUSDG ($9.3M), 2,262,424 senPYUSDmain ($4.6M), 1,756,989 syrupUSDC ($2.1M). It owes $26.7M to Spark. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Spark counts $42.8M of deposits against $26.7M of debt, so $16.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
