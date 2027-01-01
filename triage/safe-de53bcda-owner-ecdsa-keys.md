---
id: safe-de53bcda-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde53bcda6527d2aa15ec733352c8d393c2e0ec99#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1888
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the roles module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  fn: "getOwners()(address[])"
  is: ["0x7f7eb0b9ac4f796fb96912a7184603eb2633f584", "0x37aaad084e01b701ac168a74815d343bd2d0339c", "0x8f1001458900b02acb87402f1e769218a48ce7e3"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7f7eb0b9ac4f796fb96912a7184603eb2633f584"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x37aaad084e01b701ac168a74815d343bd2d0339c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8f1001458900b02acb87402f1e769218a48ce7e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  fn: "nonce()(uint256)"
  is: 23
  says: "the Safe has run 23 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcee06943e829367ff1bd6b4670cb4a1148636d26"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xcee06943e829367ff1bd6b4670cb4a1148636d26"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x9953f65e00ce71d7aa5a3f7889f63fee0f1ba63c", "0x3d3e672631011525f96565d30ff4bf3c91d0381b"], "0x0000000000000000000000000000000000000001"]
  says: "two accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  call: "0x9953f65e00ce71d7aa5a3f7889f63fee0f1ba63c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0x9953f65e is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: role-member-1-owners
  call: "0x9953f65e00ce71d7aa5a3f7889f63fee0f1ba63c"
  fn: "getOwners()(address[])"
  is: ["0xaf150c6d108d0c2c96bbfc3cef9b4848b5d99440", "0x331d9c769185ae25233314859d53c2b9203a1204", "0x00c47ebd2ce281b0d9f339f044dbd0964f4f0426", "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537", "0xc92576eaf32c859d2c36a3985c46b1c58aaaf125", "0x13087bf04139261dfba3f72cd3e1376189a9772e", "0x90fd269f5929fa8854c1fc999da67acd95ce3129"]
  says: "the seven owners of that Safe"
  for: [what, notes]
- id: role-member-2
  code: "0x3d3e672631011525f96565d30ff4bf3c91d0381b"
  is: contract
  says: "0x3d3e6726 is a contract"
  for: [what, action, notes]
- id: role-limits
  source: "0xcee06943e829367ff1bd6b4670cb4a1148636d26"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xcee06943e829367ff1bd6b4670cb4a1148636d26"
  fn: "owner()(address)"
  is: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cee06943e829367ff1bd6b4670cb4a1148636d26"
  from: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2d62109243b87c4ba3ee7ba1d91b0dd0a074d7b1"
  fn: "balanceOf(address)(uint256)"
  args: ["0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"]
  is: 3428879664362778382991
  says: "the Safe holds 3,429 aEthrsETH"
  for: [what, evidence-3]
- id: taken
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0x6a7612020000000000000000000000002d62109243b87c4ba3ee7ba1d91b0dd0a074d7b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003191676211666904f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008226d9fcf466b84fba25a2bb3b6d0104993b9d01b1da3000812f525f45d727db477c2a1d69bc741a04bbeddc317742cc367b5d3a41349ef5ec592b83b227a3926e1cca86ff998dac31c65027146d72688480942c87bd279bce0e5a35b187f2e9fac24392a8863314e39ae1e6403cfe0209a8955245e97533e543f689b7e2f962656c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 57.15 of the aEthrsETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0x6a7612020000000000000000000000002d62109243b87c4ba3ee7ba1d91b0dd0a074d7b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003191676211666904f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008226d9fcf466b84fba25a2bb3b6d0104993b9d01b1da3000812f525f45d727db477c2a1d69bc741a04bbeddc317742cc367b5d3a41349ef5ec592b83b227a3926e1cca86ff998dac31c65027146d72688480942c87bd279bce0e5a35b187f2e9fac24392a8863314e39ae1e6403cfe0209a8955245e97533e543f689b7e2f962656c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0x6a7612020000000000000000000000002d62109243b87c4ba3ee7ba1d91b0dd0a074d7b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003191676211666904f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008226d9fcf466b84fba25a2bb3b6d0104993b9d01b1da3000812f525f45d727db477c2a1d69bc741a04bbeddc317742cc367b5d3a41349ef5ec592b83b227a3926e1cca86ff998dac31c65027146d72688480942c87bd279bce0e5a35b187f2e9fac24392a8863314e39ae1e6403cfe0209a8955245e97533e543f689b7e2f962656c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007f7eb0b9ac4f796fb96912a7184603eb2633f584000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007f7eb0b9ac4f796fb96912a7184603eb2633f584000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"]
  is: [608373148881486, 553972545127709, 0, 9401, 0, 1032483308390998328]
  says: "Aave counts $6.1M of this Safe's deposits and $5.5M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"]
  is: [269025233208181, 238165445092708, 9337769458819, 9300, 9200, 1050502799792043663]
  says: "Spark counts $2.7M of this Safe's deposits and $2.4M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"]
  is: 1400120000000104260059
  says: "the Safe holds 1,400 spwstETH"
  for: [what, notes]
- id: taken-2
  call: "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000001849c826fda85d15100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008200f0e2b4f0d461f074d2813296b979ef1ee4f7fc6cb4d3e2b4134884119ecc572253c7ba2f61a440000d83b0f21ad844063814666a83d39f9b6807ae5ea548031c188a1e4a9f31661ee6bdac40f191da2930c095fc54e086c583f744547f490aa528dec0c6c36e665dd625178fd6d0e88230a637e1846617fb594f62d5c2b7548e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xde53bcda6527d2aa15ec733352c8d393c2e0ec99":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 28.00 spwstETH to a stranger"
  for: [what, notes]
- id: holds-note-1
  call: "0xcc9ee9483f662091a1de4795249e24ac0ac2630f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xde53bcda6527d2aa15ec733352c8d393c2e0ec99"]
  is: 200705564022079308944
  says: "the Safe holds 201 aEthrETH"
  for: [notes]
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker with two of them can take what it holds, above all 3,429 aEthrsETH, less the $5.5M it owes Aave and $2.4M it owes Spark. Another Safe (2 of 7) and a contract can each act for it through a roles module, within set limits.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xde53bcda6527d2aa15ec733352c8d393c2e0ec99#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 57.15 [aEthrsETH](https://etherscan.io/address/0x2d62109243b87c4ba3ee7ba1d91b0dd0a074d7b1?a=0xde53bcda6527d2aa15ec733352c8d393c2e0ec99) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xde53bcda6527d2aa15ec733352c8d393c2e0ec99: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $1,888
- Roles module 0xcee06943: another Safe (2 of 7) and a contract can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,429 aEthrsETH ($5.7M), 1,400 spwstETH ($2.7M), 201 aEthrETH ($0.4M). It owes $5.5M to Aave and $2.4M to Spark. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $6.1M of deposits against $5.5M of debt, so $0.5M there is the Safe's own.
- Spark counts $2.7M of deposits against $2.4M of debt, so $0.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
