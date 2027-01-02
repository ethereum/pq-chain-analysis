---
id: safe-e39cd9b3-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take a fund's money from this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 38816
  whose: users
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  fn: "getOwners()(address[])"
  is: ["0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0xf636be494da13013f4506b1f5600089f2b4a1c6e", "0x24c2167054a9a9e00f67233f1ebc4060501f54fa"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x93d7633931170aadb4a839a7eceef0ae81b5557f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5822b262edda82d2c6a436b598ff96fa9ab894c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf636be494da13013f4506b1f5600089f2b4a1c6e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x24c2167054a9a9e00f67233f1ebc4060501f54fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  fn: "nonce()(uint256)"
  is: 84
  says: "the Safe has run 84 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x8c6eb4959fa738337cba5f5b190ca51a394e24c5"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0x8c6eb4959fa738337cba5f5b190ca51a394e24c5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xea1a816bba3f364e83765ab2c6491d7b3540a363", "0x28080630f75812c0267c7915a15f641062b113c1", "0xbd4f15532a094b175e0a3372ff48425398c9ace8", "0x1f8b4f1689e558c44193593526eacf77388a61e5", "0xf8ae59ccb13a2df86d2785455eecbf276f8fcfad", "0x48c981734b0f8bfb8f3aec4d7ef2d4de04c8f494"], "0x0000000000000000000000000000000000000001"]
  says: "six accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  call: "0xea1a816bba3f364e83765ab2c6491d7b3540a363"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0xea1a816b is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: role-member-1-owners
  call: "0xea1a816bba3f364e83765ab2c6491d7b3540a363"
  fn: "getOwners()(address[])"
  is: ["0x24c2167054a9a9e00f67233f1ebc4060501f54fa", "0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0xf636be494da13013f4506b1f5600089f2b4a1c6e"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: role-member-2
  call: "0x28080630f75812c0267c7915a15f641062b113c1"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x28080630 is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: role-member-2-owners
  call: "0x28080630f75812c0267c7915a15f641062b113c1"
  fn: "getOwners()(address[])"
  is: ["0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0xf636be494da13013f4506b1f5600089f2b4a1c6e"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: role-member-3
  call: "0xbd4f15532a094b175e0a3372ff48425398c9ace8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "0xbd4f1553 is a Safe that acts on three owner approvals"
  for: [what, action, notes]
- id: role-member-3-owners
  call: "0xbd4f15532a094b175e0a3372ff48425398c9ace8"
  fn: "getOwners()(address[])"
  is: ["0x24c2167054a9a9e00f67233f1ebc4060501f54fa", "0xf636be494da13013f4506b1f5600089f2b4a1c6e", "0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: role-member-4
  call: "0x1f8b4f1689e558c44193593526eacf77388a61e5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0x1f8b4f16 is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: role-member-4-owners
  call: "0x1f8b4f1689e558c44193593526eacf77388a61e5"
  fn: "getOwners()(address[])"
  is: ["0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0xf636be494da13013f4506b1f5600089f2b4a1c6e", "0x24c2167054a9a9e00f67233f1ebc4060501f54fa"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: role-member-5
  call: "0xf8ae59ccb13a2df86d2785455eecbf276f8fcfad"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0xf8ae59cc is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: role-member-5-owners
  call: "0xf8ae59ccb13a2df86d2785455eecbf276f8fcfad"
  fn: "getOwners()(address[])"
  is: ["0x24c2167054a9a9e00f67233f1ebc4060501f54fa", "0x184cc7397644e01722dbbabe86077d58290bc559", "0x0b8ae994a3c83ad3ec948cbb4b9d82fbbc211da9", "0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0xb33df3843b82c411d1a05157815f8bb3507d9c81", "0xf636be494da13013f4506b1f5600089f2b4a1c6e"]
  says: "the seven owners of that Safe"
  for: [what, notes]
- id: role-member-6
  call: "0x48c981734b0f8bfb8f3aec4d7ef2d4de04c8f494"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x48c98173 is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: role-member-6-owners
  call: "0x48c981734b0f8bfb8f3aec4d7ef2d4de04c8f494"
  fn: "getOwners()(address[])"
  is: ["0x5822b262edda82d2c6a436b598ff96fa9ab894c4", "0x93d7633931170aadb4a839a7eceef0ae81b5557f", "0xf636be494da13013f4506b1f5600089f2b4a1c6e"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: role-limits
  source: "0x8c6eb4959fa738337cba5f5b190ca51a394e24c5"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0x8c6eb4959fa738337cba5f5b190ca51a394e24c5"
  fn: "owner()(address)"
  is: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008c6eb4959fa738337cba5f5b190ca51a394e24c5"
  from: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"]
  is: 579400125281797317884
  says: "the Safe holds 579 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000007da32b0099f96a93f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c397fd96e8543feaae6aad7f043e091f39c49fa81f7a3408b7542997086864a3333102a1702d522e3ca8263d167bdc5e12e6bee4061f65dbbe6fbb63e74d74811b7a0ce19c6fcfaad0b4420fea37f5fa79d1a07e04c626fc603cbdef26c9280a4e364698d494773cc4107dc1938616ef2361dba4dc479c862137478c999d6dc1971c701ee52dd899f1d8a53cdc3b88b48b79c79f7c27ba2b0eb5d37c1813ae084cf04de59a0f26ce648421f3103f681e912c159c0f20882e63573c764573c83556b91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 145 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000007da32b0099f96a93f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c397fd96e8543feaae6aad7f043e091f39c49fa81f7a3408b7542997086864a3333102a1702d522e3ca8263d167bdc5e12e6bee4061f65dbbe6fbb63e74d74811b7a0ce19c6fcfaad0b4420fea37f5fa79d1a07e04c626fc603cbdef26c9280a4e364698d494773cc4107dc1938616ef2361dba4dc479c862137478c999d6dc1971c701ee52dd899f1d8a53cdc3b88b48b79c79f7c27ba2b0eb5d37c1813ae084cf04de59a0f26ce648421f3103f681e912c159c0f20882e63573c764573c83556b91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000007da32b0099f96a93f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c397fd96e8543feaae6aad7f043e091f39c49fa81f7a3408b7542997086864a3333102a1702d522e3ca8263d167bdc5e12e6bee4061f65dbbe6fbb63e74d74811b7a0ce19c6fcfaad0b4420fea37f5fa79d1a07e04c626fc603cbdef26c9280a4e364698d494773cc4107dc1938616ef2361dba4dc479c862137478c999d6dc1971c701ee52dd899f1d8a53cdc3b88b48b79c79f7c27ba2b0eb5d37c1813ae084cf04de59a0f26ce648421f3103f681e912c159c0f20882e63573c764573c83556b91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093d7633931170aadb4a839a7eceef0ae81b5557f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093d7633931170aadb4a839a7eceef0ae81b5557f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"]
  is: [111328496003751, 49043204911100, 43359446772013, 8400, 8300, 1906807208310838593]
  says: "Spark counts $1.1M of this Safe's deposits and $0.5M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xe6f4bc20f08125818baaac57e6f398ffadcb8d28"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"]
  is: 400439216069842999446
  says: "the Safe holds 400 DAMMethAlgo"
  for: [what, notes]
- id: taken-2
  call: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  data: "0x6a761202000000000000000000000000e6f4bc20f08125818baaac57e6f398ffadcb8d280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000015b535e165cae298960000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c348c47d20350a3f75b516ed26c1b893b3c7853e019296952789e66a37d15689b8578e62811cb0b9f0a690e77e6c7a1637a24d184ae93c67c876277c62f08c2e7f1c60ef4042d59e2ae983e84c6145f12ffe224c889e084948e2f3c573ea33b9d8990e6af3d4f3bdc00a47678cea32f34f4875d1fb749ac0b98a6af51edfb3d879681ceaf38988b31360b50fc12ca6c3fab96f3bb48bde47004f62960a372c308ad05c595cd28594a7113394f80ca890904ec22cc87b652d1be4a70b02b9331f6a46fc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 400 DAMMethAlgo to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xb8a451107a9f87fde481d4d686247d6e43ed715e"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"]
  is: 23866789519554516298785
  says: "the Safe holds 239 fusnstETH"
  for: [what, notes]
- id: fund-safe
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "safe()(address)"
  is: "0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69"
  says: "the DAMM Ethereum Fund names this Safe as the keeper of its money"
  for: [what, whose, notes]
- id: fund-name
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "name()(string)"
  is: "DAMM Ethereum Fund"
  says: "the name of the fund"
  for: [what]
- id: fund-reports
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "totalAssets()(uint256)"
  is: 1582961980806839273465
  says: "the fund last reported 1,583 ETH"
  for: [whose, notes]
- id: fund-shares
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "totalSupply()(uint256)"
  is: 1527387126130911754432
  says: "the fund has 1,527.39 shares"
  for: [whose, notes]
- id: largest-holder
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "balanceOf(address)(uint256)"
  args: ["0x86ead908fb5d6f900ff109c9e26f79300f99271a"]
  is: 1237808732074231241265
  says: "1,237.81 of them belong to another Safe"
  for: [whose, notes]
- id: team-safe
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9d0f0c61baed05ca5a4f0b88acffb0f442389cd"]
  is: 8134195798331388819
  says: "8.13 belong to a Safe that two of these owners can run"
  for: [whose, notes]
- id: team-fees
  call: "0x3c63f3ce75dc83735745cf4e86b63414d95ee355"
  fn: "balanceOf(address)(uint256)"
  args: ["0x35d57a31402f13e2e922e81007811e3c039003da"]
  is: 4674998540904003075
  says: "4.68 are fees, in a Safe of owners and a former owner"
  for: [whose, notes]
- id: largest-holder-owners
  call: "0x86ead908fb5d6f900ff109c9e26f79300f99271a"
  fn: "getOwners()(address[])"
  is: ["0xd77cffa8d196242d95a7f48e9b02f21a5e8d3a1a", "0x0c120205a493ea0bbd71256073298ed2ba629338", "0x00b5ade4ac1fe9ccc08addc2c10070642335117f", "0xb2a33ae0e07fd2ca8dbde9545f6ce0b3234dc4e8", "0x14560fdefdde97b36a5102a846f8b846c368f7d5", "0x3786bac0a5322adb1de8eb6f0ef386183c5a445a", "0xe857132db57a253fe80d41a184b85eed39347150"]
  says: "none of its seven owners owns this Safe"
  for: [whose, notes]
- id: team-safe-owners
  call: "0xc9d0f0c61baed05ca5a4f0b88acffb0f442389cd"
  fn: "getOwners()(address[])"
  is: ["0x24c2167054a9a9e00f67233f1ebc4060501f54fa", "0xf636be494da13013f4506b1f5600089f2b4a1c6e", "0x9c2b07dd951edae10fbf58bb98a1448cde417f58", "0x5ba9355f30ba4ca4a1ddd3ac738670524dcaaed4", "0xd42e7d5dc4b18084796e9bfc7eec1d5ba5144ad4"]
  says: "two of its five owners own this Safe"
  for: [whose, notes]
- id: fund-holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9ed81d4c0e15c5aa9c522e1f32a95ea593bc08a4/money-owners/damm-fund.md"
  says: "every holder of the fund's shares, and which are the operator's"
  for: [whose, notes]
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

This Safe keeps the money of the DAMM Ethereum Fund and obeys three of its four owners, all ECDSA keys. A quantum attacker who derives three can take what it holds, above all 579 spwstETH and 400 DAMMethAlgo, less the $0.5M it owes Spark. Six other Safes can act for it, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 145 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $38,816
- Roles module 0x8c6eb495: six other Safes can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 579 spwstETH ($1.1M), 400 DAMMethAlgo ($0.6M), 239 fusnstETH ($0.4M), 167 ETH in Lido's withdrawal queue ($0.3M), 25.37 stETH ($39k). It owes $0.5M to Spark. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Spark counts $1.1M of deposits against $0.5M of debt, so $0.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

- Whose money: the fund's depositors'. The fund last reported 1,583 ETH, more than the Safe's own readable holdings net of debt, so all of it belongs to the share holders. Another Safe, with none of these owners, has 81.0% of the shares. The operator's accounts have 0.84%: 0.53% in a Safe of theirs and 0.31% in fees. **This is close to the 1% line.** Two more accounts hold 0.91%; with them it would be 1.75%, and the value mixed. They don't count: one of them only got 0.0116 ETH from a co-owner of that Safe, not its first money, and passed shares to the other (fund-holders; ruling in #6921).

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: the Safe is the keeper of the DAMM Ethereum Fund; `whose` is users (#7481).
