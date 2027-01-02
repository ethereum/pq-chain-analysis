---
id: safe-4b45d73b-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2693
  whose:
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
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  fn: "getOwners()(address[])"
  is: ["0x381e2495e683868f693aa5b1414f712f21d34b40", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x381e2495e683868f693aa5b1414f712f21d34b40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  fn: "nonce()(uint256)"
  is: 280
  says: "the Safe has run 280 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xcf62f905562626cfcdd2261162a51fd02fc9c5b6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"]
  is: 2499339361698319271758205
  says: "the Safe holds 2,499,339 sfrxUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021141755245275958897d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34627532a89b5624e18c92c6ee84039e4e78b30b4dcb14a5e85ab49e580a7cadd4c71a77a4b8192c3a8bfe4eabb1d6a8f1a882508063af52f9c1d5245861e42fa1b810ac87fd8456343205c913ef905cf2b8f81dbca63b1a73b4da1d76a5b38bbe744f2420cb434d1a8d76b34f62719885483ba216d77add4aeef785527b7e87d9b1ce656ffd7213f158f31ee46df5f9b8e0170da7625c41cd168a32ceef85fd87337520fc332054eb02893d94575d4bb266d573b9162a8bf91d7cf40d252a20376a11c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the sfrxUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021141755245275958897d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34627532a89b5624e18c92c6ee84039e4e78b30b4dcb14a5e85ab49e580a7cadd4c71a77a4b8192c3a8bfe4eabb1d6a8f1a882508063af52f9c1d5245861e42fa1b810ac87fd8456343205c913ef905cf2b8f81dbca63b1a73b4da1d76a5b38bbe744f2420cb434d1a8d76b34f62719885483ba216d77add4aeef785527b7e87d9b1ce656ffd7213f158f31ee46df5f9b8e0170da7625c41cd168a32ceef85fd87337520fc332054eb02893d94575d4bb266d573b9162a8bf91d7cf40d252a20376a11c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021141755245275958897d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34627532a89b5624e18c92c6ee84039e4e78b30b4dcb14a5e85ab49e580a7cadd4c71a77a4b8192c3a8bfe4eabb1d6a8f1a882508063af52f9c1d5245861e42fa1b810ac87fd8456343205c913ef905cf2b8f81dbca63b1a73b4da1d76a5b38bbe744f2420cb434d1a8d76b34f62719885483ba216d77add4aeef785527b7e87d9b1ce656ffd7213f158f31ee46df5f9b8e0170da7625c41cd168a32ceef85fd87337520fc332054eb02893d94575d4bb266d573b9162a8bf91d7cf40d252a20376a11c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000381e2495e683868f693aa5b1414f712f21d34b40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000381e2495e683868f693aa5b1414f712f21d34b40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xe0d7755252873c4ef5788f7f45764e0e17610508"
  fn: "getOwners()(address[])"
  is: ["0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xcbc616d595d38483e6adc45c7e426f44bf230928"]
  says: "Safe 0xe0d77552 has four of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xe0d7755252873c4ef5788f7f45764e0e17610508"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getOwners()(address[])"
  is: ["0x381e2495e683868f693aa5b1414f712f21d34b40", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0xc28339c70054bc22255a74e927a0b9e9a475f224", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "Safe 0x8306300f has five of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: shared-3
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getOwners()(address[])"
  is: ["0x0bfda3970a72557a5c785c90b0d85aad092d5a3a", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0x9feab70f3c4a944b97b7565bac4991df5b7a69ff", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"]
  says: "Safe 0x56398b89 has three of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: aave4-supplied
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [12, "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"]
  is: 13837812349956466982846747
  says: "the Safe has 13,837,812 frxUSD lent on Aave v4"
  for: [what, notes]
- id: aave4-asset
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x77778db3000000000000000000000000000000000000000000000000000000000000000c"
  is: "0x000000000000000000000000cacd6fd266af91b8aed52accc382b4e165586e29000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000"
  says: "that reserve is frxUSD: the reserve's first word names it"
  for: [what, notes]
- id: aave4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [12, "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"]
  is: 0
  says: "the Safe owes nothing on that reserve"
  for: [notes]
- id: aave4-withdraw
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000041a522386d9b95c0000000000000000000000000000004b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  from: "0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  is: "0x000000000000000000000000000000000000000000040da5c01948e553d4f0d4000000000000000000000000000000000000000000041a522386d9b95c000000"
  says: "the Safe can withdraw 4,960,000 frxUSD at the block; the rest is lent out"
  for: [what, notes]
- id: aave4-withdraw-stranger
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000041a522386d9b95c0000000000000000000000000000004b45d73b83686e69d08e61105fdb7f7b51f41bc1"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can withdraw it for the Safe"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-e0d77552-owner-ecdsa-keys, gnosissafe-8306300f-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 13,837,812 frxUSD lent on Aave v4, 4.96 million at once, and 2,499,339 sfrxUSD. Four of these keys open three more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [sfrxUSD](https://etherscan.io/address/0xcf62f905562626cfcdd2261162a51fd02fc9c5b6?a=0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner. A contract owner can answer through isValidSignature(bytes,bytes).

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1: verified, name GnosisSafeProxy
- value at block 26,740,000: 0.10 ETH + 1 priced token = $2,693
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: CRV $3k. `value.usd` doesn't count ffrxUSD(sfrxETH)-58 $4.38M, sfrxUSD $3.07M, KPKfrxUSD $1.61M, frxUSDUSDT $1.01M, ffrxUSD(sfrxUSD)-69 $625k, ffrxUSD(WFRAX)-68 $454k, sfrscrvUSD $200k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC); a vault share is its rate times that price.
- Lent on Aave v4, which our tool doesn't read: 13,837,812 frxUSD on reserve 12 of spoke 0x94e7a5dc, with nothing owed there (aave4-supplied, aave4-asset, aave4-debt). At the block the Safe could withdraw 4,960,000 of it at once, because borrowers had the rest, and a stranger none (aave4-withdraw, aave4-withdraw-stranger). `value.usd` leaves it out.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xe0d77552 (gnosissafe-e0d77552-owner-ecdsa-keys); 0x8306300f (gnosissafe-8306300f-owner-ecdsa-keys); 0x56398b89, $1.5M.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xb1748c79, a wallet contract tied to the owners, paid in $5.7M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. By how withdrawals are counted, 32 to 48% of today's money would be tokens minted in transactions an owner sent. But no owner paid in, and what was given for those tokens isn't shown. It shares three owners with 0xb1748c79, which Frax's own code lists as its Comptrollers. Nothing shows whose the money is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
- 2027-01-02: the front, a check and the notes name the 13,837,812 frxUSD it has lent on Aave v4, which the filing had missed (#7515).
