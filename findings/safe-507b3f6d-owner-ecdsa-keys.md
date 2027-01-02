---
id: safe-507b3f6d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x507b3f6d4f85c451f7914006c647391a1afb96d6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 14351225
  whose: mixed
  basis: held
activity:
  txs_90d: 7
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  fn: "getOwners()(address[])"
  is: ["0xc1233286acdb6bed1a1c902d3ed01960aaf34e0d", "0xe2be74a8bbcc84da849d97a7cfc477142ad584ba", "0x69ea6e7a43ca2f76f2ce3d618d6241516ee5e93e", "0xeb8219b8e0f580b462dc10c0698bdb53f04512f3", "0x05bdfb8e9da07f761da0cf5bacd44bb734a4cd41", "0xb78af8abcdcfe57857fad49342a236c884710d11", "0xaf7cb287d3cf918debca3553f855eda635e9b9ac"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc1233286acdb6bed1a1c902d3ed01960aaf34e0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe2be74a8bbcc84da849d97a7cfc477142ad584ba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x69ea6e7a43ca2f76f2ce3d618d6241516ee5e93e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xeb8219b8e0f580b462dc10c0698bdb53f04512f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x05bdfb8e9da07f761da0cf5bacd44bb734a4cd41"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xb78af8abcdcfe57857fad49342a236c884710d11"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xaf7cb287d3cf918debca3553f855eda635e9b9ac"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  fn: "nonce()(uint256)"
  is: 168
  says: "the Safe has run 168 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa700b4eb416be35b2911fd5dee80678ff64ff6c9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x507b3f6d4f85c451f7914006c647391a1afb96d6"]
  is: 204441778452083122991110
  says: "the Safe holds 204,442 aEthAAVE"
  for: [what, evidence-3]
- id: taken
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0x6a761202000000000000000000000000a700b4eb416be35b2911fd5dee80678ff64ff6c90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000015a567cf699a29fcb8030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32d1297bd12b8ca1a42dd7fd75fc25e99d527372f137293e9c2767987cfb2d89c49c497694b209df218379ec051fa883d3c8808d0bc4f39d0b879425dbaa7834b1c53bd3e22846997bb31f1dc49dba0338bf649f0b376459e15d1c52664aae6b5fe0ed75896a876e61e6ddbc223dd16bfbdb1ec6bd68a66937811f3857dcf27da9a1c490d2763ae86aeafe919e99b9990d92116dc8848007fc9a07a379cded420d0322a5a0c7d91adfa6a1ceb61fda889cff0a8bd52410f6135116eeb2551e2c0ef081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x507b3f6d4f85c451f7914006c647391a1afb96d6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 102,221 of the aEthAAVE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0x6a761202000000000000000000000000a700b4eb416be35b2911fd5dee80678ff64ff6c90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000015a567cf699a29fcb8030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32d1297bd12b8ca1a42dd7fd75fc25e99d527372f137293e9c2767987cfb2d89c49c497694b209df218379ec051fa883d3c8808d0bc4f39d0b879425dbaa7834b1c53bd3e22846997bb31f1dc49dba0338bf649f0b376459e15d1c52664aae6b5fe0ed75896a876e61e6ddbc223dd16bfbdb1ec6bd68a66937811f3857dcf27da9a1c490d2763ae86aeafe919e99b9990d92116dc8848007fc9a07a379cded420d0322a5a0c7d91adfa6a1ceb61fda889cff0a8bd52410f6135116eeb2551e2c0ef081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0x6a761202000000000000000000000000a700b4eb416be35b2911fd5dee80678ff64ff6c90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000015a567cf699a29fcb8030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32d1297bd12b8ca1a42dd7fd75fc25e99d527372f137293e9c2767987cfb2d89c49c497694b209df218379ec051fa883d3c8808d0bc4f39d0b879425dbaa7834b1c53bd3e22846997bb31f1dc49dba0338bf649f0b376459e15d1c52664aae6b5fe0ed75896a876e61e6ddbc223dd16bfbdb1ec6bd68a66937811f3857dcf27da9a1c490d2763ae86aeafe919e99b9990d92116dc8848007fc9a07a379cded420d0322a5a0c7d91adfa6a1ceb61fda889cff0a8bd52410f6135116eeb2551e2c0ef081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x507b3f6d4f85c451f7914006c647391a1afb96d6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c1233286acdb6bed1a1c902d3ed01960aaf34e0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c1233286acdb6bed1a1c902d3ed01960aaf34e0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x507b3f6d4f85c451f7914006c647391a1afb96d6"]
  is: 57500715946823008874742
  says: "the Safe holds 57,501 stkAAVE"
  for: [what, notes]
