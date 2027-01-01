---
id: safe-725c2bed-owner-ecdsa-keys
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
  address: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 29127726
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
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  fn: "getOwners()(address[])"
  is: ["0x8ac97c3421587c0c2325a6c014635ef9be9246f3", "0xa3043314cde2b7bf09f6545c256feecd834c0c2e", "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f", "0x496a1152027bd4674db806b21ba67ae60418e750", "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95", "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a", "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf", "0x282b3839ca6b900620af2444d7dea7817d04b59e"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8ac97c3421587c0c2325a6c014635ef9be9246f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa3043314cde2b7bf09f6545c256feecd834c0c2e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x496a1152027bd4674db806b21ba67ae60418e750"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x282b3839ca6b900620af2444d7dea7817d04b59e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  fn: "nonce()(uint256)"
  is: 61
  says: "the Safe has run 61 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"]
  is: 29155728180000
  says: "the Safe holds 29,155,728 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001a8458d2432000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010452b72abca39836f65da3e45817fe6d177ccea02ae0390852294320c97d063c6f2257b4a0c2ad81697b731cc12cd88ca2b603733f175ab541dc0940fc01bf17dc1c76b532109182139abef85d2f389a57c2ed9e6573a72c810cfe56039f560b0e6d772edbd55fb28b84e80388edabb37d6d2d98469f4be3d6ac05cac3c75c6e875b1cf5c1ee1e18e68ea6b6ecd7e4198369b9a71b38e165f6cd4f1ecca3525c15ff1a353ade5579b600afb367142296f431e6e9af2545e2e515c78613eda87a09770f1c0fbfd668e341ba05a43c08a0721bf3a139c61bde8e41c049884a782c2a9680e11dd0c044047127326db45e886ebb32a811a3c604f05b72f169de15c042ae0fef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001a8458d2432000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010452b72abca39836f65da3e45817fe6d177ccea02ae0390852294320c97d063c6f2257b4a0c2ad81697b731cc12cd88ca2b603733f175ab541dc0940fc01bf17dc1c76b532109182139abef85d2f389a57c2ed9e6573a72c810cfe56039f560b0e6d772edbd55fb28b84e80388edabb37d6d2d98469f4be3d6ac05cac3c75c6e875b1cf5c1ee1e18e68ea6b6ecd7e4198369b9a71b38e165f6cd4f1ecca3525c15ff1a353ade5579b600afb367142296f431e6e9af2545e2e515c78613eda87a09770f1c0fbfd668e341ba05a43c08a0721bf3a139c61bde8e41c049884a782c2a9680e11dd0c044047127326db45e886ebb32a811a3c604f05b72f169de15c042ae0fef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001a8458d2432000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010452b72abca39836f65da3e45817fe6d177ccea02ae0390852294320c97d063c6f2257b4a0c2ad81697b731cc12cd88ca2b603733f175ab541dc0940fc01bf17dc1c76b532109182139abef85d2f389a57c2ed9e6573a72c810cfe56039f560b0e6d772edbd55fb28b84e80388edabb37d6d2d98469f4be3d6ac05cac3c75c6e875b1cf5c1ee1e18e68ea6b6ecd7e4198369b9a71b38e165f6cd4f1ecca3525c15ff1a353ade5579b600afb367142296f431e6e9af2545e2e515c78613eda87a09770f1c0fbfd668e341ba05a43c08a0721bf3a139c61bde8e41c049884a782c2a9680e11dd0c044047127326db45e886ebb32a811a3c604f05b72f169de15c042ae0fef1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ac97c3421587c0c2325a6c014635ef9be9246f3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ac97c3421587c0c2325a6c014635ef9be9246f3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "getOwners()(address[])"
  is: ["0xa3043314cde2b7bf09f6545c256feecd834c0c2e", "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95", "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a", "0x282b3839ca6b900620af2444d7dea7817d04b59e", "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf", "0x8ac97c3421587c0c2325a6c014635ef9be9246f3", "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f", "0x496a1152027bd4674db806b21ba67ae60418e750"]
  says: "Safe 0xcb560b76 has 8 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-2
  call: "0xe7a5d64930fec23cb04fd98eb1f15e94e9c011c5"
  fn: "getOwners()(address[])"
  is: ["0xa3043314cde2b7bf09f6545c256feecd834c0c2e", "0xf7eb436d8033285b86ec8c3c9e64cb34a5598d95", "0xe501aa3fe81fdfe40c4d0d3e357dcf953d1eeb1a", "0x282b3839ca6b900620af2444d7dea7817d04b59e", "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf", "0x8ac97c3421587c0c2325a6c014635ef9be9246f3", "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f", "0x496a1152027bd4674db806b21ba67ae60418e750"]
  says: "Safe 0xe7a5d649 has 8 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xe7a5d64930fec23cb04fd98eb1f15e94e9c011c5"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-3
  call: "0xe8288e668e5da525999234a0b9b1271793cab7ea"
  fn: "getOwners()(address[])"
  is: ["0xa3043314cde2b7bf09f6545c256feecd834c0c2e", "0x3405b00d2854b2f4886f215d617c951c1927ca0b", "0x4e8b0163711a7d70fbda339b582d0cca8fe967a8", "0xdc2da6bf750a1a915524c0e465b08b3329e0dcdf", "0x282b3839ca6b900620af2444d7dea7817d04b59e", "0x496a1152027bd4674db806b21ba67ae60418e750", "0x8ac97c3421587c0c2325a6c014635ef9be9246f3", "0x9311aef58cefdfe6bdd1a9dffd03d7267b67b25f"]
  says: "Safe 0xe8288e66 has 6 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xe8288e668e5da525999234a0b9b1271793cab7ea"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcb560b760b8b8421f10b9f5bde1e3b6b59ca9523"]
  is: 4000200002294
  says: "what 0xcb560b76 holds in USDT, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-cb560b76-owner-ecdsa-keys, safe-e7a5d649-owner-ecdsa-keys, safe-e8288e66-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 29,155,728 USDT. Four of the same keys also open three more Safes; the four hold about $33 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x725c2bedfe9185c24faf9965f5ec3f7677d6fcff: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.56 ETH + 3 priced tokens = $29,127,726
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $29,126,864, ETH worth $862.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xcb560b76 $4.0M, 0xe7a5d649 nothing, 0xe8288e66 nothing. With this one's $29.1M, $33.1M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $133.1M, the largest 0x0766710c with $68.1M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
