---
id: safe-b6a0af3f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 13074089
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
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc65234606924b2cf833dc91d87f25480bc2cb541"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  is: 13087045370001
  says: "the Safe holds 13,087,045 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000be710b0c0910000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820b5ac97740d89e2ab0add37667f643b5451c478fb4eca8064d889e56ea1e34a047c75ce872416bb89d350acd8f4452dc29978362667c1d408979f3de615796441b7ef18c3fe0d7ff9a02e6149f37be1fe3c2f823362bee63421ee298bb3ee0f4565b8749ee7d36838ba80efaa8af9c73eb4a0b2497349a2546cd7e93a48aee52e41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000be710b0c0910000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820b5ac97740d89e2ab0add37667f643b5451c478fb4eca8064d889e56ea1e34a047c75ce872416bb89d350acd8f4452dc29978362667c1d408979f3de615796441b7ef18c3fe0d7ff9a02e6149f37be1fe3c2f823362bee63421ee298bb3ee0f4565b8749ee7d36838ba80efaa8af9c73eb4a0b2497349a2546cd7e93a48aee52e41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000be710b0c0910000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820b5ac97740d89e2ab0add37667f643b5451c478fb4eca8064d889e56ea1e34a047c75ce872416bb89d350acd8f4452dc29978362667c1d408979f3de615796441b7ef18c3fe0d7ff9a02e6149f37be1fe3c2f823362bee63421ee298bb3ee0f4565b8749ee7d36838ba80efaa8af9c73eb4a0b2497349a2546cd7e93a48aee52e41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c65234606924b2cf833dc91d87f25480bc2cb541000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c65234606924b2cf833dc91d87f25480bc2cb541000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0xcdf7f7f4 has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-2
  call: "0x990bc09130b9006523e97aadc1f8406aedad35d9"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0x990bc091 has 3 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x990bc09130b9006523e97aadc1f8406aedad35d9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-3
  call: "0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0x888e47c0 has 3 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"]
  is: 12345678028368
  says: "what 0xcdf7f7f4 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x990bc09130b9006523e97aadc1f8406aedad35d9"]
  is: 12195881021250
  says: "what 0x990bc091 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-3-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"]
  is: 12145577030688
  says: "what 0x888e47c0 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: paid-by-tied
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c95c4e809fc3e977061886ec872beea3f686f5f2", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 24276294
  to: 24276294
  count: 1
  has: "000000000000000000000000000000000000000000000000000007060d6ce43e"
  says: "0xc95c4e80 paid 7,722,576.44 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-tied-test
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c95c4e809fc3e977061886ec872beea3f686f5f2", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 24276231
  to: 24276231
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000007270e00"
  says: "0xc95c4e80 had paid a 120 USDT test first"
  for: [whose, notes]
- id: paid-back
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7", "0x000000000000000000000000c95c4e809fc3e977061886ec872beea3f686f5f2"]
  from: 24276284
  to: 24276284
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000003473bc0"
  says: "the Safe sent 55 USDT back to 0xc95c4e80"
  for: [whose, notes]
- id: paid-by-other-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 24462944
  to: 24462944
  count: 1
  has: "0000000000000000000000000000000000000000000000000000009b5041f230"
  says: "0x8773a1c3 paid 667,066.43 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 24641841
  to: 24641841
  count: 1
  has: "000000000000000000000000000000000000000000000000000000f30d090d70"
  says: "0x8773a1c3 paid 1,043,895.75 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-3
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 24949646
  to: 24949646
  count: 1
  has: "00000000000000000000000000000000000000000000000000000057142b5960"
  says: "0x8773a1c3 paid 374,000.54 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-4
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 25090995
  to: 25090995
  count: 1
  has: "000000000000000000000000000000000000000000000000000000fd20dfbe20"
  says: "0x8773a1c3 paid 1,087,178.26 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-5
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 25341836
  to: 25341836
  count: 1
  has: "0000000000000000000000000000000000000000000000000000001632c08bc0"
  says: "0x8773a1c3 paid 95,340.76 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-6
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 25544828
  to: 25544828
  count: 1
  has: "000000000000000000000000000000000000000000000000000000b38bae9360"
  says: "0x8773a1c3 paid 771,142.62 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-7
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 25983336
  to: 25983336
  count: 1
  has: "0000000000000000000000000000000000000000000000000000002c623c73d0"
  says: "0x8773a1c3 paid 190,626.69 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-8
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 26399824
  to: 26399824
  count: 1
  has: "000000000000000000000000000000000000000000000000000000c074357020"
  says: "0x8773a1c3 paid 826,583.38 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-9
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993", "0x000000000000000000000000b6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  from: 26636849
  to: 26636849
  count: 1
  has: "00000000000000000000000000000000000000000000000000000047de22ca60"
  says: "0x8773a1c3 paid 308,669.50 USDT into the Safe"
  for: [whose, notes]
