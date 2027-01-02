---
id: safe-95af9331-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-12 Safe"
status: confirmed
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1662070
  whose: operator
  basis: held
activity:
  txs_90d:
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  fn: "getOwners()(address[])"
  is: ["0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0xecd09feaa768b3c2c3d3b868598e136e0c6fe162", "0x3558e39c0f5b570d37dc323080cfa219148baf18", "0xa860079df3d99fefae9be96e479973cca54ec5ed", "0x04a2684a46934504a62bdf9947af166f01bf14f8", "0x76ab403264cb944b42516874061028796207b498", "0xf53e242230943b039696762f0c8279591e7d70dd", "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762", "0x540a75bb12460a9d0db19e22df3f18a44d35c379", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"]
  says: "the twelve owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd929ff540680f067b6724a9f93ef686cfac5b502"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8e7c469746c638e3d622202c35f7d982c46ce12a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xecd09feaa768b3c2c3d3b868598e136e0c6fe162"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3558e39c0f5b570d37dc323080cfa219148baf18"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xa860079df3d99fefae9be96e479973cca54ec5ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x04a2684a46934504a62bdf9947af166f01bf14f8"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x76ab403264cb944b42516874061028796207b498"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xf53e242230943b039696762f0c8279591e7d70dd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x540a75bb12460a9d0db19e22df3f18a44d35c379"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"]
  is: 1662499997942
  says: "the Safe holds 1,662,500 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000018314b8c8f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186c79cc8722da69c5c9f4e0d63e4d24ed6f9d79bd1f56ec416de9177e686070fc92e70fb2b59f931f3487a1adf70596bd421a781c442540987223e64615d88112d1b8950d012f41092c2d22b2d5be5c8cde02803655dcf4756002813efe0379b34af6d1d0c560981383df69099ac66891ebcee2165aff655ca4bb2cf66c4e0582f0b1cb8dd076417c7dae1946871974efc63b957683169bd19e0c7e9d1919aaae6ac1214684129c27bd76ebfc537fcb90a2a37e7c0daf65bcb3e9f11ad7cb98bbe40b71c236bcf99ad287796216a35d99331616f6735b0b1d7953bb1835c1e66ac74191773ff47551fe02565c39dcbcd08794ce72966dccebc1e11065ab79869d946902c1cf77be26cad2aef1f362b346cd40a7a7fe7d3efe9244efc3376b9e373b288808e7299b56e184863074f64c8d12eb8444bb21c369d63e643f639ed9ada3c252dc01c2120d8264f0cd9134133e5f136d500568efb29f10e853584f57216622458582e3be1e5fe102a03d81396d391ed32b0c7d706630a39cfb57fb0c790effa53aa0a1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000018314b8c8f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186c79cc8722da69c5c9f4e0d63e4d24ed6f9d79bd1f56ec416de9177e686070fc92e70fb2b59f931f3487a1adf70596bd421a781c442540987223e64615d88112d1b8950d012f41092c2d22b2d5be5c8cde02803655dcf4756002813efe0379b34af6d1d0c560981383df69099ac66891ebcee2165aff655ca4bb2cf66c4e0582f0b1cb8dd076417c7dae1946871974efc63b957683169bd19e0c7e9d1919aaae6ac1214684129c27bd76ebfc537fcb90a2a37e7c0daf65bcb3e9f11ad7cb98bbe40b71c236bcf99ad287796216a35d99331616f6735b0b1d7953bb1835c1e66ac74191773ff47551fe02565c39dcbcd08794ce72966dccebc1e11065ab79869d946902c1cf77be26cad2aef1f362b346cd40a7a7fe7d3efe9244efc3376b9e373b288808e7299b56e184863074f64c8d12eb8444bb21c369d63e643f639ed9ada3c252dc01c2120d8264f0cd9134133e5f136d500568efb29f10e853584f57216622458582e3be1e5fe102a03d81396d391ed32b0c7d706630a39cfb57fb0c790effa53aa0a1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000018314b8c8f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186c79cc8722da69c5c9f4e0d63e4d24ed6f9d79bd1f56ec416de9177e686070fc92e70fb2b59f931f3487a1adf70596bd421a781c442540987223e64615d88112d1b8950d012f41092c2d22b2d5be5c8cde02803655dcf4756002813efe0379b34af6d1d0c560981383df69099ac66891ebcee2165aff655ca4bb2cf66c4e0582f0b1cb8dd076417c7dae1946871974efc63b957683169bd19e0c7e9d1919aaae6ac1214684129c27bd76ebfc537fcb90a2a37e7c0daf65bcb3e9f11ad7cb98bbe40b71c236bcf99ad287796216a35d99331616f6735b0b1d7953bb1835c1e66ac74191773ff47551fe02565c39dcbcd08794ce72966dccebc1e11065ab79869d946902c1cf77be26cad2aef1f362b346cd40a7a7fe7d3efe9244efc3376b9e373b288808e7299b56e184863074f64c8d12eb8444bb21c369d63e643f639ed9ada3c252dc01c2120d8264f0cd9134133e5f136d500568efb29f10e853584f57216622458582e3be1e5fe102a03d81396d391ed32b0c7d706630a39cfb57fb0c790effa53aa0a1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c":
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
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d929ff540680f067b6724a9f93ef686cfac5b502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d929ff540680f067b6724a9f93ef686cfac5b502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getOwners()(address[])"
  is: ["0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0x3558e39c0f5b570d37dc323080cfa219148baf18", "0xa860079df3d99fefae9be96e479973cca54ec5ed", "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211", "0x10b070b01284a1405faa3a633697547d3db2b38d", "0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7", "0xd7dd9b2af7eacb2db2b62d12da17bea9ff07770b", "0xcf27de5faf930b9630962748bce10c343200e507", "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762", "0x540a75bb12460a9d0db19e22df3f18a44d35c379", "0x04a2684a46934504a62bdf9947af166f01bf14f8", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"]
  says: "Safe 0x075a40ed has nine of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "and needs seven signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6 of 12 ECDSA owners read (one 7702-delegated); run moves the USDC; shared Safe needs 7 and has 9 of these keys; whose: owner paid in all, nothing untied"
  claims: "310e940a257c1a8d3da33a508570811b8a2ab77d8c6e2102b04f8c4958fbe75a"
related: [gnosissafel2-075a40ed-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that six of its twelve owners sign. All twelve owners are ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 1,662,500 USDC. Seven of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c#readProxyContract) needs six of its twelve owners; one of them carries an EIP-7702 delegation.
- In a simulation, six test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x95af93311c1e1b8ecd4d1bcdf9081e85addb2f0c: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $1,662,070
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.66M.
- Shared keys: one forgery of seven keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x075a40ed (gnosissafel2-075a40ed-owner-ecdsa-keys), $2.1M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xecd09fea paid in $3.4M; the owners took out $1.7M. Two former owners count as owners. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
