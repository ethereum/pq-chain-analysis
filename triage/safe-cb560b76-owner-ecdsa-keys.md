---
id: safe-cb560b76-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7266414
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "getOwners()(address[])"
  is: ["0xa3043314cde2b7bf09f6545c256feecd834c0c2e", "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95", "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a", "0x282b3839ca6b900620af2444d7dea7817d04b59e", "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf", "0x8ac97c3421587c0c2325a6c014635ef9be9246f3", "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f", "0x496a1152027bd4674db806b21ba67ae60418e750"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa3043314cde2b7bf09f6545c256feecd834c0c2e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x282b3839ca6b900620af2444d7dea7817d04b59e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x8ac97c3421587c0c2325a6c014635ef9be9246f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x496a1152027bd4674db806b21ba67ae60418e750"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"]
  is: 3270713562147
  says: "the Safe holds 3,270,714 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002f985b854230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046a46d8f98c52b57db459dee33869644127ed230cb5ec0ca87fa2ad9a7b52727b31ee41bb9822f0dce08fd4842210ee69b2c96694472f7e713712beb3703b542c1cdc6cdabea3ce9bac2bb40710eb264a91a5631e43258ce7b072b405cc543ae71f0780672cceadfd9f77f40755fdf97793e4de7343c8811de9faf81cb1124866711b6b47e6efe577c858a7f482b20fd0642868a722e10f43e2b7fb92fbe5ec8e8cd057089ec7c3f4ef2166bd0afc5f8425b77927dfdb0059afb5027ce6fd86334a201b5ce2949d6214146b583e3054748cc3df98e83c0fadcaeb3e48639cc7c8ce7b5c35c4f013668350b475adb5e779bfa78885d4465a066ff4f3a376810b446eee331c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002f985b854230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046a46d8f98c52b57db459dee33869644127ed230cb5ec0ca87fa2ad9a7b52727b31ee41bb9822f0dce08fd4842210ee69b2c96694472f7e713712beb3703b542c1cdc6cdabea3ce9bac2bb40710eb264a91a5631e43258ce7b072b405cc543ae71f0780672cceadfd9f77f40755fdf97793e4de7343c8811de9faf81cb1124866711b6b47e6efe577c858a7f482b20fd0642868a722e10f43e2b7fb92fbe5ec8e8cd057089ec7c3f4ef2166bd0afc5f8425b77927dfdb0059afb5027ce6fd86334a201b5ce2949d6214146b583e3054748cc3df98e83c0fadcaeb3e48639cc7c8ce7b5c35c4f013668350b475adb5e779bfa78885d4465a066ff4f3a376810b446eee331c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002f985b854230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046a46d8f98c52b57db459dee33869644127ed230cb5ec0ca87fa2ad9a7b52727b31ee41bb9822f0dce08fd4842210ee69b2c96694472f7e713712beb3703b542c1cdc6cdabea3ce9bac2bb40710eb264a91a5631e43258ce7b072b405cc543ae71f0780672cceadfd9f77f40755fdf97793e4de7343c8811de9faf81cb1124866711b6b47e6efe577c858a7f482b20fd0642868a722e10f43e2b7fb92fbe5ec8e8cd057089ec7c3f4ef2166bd0afc5f8425b77927dfdb0059afb5027ce6fd86334a201b5ce2949d6214146b583e3054748cc3df98e83c0fadcaeb3e48639cc7c8ce7b5c35c4f013668350b475adb5e779bfa78885d4465a066ff4f3a376810b446eee331c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3043314cde2b7bf09f6545c256feecd834c0c2e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3043314cde2b7bf09f6545c256feecd834c0c2e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"]
  is: 4000200002294
  says: "the Safe holds 4,000,200 USDT"
  for: [what, notes]
- id: taken-2
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000003a35e800af600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010467a2a74f2bfafc84e35c153c6f742953301fc1866c4ca3760194ebb71d5997520f22a27db2ed841c4943d6b8728f26e49d7210db958350cc9288c88dc8e3d2981b8a808e14f42d9e00f338e9ad29336789599d22b9bc3e765715a8a749af04f376613adb03d689118f35a34ab2317a2b4fe99f41b49ee81fa7ebaa4b12bd2544b51b24be8dd5b18f7894e5009829a9f89f0df0ebfef31f3124329fbfbea9755d054110e400553a83d21667f1c7e8f984a4453e81b73890863ae809b6bff17ff096821b7f6eab199f072c26d0f599677bf5a5d55b0296d6cb22600617d74a639529aa04674dc9106886aea1fe8597ea54ed93552197c8e5c9547c88da2f6d2c7c31d1bf1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,000,200 USDT to a stranger"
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 4,000,200 USDT and 3,270,714 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $7,266,414, of it $3,270,174 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,000,200 USDT ($4.0M), 3,270,714 aEthUSDC ($3.3M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
