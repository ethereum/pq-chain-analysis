---
id: safe-c34e3dd8-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4179662
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap each owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  fn: "getOwners()(address[])"
  is: ["0x944d846d6c7869f12e754e837606f2a4ae60b994", "0xef0bdf62a6f63f44661835929d49992d0a9b2d51", "0x55f405e3a5d850b2cfb6453f60847ea217b46fd9", "0xdd2f6a63ba11c52c91441e19a75723fe830a1817"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x944d846d6c7869f12e754e837606f2a4ae60b994"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xef0bdf62a6f63f44661835929d49992d0a9b2d51"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x55f405e3a5d850b2cfb6453f60847ea217b46fd9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdd2f6a63ba11c52c91441e19a75723fe830a1817"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  fn: "nonce()(uint256)"
  is: 75
  says: "the Safe has run 75 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7407974ddbf539e552f1d051e44573090912cc3d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the contract of DeFi Saver's automation"
  for: [what, action, notes]
- id: module-executor
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys the executor that DeFi Saver's registry names"
  for: [what, action, notes]
- id: module-runs
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe.Operation.DelegateCall"
  says: "the module runs any code that executor names, as this Safe"
  for: [what, action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "DeFi Saver's owner Safe can put another executor in the registry"
  for: [what, action, notes]
- id: registry-need
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three of its owners"
  for: [what, action, notes]
- id: module-off
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  is: 3366719854055101836619
  says: "the Safe holds 3,367 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b414fd6cef4a816a50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ac540e6ce3eb2d2e6701637132f5af4b52a7f90cd7dbc7f5f3d37bc86b2d188c5b1d26ef38cf9092d6578754e0435a866f3a3427d9f2615ec0135940a4eb8e8c1bae3132558ecb69fcf78157e6fec553f6f2e1f943affb6d5a5150069e9052b2bb7498c6293b70c8b121d37ec92ae720d4f0f63ff8b1e0df9cfed4fd90e9c97a3c1b239e252d3507f4d880847aced2ec3f6309235040d110ce01937278c9da2438b63c4ad07aa67edef32f06a699e330590b9608a91890cfb2a41e38af9aa31d03601b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 1,683 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b414fd6cef4a816a50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ac540e6ce3eb2d2e6701637132f5af4b52a7f90cd7dbc7f5f3d37bc86b2d188c5b1d26ef38cf9092d6578754e0435a866f3a3427d9f2615ec0135940a4eb8e8c1bae3132558ecb69fcf78157e6fec553f6f2e1f943affb6d5a5150069e9052b2bb7498c6293b70c8b121d37ec92ae720d4f0f63ff8b1e0df9cfed4fd90e9c97a3c1b239e252d3507f4d880847aced2ec3f6309235040d110ce01937278c9da2438b63c4ad07aa67edef32f06a699e330590b9608a91890cfb2a41e38af9aa31d03601b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b414fd6cef4a816a50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ac540e6ce3eb2d2e6701637132f5af4b52a7f90cd7dbc7f5f3d37bc86b2d188c5b1d26ef38cf9092d6578754e0435a866f3a3427d9f2615ec0135940a4eb8e8c1bae3132558ecb69fcf78157e6fec553f6f2e1f943affb6d5a5150069e9052b2bb7498c6293b70c8b121d37ec92ae720d4f0f63ff8b1e0df9cfed4fd90e9c97a3c1b239e252d3507f4d880847aced2ec3f6309235040d110ce01937278c9da2438b63c4ad07aa67edef32f06a699e330590b9608a91890cfb2a41e38af9aa31d03601b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000944d846d6c7869f12e754e837606f2a4ae60b994000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000944d846d6c7869f12e754e837606f2a4ae60b994000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  is: [646896404510841, 227363922753294, 309560092990704, 8400, 8300, 2389970111391533151]
  says: "Spark counts $6.5M of this Safe's deposits and $2.3M of its debt"
  for: [what, justification, notes]
- id: paid-by-funder-1
  logs: "0xae78736cd615f374d3085123a210448e74fc6393"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008a626a3ed92866cbaa17136712feb79a270f53c1", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 23861937
  to: 23861937
  min: 1
  has: "00000000000000000000000000000000000000000000001b0d04202f47ec0000"
  says: "0x8a626a3e, not an owner, paid 499 rETH into the Safe"
  for: [whose, notes]
- id: paid-by-funder-2
  logs: "0xae78736cd615f374d3085123a210448e74fc6393"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008a626a3ed92866cbaa17136712feb79a270f53c1", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 23862275
  to: 23862275
  min: 1
  has: "000000000000000000000000000000000000000000000028a8a564cd84910054"
  says: "0x8a626a3e paid 750 rETH into the Safe"
  for: [whose, notes]
- id: paid-by-funder-3
  logs: "0xae78736cd615f374d3085123a210448e74fc6393"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008a626a3ed92866cbaa17136712feb79a270f53c1", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 23862845
  to: 23862845
  min: 1
  has: "000000000000000000000000000000000000000000000036364ec968f46336c1"
  says: "0x8a626a3e paid 1,000 rETH into the Safe"
  for: [whose, notes]
- id: funded
  tx: "0x12adeeac3594ef50e63408a0f490532ca3a0a216acc759414772f6e12e319708"
  to: "0xdd2f6a63ba11c52c91441e19a75723fe830a1817"
  ok: true
  says: "0x8a626a3e gave owner 0xdd2f6a63 its first ETH, in block 23,861,980"
  for: [whose, notes]
- id: owner-ran
  tx: "0x4c6ea9c6e76ce2d3fba13f5db238cfd16ac080c2f4af55cdee54ac7e3489e382"
  to: "0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c"
  ok: true
  says: "that owner then ran the Safe, in block 23,861,991"
  for: [whose, notes]
- id: paid-by-other
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000067ff5c42a072809bbb95c0667ac34d69d3fa7863", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 24178466
  to: 24178466
  min: 1
  has: "0000000000000000000000000000000000000000000000473e7f29b2e167e94a"
  says: "0x67ff5c42, not an owner, paid 1,314 wstETH into the Safe"
  for: [whose, notes]
- id: passed-through-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000067ff5c42a072809bbb95c0667ac34d69d3fa7863", "0x000000000000000000000000ef0bdf62a6f63f44661835929d49992d0a9b2d51"]
  from: 25116360
  to: 25116360
  min: 1
  has: "000000000000000000000000000000000000000000000046b92f9636ac4d4dee"
  says: "0x67ff5c42 sent owner 0xef0bdf62 1,305 wstETH"
  for: [whose, notes]
- id: passed-through-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ef0bdf62a6f63f44661835929d49992d0a9b2d51", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 25116397
  to: 25116397
  min: 1
  has: "0000000000000000000000000000000000000000000000173f7b98440ca4788a"
  says: "that owner paid 429 of it into the Safe 37 blocks later"
  for: [whose, notes]
- id: passed-through-3
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ef0bdf62a6f63f44661835929d49992d0a9b2d51", "0x000000000000000000000000dd2f6a63ba11c52c91441e19a75723fe830a1817"]
  from: 25116818
  to: 25116818
  min: 1
  has: "00000000000000000000000000000000000000000000002f6f10780d22cc0000"
  says: "and sent 875 of it to owner 0xdd2f6a63"
  for: [whose, notes]
- id: passed-through-4
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dd2f6a63ba11c52c91441e19a75723fe830a1817", "0x000000000000000000000000c34e3dd8205fe9b8b60875c0c848b1f82e80b57c"]
  from: 25116925
  to: 25116925
  min: 1
  has: "00000000000000000000000000000000000000000000002f6f10780d22cc0000"
  says: "who paid that 875 into the Safe"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: three of four ECDSA owners, no guard; three test keys move 1,683 spwstETH, two are refused; whole life read: 0x67ff5c42's part isn't shown to be the owners', so mixed"
  claims: "a43330e08c9c4af4237037757e53c82f577f78fc145d5a9f8483d67c44ee32ce"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $4,179,662 (was $800), equal to the file: $4,178,862 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "941888ce410942d2f559a1db4eeef76c71370b28fcb6cc9c9ade0847695f799f"
related: []
---

## What happens

This Safe obeys three of its four owners, all ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 3,367 spwstETH, less the $2.3M it owes Spark. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c#readProxyContract) needs three of its four owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send 1,683 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc34e3dd8205fe9b8b60875c0c848b1f82e80b57c: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.52 ETH + 2 priced tokens = $4,179,662, of it $4,178,862 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Spark counts $6.5M of deposits against $2.3M of debt, so $4.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions. 0x8a626a3e paid in 2,249 rETH, and it gave an owner its first ETH before that owner ran the Safe (checks paid-by-funder, funded, owner-ran), so that part is read as the owners'. 0x67ff5c42, not an owner, paid in 1,314 wstETH, and 1,304 more that it passed through two owners (checks paid-by-other, passed-through). No check shows that part to be the owners'. The owners' own payments are not counted: most of that money had come out of the Safe before. So `whose` is mixed.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who corrected `whose` from operator to mixed and replaced its evidence, by the census's rulings there.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