- id: taken-2
  call: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000c2d1ebc15c9207370f60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bb356fc200170222efd7224913f75f97bc4f1ef1e1a2b893728acce9087fb6003fde068548e4fb6503267736816f8e94b075d1ddec4419c444cb0a333b24213b1c9cb3214235d74ef6367625f769c80b15839b709306da68962a60eb1eade2f25232fcbee3bf10484ef198ed0982b9c9a2166b60e0d283e453c638b657866dd5801cc269adaefc3d6c32f7c618484b5387398b2b479d3de1960d4a484f43bd85f75d291c392e48854a4dce71a9b0708405a7d0c9894d660aed580bb218b9779ae1711c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x507b3f6d4f85c451f7914006c647391a1afb96d6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 57,501 stkAAVE to a stranger"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x507b3f6d4f85c451f7914006c647391a1afb96d6"]
  is: [1864339148400398, 439707848369915, 846686164026359, 7600, 6900, 3222361752324926737]
  says: "Aave counts $18.6M of this Safe's deposits and $4.4M of its debt"
  for: [what, justification, notes]
- id: paid-by-1
  tx: "0x304734f2c24c9fa1c4ecd397857fc639cc11ed2ef7e1d99cf865f488ef7e6791"
  to: "0x507b3f6d4f85c451f7914006c647391a1afb96d6"
  ok: true
  says: "owner 0xc1233286 sent 5,110 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: paid-by-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c1233286acdb6bed1a1c902d3ed01960aaf34e0d", "0x000000000000000000000000507b3f6d4f85c451f7914006c647391a1afb96d6"]
  from: 23563658
  to: 23563658
  min: 1
  has: "000000000000000000000000000000000000000000000000000005cc4b9c4600"
  says: "owner 0xc1233286 paid 6,375,000 USDC into the Safe"
  for: [whose, notes]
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
  claims: "67f03c3ebe02407cc9d94198a8e15bcc07cdc0062c2d6383881cd0b676a65060"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-7 Safe 1.4.1, seven plain ECDSA owners; three test keys move aEthAAVE; no modules or guard; swapOwner is a self-call; Aave counts $4.4M debt matching the front; mixed whose reading in Checks ($63.0M in and $36.2M out by owners against $67.4M others), owner payments checked; project emptied."
  claims: "5caada225f5951361a9e090126bd08e35485da200f463b4d210230ff031c1789"
- who: "skylenet:T-01a2d47c-40ff-7619-aa03-ffc3249fc7a6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $14,351,225 matches the tool and an independent read at block 26,738,500: 204,442 aEthAAVE ($18,619,269) less $4,397,078 Aave v3 debt; every check re-ran ok."
  claims: "a1050994bd1726b62ff2b1bde8a6a17ab179bc7cd6850c4f3050ec3499fe2f75"
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 204,442 aEthAAVE and 57,501 stkAAVE, less the $4.4M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x507b3f6d4f85c451f7914006c647391a1afb96d6#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 102,221 [aEthAAVE](https://etherscan.io/address/0xa700b4eb416be35b2911fd5dee80678ff64ff6c9?a=0x507b3f6d4f85c451f7914006c647391a1afb96d6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x507b3f6d4f85c451f7914006c647391a1afb96d6: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 7 priced tokens = $14,351,225, of it $14,222,191 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 204,442 aEthAAVE ($18.6M), 57,501 stkAAVE ($5.3M), 1,613 WETH in Aave v4 ($2.5M), 1,115 AAVE ($0.1M). It owes $4.4M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $63.0M and took out $36.2M. Others left $67.4M: 0x308861a4 $26.5M, 0xe466d6cf $19.1M and 0xe4581af1 $10.9M the most. So part is the owners' own and part isn't shown to be.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, now with a reading of who paid in (#6921).
- 2026-12-31: `project` emptied: Safe wrote the code and doesn't hold these keys (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