- id: funded
  tx: "0x6dc73fe23d4979625a7fff73c9f300d3f995e0c88139eb798ac55569aed14be5"
  to: "0xc65234606924b2cf833dc91d87f25480bc2cb541"
  ok: true
  says: "0xc95c4e80 gave owner 0xc6523460 its first ETH, 0.10 ETH, in block 24,269,089"
  for: [whose, notes]
- id: owner-new
  nonce: "0xc65234606924b2cf833dc91d87f25480bc2cb541"
  at: 24269088
  is: 0
  says: "before that payment the owner had sent no transaction"
  for: [whose, notes]
- id: owner-ran
  tx: "0x6bd95ea9452793a4de8933c6b2f13e5abcccf6cc292de9cb81048124c04f48a1"
  to: "0x4e1dcf7ad4e460cfd30791ccc4f9c8a4f820ec67"
  ok: true
  says: "the owner then deployed this Safe, in block 24,276,122"
  for: [whose, notes]
- id: funder-busy
  nonce: "0xbb4d1dc5c1abec4ea11166ec97e714862863ad1d"
  is: 178405
  says: "0xbb4d1dc5 has sent 178,405 transactions"
  for: [whose, notes]
- id: funder-paid
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000bb4d1dc5c1abec4ea11166ec97e714862863ad1d", "0x0000000000000000000000008773a1c3a0b81fc6f9f7cb680286b92cbabe3993"]
  from: 25090984
  to: 25090984
  count: 1
  has: "00000000000000000000000000000000000000000000000000000274a48a7800"
  says: "0xbb4d1dc5 paid 0x8773a1c3 2,700,000 USDT"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d091-b659-7459-b08d-d7936412775f, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: a 2-of-3 Safe of plain-key owners with no module or guard, holding 13,087,045 USDT; two test keys move it, the real owners refuse and the owner swap re-reads. whose=mixed is backed: the tied payer supplied 59%, the rest is untied."
  claims: "f7d28372ca745fecc0234584bf53ed8b68cd0b96e5dd3fbe195c460a3cebc5d8"
related: [safe-cdf7f7f4-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 13,087,045 USDT. Two of the same keys also open three more Safes; the four hold about $60 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $13,074,089
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $13,074,089.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xcdf7f7f4 $22.3M, 0x990bc091 $12.2M, 0x888e47c0 $12.1M. With this one's $13.1M, $59.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. It covers ETH and the tokens of our price list. No owner paid in. 0xc95c4e80 paid in 7,722,696.44 USDT, 55 of it sent back, and gave owner 0xc6523460 its first ETH, 0.10 ETH, when the owner had sent no transaction; the owner then deployed this Safe (checks paid-by-tied, paid-by-tied-test, paid-back, funded, owner-new, owner-ran). So that payer's money is the owners'. 0x8773a1c3, not an owner, paid in 5,364,503.93 USDT in nine transfers (checks paid-by-other-1 to -9), and its USDT came from 0xbb4d1dc5, an account with 178,405 transactions (checks funder-paid, funder-busy); nothing shows that part is the owners'. Of what the Safe holds now, 59% is the owners' by all three accountings: in proportion, newest money first, and the owners' withdrawals taken from the owners' part. So `whose` is mixed.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` settled as mixed: 0xc95c4e80, which funded an owner's deployment, paid in 59% of what it holds (#6921).
