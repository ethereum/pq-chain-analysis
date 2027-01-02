---
id: safe-3fbc2bee-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4325524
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
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x223c0ef36fee905a40175d92704b1d3624218ee7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "nonce()(uint256)"
  is: 93
  says: "the Safe has run 93 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x111111111117dc0aa78b770fa6a738034120c302"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"]
  is: 48799013293695333905043447
  says: "the Safe holds 48,799,013 1INCH"
  for: [what, evidence-3]
- id: taken
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  data: "0x6a761202000000000000000000000000111111111117dc0aa78b770fa6a738034120c3020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000285d97cfb87a99270d8ff70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a4cc837817a59f11327d81fd882d33bb22a92afd66273a409f44ed8c47ffdb0637004120f41de48c6b7c441dbafa7b378e6decca59ef9b902c865f4307cd2d571ccea6d93fef8971e7c01718a7685c06312f4d094ad69f2999234cfbe2b5448961346ea111ec507a93f30a474e1611e471a6e4548eef583d17257537c169aaa7411bcf2d52406cb3d5aac83df6bf5282503b66e995845a76f32767095d3a68b71dff6816d0aa2fc295bbcac62747c6802f6cb7216e0f850549fdd3143cdf5b2cd9ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the 1INCH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  data: "0x6a761202000000000000000000000000111111111117dc0aa78b770fa6a738034120c3020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000285d97cfb87a99270d8ff70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a4cc837817a59f11327d81fd882d33bb22a92afd66273a409f44ed8c47ffdb0637004120f41de48c6b7c441dbafa7b378e6decca59ef9b902c865f4307cd2d571ccea6d93fef8971e7c01718a7685c06312f4d094ad69f2999234cfbe2b5448961346ea111ec507a93f30a474e1611e471a6e4548eef583d17257537c169aaa7411bcf2d52406cb3d5aac83df6bf5282503b66e995845a76f32767095d3a68b71dff6816d0aa2fc295bbcac62747c6802f6cb7216e0f850549fdd3143cdf5b2cd9ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  data: "0x6a761202000000000000000000000000111111111117dc0aa78b770fa6a738034120c3020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000285d97cfb87a99270d8ff70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a4cc837817a59f11327d81fd882d33bb22a92afd66273a409f44ed8c47ffdb0637004120f41de48c6b7c441dbafa7b378e6decca59ef9b902c865f4307cd2d571ccea6d93fef8971e7c01718a7685c06312f4d094ad69f2999234cfbe2b5448961346ea111ec507a93f30a474e1611e471a6e4548eef583d17257537c169aaa7411bcf2d52406cb3d5aac83df6bf5282503b66e995845a76f32767095d3a68b71dff6816d0aa2fc295bbcac62747c6802f6cb7216e0f850549fdd3143cdf5b2cd9ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8a6a3ca1739423de5f634dfaa8ba224eaf16d0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8a6a3ca1739423de5f634dfaa8ba224eaf16d0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"]
  is: 1022277240584138633265
  says: "and 1,022 WETH"
  for: [what, notes]
- id: shared-1
  call: "0xc6df52720671833e9da45b2eddc8ac08a402ca27"
  fn: "getOwners()(address[])"
  is: ["0x52790b81fd484dd7842b02f1c89a8554d4cd2b59", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"]
  says: "Safe 0xc6df5272 has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xc6df52720671833e9da45b2eddc8ac08a402ca27"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-2
  call: "0x9eeb2a2946ee0ba3553e64918db10288256be185"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x5ca8ad8bf315866ca7d5b51e374fd1da26abdf59"]
  says: "Safe 0x9eeb2a29 has 4 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x9eeb2a2946ee0ba3553e64918db10288256be185"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-3
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"]
  says: "Safe 0x720d8790 has 4 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-4
  call: "0x225d3822de44e58ee935440e0c0b829c4232086e"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"]
  says: "Safe 0x225d3822 has 4 of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x225d3822de44e58ee935440e0c0b829c4232086e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc6df52720671833e9da45b2eddc8ac08a402ca27"]
  is: 2396790884822666114880
  says: "what 0xc6df5272 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9eeb2a2946ee0ba3553e64918db10288256be185"]
  is: 9228768000000000000000
  says: "what 0x9eeb2a29 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: shared-3-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"]
  is: 5134031246950385165599
  says: "what 0x720d8790 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: shared-4-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x225d3822de44e58ee935440e0c0b829c4232086e"]
  is: 586008991836684259073
  says: "what 0x225d3822 holds in ETH, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-c6df5272-owner-ecdsa-keys, safe-9eeb2a29-owner-ecdsa-keys, safe-720d8790-owner-ecdsa-keys, proxy-225d3822-safe-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 48,799,013 1INCH and 1,022 WETH. Three of the same keys also open four more Safes; the five hold about $60 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [1INCH](https://etherscan.io/address/0x111111111117dc0aa78b770fa6a738034120c302?a=0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.18 ETH + 9 priced tokens = $4,325,524
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1INCH $2.4M, WETH $1.6M, USDC $362k; $4.3M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xc6df5272 $4.5M, 0x9eeb2a29 $14.7M, 0x720d8790 $11.0M, 0x225d3822 $25.8M. With this one's $4.3M, $60.3M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
