---
id: safe-81ad394c-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-11 Safe"
status: candidate
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81ad394c0fa87e99ca46e1aca093bee020f203f4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 759927
  whose:
  basis: held
activity:
  txs_90d: 16
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so six owners approve them
  for: [action, justification]
- id: threshold
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getOwners()(address[])"
  is: ["0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654", "0xe1283ec932b395847c702cfadbe48139b70a3f9a", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0xecfbc878f60017b642bb3c21533654a49a9d4b6f", "0xdfb9c5ec2289e9c15454d8cf1a8dfb2fc1211f1c", "0x1ad6427bb9023128eb1a5ea2425ce76e16b14c64", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x54d8f483c3275c10edc9d0d47122c74acff320dd", "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb", "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"]
  says: "the eleven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe1283ec932b395847c702cfadbe48139b70a3f9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xecfbc878f60017b642bb3c21533654a49a9d4b6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdfb9c5ec2289e9c15454d8cf1a8dfb2fc1211f1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1ad6427bb9023128eb1a5ea2425ce76e16b14c64"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x54d8f483c3275c10edc9d0d47122c74acff320dd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "nonce()(uint256)"
  is: 456
  says: "the Safe has run 456 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81ad394c0fa87e99ca46e1aca093bee020f203f4"]
  is: 1761610563586661409770497
  says: "the Safe holds 1,761,611 eUSD0-4"
  for: [what, evidence-3]
- id: taken
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000d001f0a15d272542687b2677ba627f48a4333b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000175091999f94a68624c0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018665c6562ba4b32781f3a3a9406844b93fdcf62116a6f5a75d0cac406e25ecfa975c8391f799b3ada7ac0bb0d6bf15e2838496dfce3f69579dcc497d5ff5f559ec1b83fcc967dac739a459c1b1737f53d15d052fc693727ec7fbe9f3e14cf59d57ae7f68fc7d0de1270528bd7f00c2c5761468a58caeec8d3f9fb7773c8e44d9c7721bfcd989482b9122e0b63cb0d84a66b2d8e8edeefe0015205c0029aeeea8d54f2f3f4f631249edd686b3890c0f13f921e6f517ede2954366ea676acfe344b86e311bcb7d707799484e720de0fef1155eeec442e69992554eb4f62f7acd1451e4b15e0e288438ea67b6d3bf9f73116eabd8a0b164812a6a758c0a3951e97b54f48a331b6ede320c6c742b9caf455c95f90fc832bc842585d5fcd1934b52dfa0d751c2c8791940b764d90b1b7212e603e9cbe03d6f90cfe22f5409ac5b55a3aacf6b88d61bda1a8fab80a30df625cf50894abc8800baa734f78785a3ef802f4b45f077e39d4f4c637b896a6156c43f43c33c6c757a6c5dff1469139dd15507b0260ae8e3801b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x81ad394c0fa87e99ca46e1aca093bee020f203f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the eUSD0-4 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000d001f0a15d272542687b2677ba627f48a4333b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000175091999f94a68624c0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018665c6562ba4b32781f3a3a9406844b93fdcf62116a6f5a75d0cac406e25ecfa975c8391f799b3ada7ac0bb0d6bf15e2838496dfce3f69579dcc497d5ff5f559ec1b83fcc967dac739a459c1b1737f53d15d052fc693727ec7fbe9f3e14cf59d57ae7f68fc7d0de1270528bd7f00c2c5761468a58caeec8d3f9fb7773c8e44d9c7721bfcd989482b9122e0b63cb0d84a66b2d8e8edeefe0015205c0029aeeea8d54f2f3f4f631249edd686b3890c0f13f921e6f517ede2954366ea676acfe344b86e311bcb7d707799484e720de0fef1155eeec442e69992554eb4f62f7acd1451e4b15e0e288438ea67b6d3bf9f73116eabd8a0b164812a6a758c0a3951e97b54f48a331b6ede320c6c742b9caf455c95f90fc832bc842585d5fcd1934b52dfa0d751c2c8791940b764d90b1b7212e603e9cbe03d6f90cfe22f5409ac5b55a3aacf6b88d61bda1a8fab80a30df625cf50894abc8800baa734f78785a3ef802f4b45f077e39d4f4c637b896a6156c43f43c33c6c757a6c5dff1469139dd15507b0260ae8e3801b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000d001f0a15d272542687b2677ba627f48a4333b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000175091999f94a68624c0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018665c6562ba4b32781f3a3a9406844b93fdcf62116a6f5a75d0cac406e25ecfa975c8391f799b3ada7ac0bb0d6bf15e2838496dfce3f69579dcc497d5ff5f559ec1b83fcc967dac739a459c1b1737f53d15d052fc693727ec7fbe9f3e14cf59d57ae7f68fc7d0de1270528bd7f00c2c5761468a58caeec8d3f9fb7773c8e44d9c7721bfcd989482b9122e0b63cb0d84a66b2d8e8edeefe0015205c0029aeeea8d54f2f3f4f631249edd686b3890c0f13f921e6f517ede2954366ea676acfe344b86e311bcb7d707799484e720de0fef1155eeec442e69992554eb4f62f7acd1451e4b15e0e288438ea67b6d3bf9f73116eabd8a0b164812a6a758c0a3951e97b54f48a331b6ede320c6c742b9caf455c95f90fc832bc842585d5fcd1934b52dfa0d751c2c8791940b764d90b1b7212e603e9cbe03d6f90cfe22f5409ac5b55a3aacf6b88d61bda1a8fab80a30df625cf50894abc8800baa734f78785a3ef802f4b45f077e39d4f4c637b896a6156c43f43c33c6c757a6c5dff1469139dd15507b0260ae8e3801b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x81ad394c0fa87e99ca46e1aca093bee020f203f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ee1bb0a1bf6e95e6fa0d8fba262048db1a35654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ee1bb0a1bf6e95e6fa0d8fba262048db1a35654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xfe7c47895edb12a990b311df33b90cfea1d44c24"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81ad394c0fa87e99ca46e1aca093bee020f203f4"]
  is: 798104508689888758150976
  says: "the Safe holds 798,105 U0R"
  for: [what, notes]
