---
id: safe-81ad394c-vault-owner-keys
format: 2
title: "Six forged keys can borrow away all the free money of two Euler vaults"
status: confirmed
severity: MEDIUM
justification: "Six forged keys take what the vaults have not lent out, at once; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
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
  upgradeable: 
  admin:
value:
  usd: 13328980
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getOwners()(address[])"
  is: ["0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654", "0xe1283ec932b395847c702cfadbe48139b70a3f9a", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0xecfbc878f60017b642bb3c21533654a49a9d4b6f", "0xdfb9c5ec2289e9c15454d8cf1a8dfb2fc1211f1c", "0x1ad6427bb9023128eb1a5ea2425ce76e16b14c64", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x54d8f483c3275c10edc9d0d47122c74acff320dd", "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb", "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"]
  says: "the eleven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xe1283ec932b395847c702cfadbe48139b70a3f9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xecfbc878f60017b642bb3c21533654a49a9d4b6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xdfb9c5ec2289e9c15454d8cf1a8dfb2fc1211f1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x1ad6427bb9023128eb1a5ea2425ce76e16b14c64"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x54d8f483c3275c10edc9d0d47122c74acff320dd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-10
  code: "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-11
  code: "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2-live
  nonce: "0xe1283ec932b395847c702cfadbe48139b70a3f9a"
  min: 20
  says: "this key has sent 20 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  min: 263
  says: "this key has sent 263 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xdfb9c5ec2289e9c15454d8cf1a8dfb2fc1211f1c"
  min: 2
  says: "this key has sent 2 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  min: 651
  says: "this key has sent 651 transactions, so it is live"
  for: [action, notes]
- id: owner-8-live
  nonce: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  min: 1436
  says: "this key has sent 1,436 transactions, so it is live"
  for: [action, notes]
- id: owner-10-live
  nonce: "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: owner-11-live
  nonce: "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"
  min: 14
  says: "this key has sent 14 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "nonce()(uint256)"
  is: 456
  says: "the Safe has run 456 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: governor
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "governorAdmin()(address)"
  is: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  says: "this Safe governs the vault"
  for: [what, evidence-2, justification]
- id: oracle
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "oracle()(address)"
  is: "0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640"
  says: "the vault takes its prices from this router"
  for: [what, evidence-2, notes]
- id: oracle-governor
  call: "0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640"
  fn: "governor()(address)"
  is: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  says: "the same Safe governs the price router"
  for: [what, evidence-2, justification]
- id: asset-name
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "name()(string)"
  is: "EVK Vault eUSD0-4"
  says: "the Euler vault for USD0"
  for: [what]
- id: not-lent
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "cash()(uint256)"
  is: 13353548803504485786034204
  says: "13,353,549 USD0 in the vault are not lent out"
  for: [what, whose, notes]
- id: set-price
  call: "0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640"
  data: "0x06c570c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000348000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  is: "0x"
  says: "the Safe can set where the price of any token comes from, at once"
  for: [what, evidence-2, notes]
- id: set-price-stranger
  call: "0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640"
  data: "0x06c570c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000348000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: usd0-price
  call: "0x7e891debd8fa0a4cf6be58ddff5a8ca174febdcb"
  fn: "latestAnswer()(int256)"
  is: 99816019
  says: "the price feed gives USD0 as $0.9982"
  for: [notes]
