---
id: safe-db6e9e73-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb6e9e7390e9acc34619e56efa48ade01cff6f12#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1044679
  whose:
  basis: held
activity:
  txs_90d: 13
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  fn: "getOwners()(address[])"
  is: ["0xc81ba3e8cdcd66e12d74f3432b51c8dce3050290", "0x723f375d4d726d5d5ef1691c38a9184b5eae1666", "0xedbf07188b43510afa94b668d7c5385683c24282", "0xf01cc1ca141054f68023038f85c4d38d5e28d5c3", "0xe3eff7331db8c00591e341078dc3f51223e5c4e1"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc81ba3e8cdcd66e12d74f3432b51c8dce3050290"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x723f375d4d726d5d5ef1691c38a9184b5eae1666"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xedbf07188b43510afa94b668d7c5385683c24282"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf01cc1ca141054f68023038f85c4d38d5e28d5c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe3eff7331db8c00591e341078dc3f51223e5c4e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  fn: "nonce()(uint256)"
  is: 1850
  says: "the Safe has run 1,850 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xc3c2b18940474c10bdb718ee04da22032fd9e8b6"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xc3c2b18940474c10bdb718ee04da22032fd9e8b6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe6c41b82dc275b2762bb1dcbabb2ef12da79a895"], "0x0000000000000000000000000000000000000001"]
  says: "one account may act through it"
  for: [what, action, notes]
- id: role-member-is
  code: "0xe6c41b82dc275b2762bb1dcbabb2ef12da79a895"
  is: empty
  says: "0xe6c41b82 has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0xc3c2b18940474c10bdb718ee04da22032fd9e8b6"
  file: Roles.sol
  line: 327
  has: "Permissions.check("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xc3c2b18940474c10bdb718ee04da22032fd9e8b6"
  fn: "owner()(address)"
  is: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c3c2b18940474c10bdb718ee04da22032fd9e8b6"
  from: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x19ebd191f7a24ece672ba13a302212b5ef7f35cb"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"]
  is: 1358574537472761134918592
  says: "the Safe holds 1,358,575 yUSD"
  for: [what, evidence-3]
- id: taken
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0x6a76120200000000000000000000000019ebd191f7a24ece672ba13a302212b5ef7f35cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000011fb07926f31532dd2bc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34721adc059310a3829fc02dcc33710d23849eae623766809443af61f54070723010ae33eb10e4cc571aab2738761b400f0842ee60cf49249995cd5d2caae843e1c0629918700c2f269fd2c524b52a74aa3812839bcd3d07679d7a9c00d2b77e5970fb5f4b5a14e7cf3173510ba7ec2ac63bdae8ef7277703856cf2e5779e4276561c656b90ffd93f2c4f389a029cc7d464352fdcb8f52edc9ddde440aff0167f95ac5d1ce70f7404e3d7cd60bf299557a210e6e13082df541ba1739c4f0c7386b13a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the yUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0x6a76120200000000000000000000000019ebd191f7a24ece672ba13a302212b5ef7f35cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000011fb07926f31532dd2bc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34721adc059310a3829fc02dcc33710d23849eae623766809443af61f54070723010ae33eb10e4cc571aab2738761b400f0842ee60cf49249995cd5d2caae843e1c0629918700c2f269fd2c524b52a74aa3812839bcd3d07679d7a9c00d2b77e5970fb5f4b5a14e7cf3173510ba7ec2ac63bdae8ef7277703856cf2e5779e4276561c656b90ffd93f2c4f389a029cc7d464352fdcb8f52edc9ddde440aff0167f95ac5d1ce70f7404e3d7cd60bf299557a210e6e13082df541ba1739c4f0c7386b13a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0x6a76120200000000000000000000000019ebd191f7a24ece672ba13a302212b5ef7f35cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000011fb07926f31532dd2bc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34721adc059310a3829fc02dcc33710d23849eae623766809443af61f54070723010ae33eb10e4cc571aab2738761b400f0842ee60cf49249995cd5d2caae843e1c0629918700c2f269fd2c524b52a74aa3812839bcd3d07679d7a9c00d2b77e5970fb5f4b5a14e7cf3173510ba7ec2ac63bdae8ef7277703856cf2e5779e4276561c656b90ffd93f2c4f389a029cc7d464352fdcb8f52edc9ddde440aff0167f95ac5d1ce70f7404e3d7cd60bf299557a210e6e13082df541ba1739c4f0c7386b13a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c81ba3e8cdcd66e12d74f3432b51c8dce3050290000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c81ba3e8cdcd66e12d74f3432b51c8dce3050290000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"]
  is: 1032096369066154757968724
  says: "the Safe holds 1,032,096 USDS"
  for: [what, notes]
- id: taken-2
  call: "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000da8e0e6838be9777d3540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3886662bb710a7f0f60858885243fae609aea13614863d3ab974d1aed6effc5e9263bd276354b1ce086bf3a747f346603c0182b0cbd625f6439840cd291b3ecd01b3229543b30eb11f96a699354c6b4d43b39a86264ebf4fcca2e60b551ad3c03195f4cb4721225f0bf88a5b2567d1376e2e4a6c3181275ec83605f3ca7e613f0f61c155858b7e1d975a853d5484580297dd83806d3fd1eaca7306d2456a43b33cbc13b8ae347c2fe99b59ecc13bfb4c6f69fc712eb5f04a01cbc58bd805284957f861b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb6e9e7390e9acc34619e56efa48ade01cff6f12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,032,096 USDS to a stranger"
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
  claims: "66f9f356e1aec2e94908bcccd54b9a6939481792ff9075c62d33dac3bf590de5"
related: []
---

## What happens

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,358,575 yUSD and 1,032,096 USDS. One more key can alone act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdb6e9e7390e9acc34619e56efa48ade01cff6f12#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [yUSD](https://etherscan.io/address/0x19ebd191f7a24ece672ba13a302212b5ef7f35cb?a=0xdb6e9e7390e9acc34619e56efa48ade01cff6f12) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdb6e9e7390e9acc34619e56efa48ade01cff6f12: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 1.68 ETH + 7 priced tokens = $1,044,679
- Roles module 0xc3c2b189: one more key can alone make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,358,575 yUSD ($1.4M), 1,032,096 USDS ($1.0M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $1.0M and took out $2.5M. Others left far more, 0x12227dfe the most with $29.4M. 0xe6c41b82, the key in the roles module, moves the Safe's own money and paid in under $1k. The owners' net is negative: they took out $1.5M more than they paid in. So the rest isn't shown to be theirs.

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
- 2026-12-31: the notes say that the owners' net is negative (#6964).