- id: taken-2
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000fe7c47895edb12a990b311df33b90cfea1d44c240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000a9015505228a2fa337400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001862bc9ad9130400514be5500c70eba49fd90532d858570d0e0a80762439000922b204e53a052dfb38a9473dd415dfae40bdb8c9cc13625ff1c21423947d4979ffb1be40057c107aa5697f4f91d520955fcfde1ad7457e1a61bdd6813c180abe2c8df30ad81b126dbfa2a3723600a68e53c3c6426c76b7ed756a87cf4527b3d68362c1cb530e1012e89109bdc6aa6b08be42975fe518391d6c767f17c94a1204955ad19671d0014bb8cedaf9c47702727fdc30f285979d3a5a05a564e6d359a5ca7a0e11c8fe8b1b29e0209bd6f2fa8d16e43c40d19cbf7f5220e00a2c0527be67c2355135f85bc952988e50ef90deb0354899e1f3326be0dbfbe7bfea3a5ad702e1d6a011b0e86759057f5a9ff3dd7b1bd4dd66e0a45c898f75555002a307ab01fe9762a1406913951380ba78820262f44d21fb8ae6d3992d6fd2b272316f4d3084e4472321c27f3a11ef0c81bb515ac366ba4fca1ebc293279cfa805b7aeb96225a845e1dc34af94a3fa5dea57d8747d16522be6a00a1e4dd22ed2ff0e9436d11b66d9f5d9e1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x81ad394c0fa87e99ca46e1aca093bee020f203f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 798,105 U0R to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81ad394c0fa87e99ca46e1aca093bee020f203f4"]
  is: 761326371318416524150898
  says: "the Safe holds 761,326 USD0"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "a09913d59267bfe2d809107c8f966d51d43c4504bf900246b3938bcf3282b277"
related: [safe-81ad394c-vault-owner-keys]
---

## What happens

This Safe runs any transaction that six of its eleven owners sign. All eleven owners are ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 1,761,611 eUSD0-4, 798,105 U0R and 761,326 USD0.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x81ad394c0fa87e99ca46e1aca093bee020f203f4#readProxyContract) needs six of its eleven owners, none with code.
- In a simulation, six test keys in the owners' places make the Safe send all its [eUSD0-4](https://etherscan.io/address/0xd001f0a15d272542687b2677ba627f48a4333b5d?a=0x81ad394c0fa87e99ca46e1aca093bee020f203f4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x81ad394c0fa87e99ca46e1aca093bee020f203f4: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $759,927
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,761,611 eUSD0-4 ($1.8M), 798,105 U0R ($0.8M), 761,326 USD0 ($0.8M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. None of today's owners paid in. 0x10dceb0d, an owner until block 21,944,814, paid in $948. Others left $16.8M: 0xb4fb31e7 $5.9M and 0xa55af35e $2.5M the most. The total counts only part of what the bUSD0 token's contract 0x35d89493 sent, 27.4M USD0 in all. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: `project` emptied: Safe wrote the code and doesn't hold these keys (#6921).
- 2026-12-31: the bUSD0 contract named among those that paid in (#6964).
- 2027-01-01: who owned the wallet at each payment read; the sentence on owners corrected (#209).