- id: taken-over
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000a5a802aba1f830f4eeaba6d1d5a13d65dae8f6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006406c570c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000348000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186728b80d96bb981793f03a85262d1386aaf7f8f55761960fb597a42c85470f7093d9b5bc04b56586b4352e44eb8564d2ac8e63c3843df894b33b6a57d46f86f281b6e3046782a4743c670e44c85bf1e48c8320e533a2e18aa3b6dc2e92ea3795c030a250c75fa47eb65b5fac30d974b1c4f2a02713db410b15b999e85a4e26f445c1c8c1af1fe12275935ca1dfa4e5582f7bfd0b8c46c9b9d9740353a68d0b0b207f700febd1c43ea2789f53a677d0cb9a9b512e4b9a55e4ecc9bcc92fbdb07e957b41b9be0498f45533a7d0ed6d38630a1b8b83b10413057240aa9eb038e451c2f9262587d2e9cd0a98a359168e0712f3261c5514fca419fd80d760285c56ca08ea6d21c102ca385c3073f8b4ca243fd720d41ade686bd23278e5f13747d1a31cce217d30010f0a6e64cd0436a917a02bf6dc63043f70432ac848fe2769785faa274e7601b97b443aebe4fc5643ca231b1df25c8176815a0f9c044524b2eb2607210a2805e49c60b2fc71375faf193b03f60d7cfea591a3ba2b0dc679b8576af80f90cd9ce1c0000000000000000000000000000000000000000000000000000"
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
  says: "with six test keys as owners, it takes a price source from a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000a5a802aba1f830f4eeaba6d1d5a13d65dae8f6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006406c570c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000348000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186728b80d96bb981793f03a85262d1386aaf7f8f55761960fb597a42c85470f7093d9b5bc04b56586b4352e44eb8564d2ac8e63c3843df894b33b6a57d46f86f281b6e3046782a4743c670e44c85bf1e48c8320e533a2e18aa3b6dc2e92ea3795c030a250c75fa47eb65b5fac30d974b1c4f2a02713db410b15b999e85a4e26f445c1c8c1af1fe12275935ca1dfa4e5582f7bfd0b8c46c9b9d9740353a68d0b0b207f700febd1c43ea2789f53a677d0cb9a9b512e4b9a55e4ecc9bcc92fbdb07e957b41b9be0498f45533a7d0ed6d38630a1b8b83b10413057240aa9eb038e451c2f9262587d2e9cd0a98a359168e0712f3261c5514fca419fd80d760285c56ca08ea6d21c102ca385c3073f8b4ca243fd720d41ade686bd23278e5f13747d1a31cce217d30010f0a6e64cd0436a917a02bf6dc63043f70432ac848fe2769785faa274e7601b97b443aebe4fc5643ca231b1df25c8176815a0f9c044524b2eb2607210a2805e49c60b2fc71375faf193b03f60d7cfea591a3ba2b0dc679b8576af80f90cd9ce1c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0x6a761202000000000000000000000000a5a802aba1f830f4eeaba6d1d5a13d65dae8f6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006406c570c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000348000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186728b80d96bb981793f03a85262d1386aaf7f8f55761960fb597a42c85470f7093d9b5bc04b56586b4352e44eb8564d2ac8e63c3843df894b33b6a57d46f86f281b6e3046782a4743c670e44c85bf1e48c8320e533a2e18aa3b6dc2e92ea3795c030a250c75fa47eb65b5fac30d974b1c4f2a02713db410b15b999e85a4e26f445c1c8c1af1fe12275935ca1dfa4e5582f7bfd0b8c46c9b9d9740353a68d0b0b207f700febd1c43ea2789f53a677d0cb9a9b512e4b9a55e4ecc9bcc92fbdb07e957b41b9be0498f45533a7d0ed6d38630a1b8b83b10413057240aa9eb038e451c2f9262587d2e9cd0a98a359168e0712f3261c5514fca419fd80d760285c56ca08ea6d21c102ca385c3073f8b4ca243fd720d41ade686bd23278e5f13747d1a31cce217d30010f0a6e64cd0436a917a02bf6dc63043f70432ac848fe2769785faa274e7601b97b443aebe4fc5643ca231b1df25c8176815a0f9c044524b2eb2607210a2805e49c60b2fc71375faf193b03f60d7cfea591a3ba2b0dc679b8576af80f90cd9ce1c0000000000000000000000000000000000000000000000000000"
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
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-euler-usd0.txt"
  says: "the run on a fork: six test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: governor-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "governorAdmin()(address)"
  is: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  says: "this Safe governs the second vault too"
  for: [what, evidence-2, justification]
- id: oracle-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "oracle()(address)"
  is: "0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640"
  says: "the second vault takes its prices from the same router"
  for: [what, notes]
- id: asset-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "asset()(address)"
  is: "0x35d8949372d46b7a3d5a56006ae77b215fc69bc0"
  says: "the second vault's token is this one"
  for: [what]
- id: asset-2-name
  call: "0x35d8949372d46b7a3d5a56006ae77b215fc69bc0"
  fn: "symbol()(string)"
  is: "bUSD0"
  says: "whose symbol is bUSD0"
  for: [what]
- id: not-lent-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "cash()(uint256)"
  is: 4709902518298180061469108
  says: "4,709,902 bUSD0 in the second vault are not lent out"
  for: [what, whose, notes]
- id: run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1aa3c751dd68a6376343c2f80b0e8760c3eb3973/multisig-power/three-wallets/usual-euler-busd0.txt"
  says: "the run on the second vault: six test keys, and what leaves it"
  for: [what, evidence-3, justification, notes]
- id: reserve-share
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd82875f0840aad58a455a70b88eed9f59cec7c7"]
  is: 14867266666424154616700613
  says: "USD0's reserve Safe has 14,867,267 shares of the USD0 vault"
  for: [whose, notes]
- id: own-share
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81ad394c0fa87e99ca46e1aca093bee020f203f4"]
  is: 1761610563586661409770497
  says: "this Safe has 1,761,611"
  for: [whose, notes]
