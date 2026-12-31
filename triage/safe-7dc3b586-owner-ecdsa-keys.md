---
id: safe-7dc3b586-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 11189428
  whose: mixed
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getOwners()(address[])"
  is: ["0xb2edbefc5571a4b8189b81ee93966278aca60e36", "0x368e10c83440f3d1e14bfb8a6af363473b963915", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb2edbefc5571a4b8189b81ee93966278aca60e36"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x368e10c83440f3d1e14bfb8a6af363473b963915"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x95cedc6cae970e28c400ca280ba7e19d40f13be9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "nonce()(uint256)"
  is: 313
  says: "the Safe has run 313 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"]
  is: 5145033994372
  says: "the Safe holds 5,145,034 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004adebec70840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9752ef460606a7ca0cc2b4753d96dc52994e0b3f3744dff19429e828ed9552020daaaf9d4b0fe6abaf749e7e8ac2f0d7271a77aa0b74adc78ea09f5577a89051bb0dae50f40c6c6a73bbffef677614612d7f22c593dbeb7cec28d9a30877d020353be9d7e6dbc90d765d6dd0a0440cc041729db17b193beb4e95d8e6af3e9da671c28f8a7e6e65eef17fcd24ab8e0f553b2b1fc769a8ad53052e728f099944449412b959d4adde17f4b24eef1c63c8584c27e90be09cba24716d5fc84b4ee9936811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004adebec70840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9752ef460606a7ca0cc2b4753d96dc52994e0b3f3744dff19429e828ed9552020daaaf9d4b0fe6abaf749e7e8ac2f0d7271a77aa0b74adc78ea09f5577a89051bb0dae50f40c6c6a73bbffef677614612d7f22c593dbeb7cec28d9a30877d020353be9d7e6dbc90d765d6dd0a0440cc041729db17b193beb4e95d8e6af3e9da671c28f8a7e6e65eef17fcd24ab8e0f553b2b1fc769a8ad53052e728f099944449412b959d4adde17f4b24eef1c63c8584c27e90be09cba24716d5fc84b4ee9936811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004adebec70840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9752ef460606a7ca0cc2b4753d96dc52994e0b3f3744dff19429e828ed9552020daaaf9d4b0fe6abaf749e7e8ac2f0d7271a77aa0b74adc78ea09f5577a89051bb0dae50f40c6c6a73bbffef677614612d7f22c593dbeb7cec28d9a30877d020353be9d7e6dbc90d765d6dd0a0440cc041729db17b193beb4e95d8e6af3e9da671c28f8a7e6e65eef17fcd24ab8e0f553b2b1fc769a8ad53052e728f099944449412b959d4adde17f4b24eef1c63c8584c27e90be09cba24716d5fc84b4ee9936811c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b2edbefc5571a4b8189b81ee93966278aca60e36000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b2edbefc5571a4b8189b81ee93966278aca60e36000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x8292bb45bf1ee4d140127049757c2e0ff06317ed"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"]
  is: 4209845997341144778143238
  says: "the Safe holds 4,209,846 RLUSD"
  for: [what, notes]
- id: taken-2
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  data: "0x6a7612020000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000037b78357465bd7815f6060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37f810e205afaa9ea056213ff2717f53c232a2305ce2008948e489cb3cfac58b74c1de25b31bc65e745ff82c8cf5febbf555c9e04a80fc56f90291869aaf609c71cf6a28e030288e41d9e4614766b1cf67d4a34934ada69d7192d472edb6986f8c7044725ecbb16cdd5a5db4c85a9fed9837270c72517aff829686ebc1f9c8e9e831c080002e1dcdc612bbe8ff53996e749fa7eb157998be7d48fa31eaca0e08c90a87d6cfd1d0c141a97dc1c61a61e145f327e11fe628a2e66bf2be302c45d33832b1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,209,846 RLUSD to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"]
  is: 373151370421044407327
  says: "the Safe holds 373 rETH"
  for: [what, notes]
- id: sale-paid
  tx: "0x2e9af9721c27f3f15d5d056f761c7700b3674334856b10d43b1f225452a5d00a"
  ok: true
  says: "the multisig of Status's token sale, 0xa646e298, sent Safe 0x7be29fdd 4,500 ETH with this transaction"
  for: [whose, notes]
- id: sale-used
  logs: "0xae78736cd615f374d3085123a210448e74fc6393"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000007be29fddb841584468fd5dc15bb7ab0b45a2bf4f"]
  from: 17244193
  to: 17244193
  min: 1
  has: "00000000000000000000000000000000000000000000010136a1a2487738c070"
  says: "about 6,700 blocks later that Safe staked ETH and got 4,745 rETH for it"
  for: [whose, notes]
- id: sale-money-in
  logs: "0xae78736cd615f374d3085123a210448e74fc6393"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007be29fddb841584468fd5dc15bb7ab0b45a2bf4f", "0x0000000000000000000000007dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"]
  from: 21092148
  to: 21092148
  min: 1
  has: "0000000000000000000000000000000000000000000000d36b5f58ea17700000"
  says: "some 18 months later it paid 3,900 rETH into this Safe"
  for: [whose, notes]
- id: payer-owners
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "getOwners()(address[])"
  is: ["0x7e30e66da7c289d5242266825c726621988e12cb", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x2f2c276f64e7542742331f735e07ba559fcb6cd3", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xc5509018919828d2d64175e2ef25ed1f303445f9"]
  at: 21092148
  says: "the paying Safe had seven owners then"
  for: [whose, notes]
- id: payer-need
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 21092148
  says: "and needed three"
  for: [whose, notes]
- id: owners-then
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getOwners()(address[])"
  is: ["0x7e30e66da7c289d5242266825c726621988e12cb", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x2f2c276f64e7542742331f735e07ba559fcb6cd3", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  at: 21092148
  says: "this Safe had six owners then, all of them among those seven"
  for: [whose, notes]
- id: need-then
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 21092148
  says: "and needed three too"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 5,145,034 USDC, 4,209,846 RLUSD and 373 rETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 413.95 ETH + 11 priced tokens = $11,189,428
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 5,145,034 USDC ($5.1M), 4,209,846 RLUSD ($4.2M), 373 rETH ($0.7M), 414 ETH ($0.6M), 350,235 USDT ($0.3M), 190,378 USDS ($0.2M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, not re-run here beyond the checks. No owner paid in. Safe 0x7be29fdd paid in $48.6M. It had the same owners as this Safe, enough for both thresholds (payer-owners to need-then), so what it held as its own counts with the owners' (census rulings, #6877 and #6901). Part of that is ETH from Status's token sale (sale-paid). The Safe staked it, traded it and lent it to pools, then paid in from it over years (sale-used, sale-money-in). By another session's replay that is at least 8.5% of what this Safe holds. Most of the rest came from 0x625317c3 and 0xa7579b52, and nothing ties them to an owner. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` from open to mixed: a Safe of the same owners paid in money it had used as its own (#6901).