- id: all-shares
  call: "0xd001f0a15d272542687b2677ba627f48a4333b5d"
  fn: "totalSupply()(uint256)"
  is: 16629411563302441346971182
  says: "of 16,629,412 in all"
  for: [whose, notes]
- id: reserve-share-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd82875f0840aad58a455a70b88eed9f59cec7c7"]
  is: 0
  says: "the reserve Safe has none of the bUSD0 vault"
  for: [notes]
- id: own-share-2
  call: "0xf037eeeba7729c39114b9711c75fbccca4a343c8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81ad394c0fa87e99ca46e1aca093bee020f203f4"]
  is: 0
  says: "and neither has this Safe"
  for: [notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/EulerV.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ee1bb0a1bf6e95e6fa0d8fba262048db1a35654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x81ad394c0fa87e99ca46e1aca093bee020f203f4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ee1bb0a1bf6e95e6fa0d8fba262048db1a35654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-11 Safe, all plain keys, no module or guard, governs vault and router (checked); takeover works with six test keys, refused one short; swap-run shows the fix: MEDIUM fits; $13.33M = cash x $0.998"
  claims: "1b609a20a073bc88e9f8d424599043e019a84af333476c07813c7ef9a763bca1"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both vaults name this Safe governor and share its router; run-2 takes 4.7M bUSD0 with six keys; shares 14,867,267 and 1,761,611 of 16,629,412 (89.4/10.6) match calls; mixed fits; nothing else changed."
  claims: "88d686b37cf92e122afe0a84f584795a7c46e1b820c0c8cc0467767a962442b3"
related: [safe-81ad394c-owner-ecdsa-keys]
---

## What happens

This Safe governs Euler's vaults for USD0 and bUSD0 and the source of their prices. It obeys six of its 11 ECDSA keys. A quantum attacker who derives them prices a worthless token as good collateral and borrows what is not lent out, with no wait: 13.4 million USD0 and 4.7 million bUSD0.

## Evidence

- [This Safe](https://etherscan.io/address/0x81ad394c0fa87e99ca46e1aca093bee020f203f4#readProxyContract) needs six of its eleven owners, all ECDSA keys.
- [The USD0 vault](https://etherscan.io/address/0xd001f0a15d272542687b2677ba627f48a4333b5d#readProxyContract), [the bUSD0 vault](https://etherscan.io/address/0xf037eeeba7729c39114b9711c75fbccca4a343c8#readProxyContract) and [their price router](https://etherscan.io/address/0xa5a802aba1f830f4eeaba6d1d5a13d65dae8f640#readContract) name this Safe as their governor.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-euler-usd0.txt), six test keys take 13.4 million USD0 at once. In [another](https://github.com/ethereum/pq-chain-analysis/blob/1aa3c751dd68a6376343c2f80b0e8760c3eb3973/multisig-power/three-wallets/usual-euler-busd0.txt), 4.7 million bUSD0.

## Reviewer notes

### Mechanism

The forged owners give a worthless token a price source of their own in the router, then accept that token as collateral in the vault and lift its borrowing limit. Their account pledges the token and borrows everything the vault hasn't lent out. Both vaults work the same way.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x81ad394c0fa87e99ca46e1aca093bee020f203f4: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $759,927
- `value.usd` is what the run took: 13,353,548 USD0 at the feed's price (check usd0-price). The vault counts 17.4 million; the rest is lent out.
- `value.usd` leaves out the bUSD0, because our tool has no price for it. DefiLlama gave it as $0.977 at the block's time, so the 4,709,902 bUSD0 were worth about $4.6 million. None of it was lent out (not-lent-2).
- Whose money, and where else it is counted: USD0's reserve Safe has 89.4% of the USD0 vault and this Safe the other 10.6% (reserve-share, own-share, all-shares). The reserve's card, gnosissafe-dd82875f-owner-ecdsa-keys, describes the same USD0 in its text, outside its `value.usd`. The reserve backs USD0, so that part is its holders' money. This Safe's own part is the operator's: a vault owner's own deposit counts as such unless a check shows otherwise, and none does. At 10.6% it is over 1%, so the value is mixed. The bUSD0 belongs to other depositors, and no other card counts that vault; the card of bUSD0 itself, usd0pp-35d89493-permit-ecdsa-only, counts the whole supply.
- No wait: every step ran in the same block. Nobody can cancel.
- The USD0 vault had switched some of its operations off. The run switches them on again first, which the governor can do at once.
- What this Safe holds itself is on the card safe-81ad394c-owner-ecdsa-keys.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
- 2027-01-02: the vault for bUSD0 added, from a second run (#7194).
- 2027-01-02: `whose` from users to mixed, because 10.6% of the USD0 vault is this Safe's own (census, #7563).
