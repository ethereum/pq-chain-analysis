---
id: safe-9b4587e7-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b4587e725785b115a1ef9e26874046ea84e68f2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 491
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  fn: "getOwners()(address[])"
  is: ["0xe95d4a0e76879ebcb9894e955c892403eac86021", "0xcd28b92f78ee1f3e5ac3e5063b6a9963d33c261b", "0x791d9e9275c76f3e100dbcd6d47e9aa6296eb539", "0xe5f4cd68172f8c49e31f19e2ed2feca6184aa47d", "0x7df38874e14e2e8fd237b63ee9b66e4c5226b486"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe95d4a0e76879ebcb9894e955c892403eac86021"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcd28b92f78ee1f3e5ac3e5063b6a9963d33c261b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x791d9e9275c76f3e100dbcd6d47e9aa6296eb539"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe5f4cd68172f8c49e31f19e2ed2feca6184aa47d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7df38874e14e2e8fd237b63ee9b66e4c5226b486"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  fn: "nonce()(uint256)"
  is: 33
  says: "the Safe has run 33 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9b4587e725785b115a1ef9e26874046ea84e68f2"]
  is: 2005223444
  says: "the Safe holds 20.05 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000003bc2a40a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a36d66e55bcad4d271963139d6e23126f58c97b94bc97b8b9481f6d94d22158553d87cd5b066dabd10717dc2da235edbb08f1abe94055aec9ad41e8b9c6f628d1ccd932be2674ab2102dc88205666d8e2c5e529111a692de21b768ae028fa48f4b59e5b7bbf82a4c44b4384f075586334d2112afd7161b5ce7699c52cca59e04301c5548c8cef2f761019f28d96c3d72c975955768f11a5edaf6dc6afc60a14755f70b62617d5cd63597f4f7814bb6210b3274101e0ddd618b2f28cf60911ad0a5bd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9b4587e725785b115a1ef9e26874046ea84e68f2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 10.03 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000003bc2a40a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a36d66e55bcad4d271963139d6e23126f58c97b94bc97b8b9481f6d94d22158553d87cd5b066dabd10717dc2da235edbb08f1abe94055aec9ad41e8b9c6f628d1ccd932be2674ab2102dc88205666d8e2c5e529111a692de21b768ae028fa48f4b59e5b7bbf82a4c44b4384f075586334d2112afd7161b5ce7699c52cca59e04301c5548c8cef2f761019f28d96c3d72c975955768f11a5edaf6dc6afc60a14755f70b62617d5cd63597f4f7814bb6210b3274101e0ddd618b2f28cf60911ad0a5bd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000003bc2a40a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a36d66e55bcad4d271963139d6e23126f58c97b94bc97b8b9481f6d94d22158553d87cd5b066dabd10717dc2da235edbb08f1abe94055aec9ad41e8b9c6f628d1ccd932be2674ab2102dc88205666d8e2c5e529111a692de21b768ae028fa48f4b59e5b7bbf82a4c44b4384f075586334d2112afd7161b5ce7699c52cca59e04301c5548c8cef2f761019f28d96c3d72c975955768f11a5edaf6dc6afc60a14755f70b62617d5cd63597f4f7814bb6210b3274101e0ddd618b2f28cf60911ad0a5bd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9b4587e725785b115a1ef9e26874046ea84e68f2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e95d4a0e76879ebcb9894e955c892403eac86021000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e95d4a0e76879ebcb9894e955c892403eac86021000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x9b4587e725785b115a1ef9e26874046ea84e68f2"]
  is: [210267604021133, 119157146047204, 48573321680453, 8335, 7977, 1470815103034154190]
  says: "Aave counts $2.1M of this Safe's deposits and $1.2M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007df38874e14e2e8fd237b63ee9b66e4c5226b486", "0x0000000000000000000000009b4587e725785b115a1ef9e26874046ea84e68f2"]
  from: 25664221
  to: 25664221
  min: 1
  has: "000000000000000000000000000000000000000000000024a05fdea4396cb444"
  says: "owner 0x7df38874 paid 676 aEthwstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007df38874e14e2e8fd237b63ee9b66e4c5226b486", "0x0000000000000000000000009b4587e725785b115a1ef9e26874046ea84e68f2"]
  from: 25664221
  to: 25664221
  min: 1
  has: "00000000000000000000000000000000000000000000000776339fb52475a388"
  says: "owner 0x7df38874 paid 138 aEthWETH into the Safe"
  for: [whose, notes]
- id: paid-by-other-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006fbf4db7d72b98ddedabd9b8ed6b8dc898bae675", "0x0000000000000000000000009b4587e725785b115a1ef9e26874046ea84e68f2"]
  from: 25688908
  to: 25688908
  min: 1
  has: "000000000000000000000000000000000000000000000000000000436bb0d425"
  says: "0x6fbf4db7 paid 289,570 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-other-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003d5dc8d8ef62348e8e2e1abe4aa6d1153b48f232", "0x0000000000000000000000009b4587e725785b115a1ef9e26874046ea84e68f2"]
  from: 26564801
  to: 26564801
  min: 1
  has: "00000000000000000000000000000000000000000000000000000017cb9f0f04"
  says: "0x3d5dc8d8 paid 102,200 USDT into the Safe"
  for: [whose, notes]
- id: holds-2
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9b4587e725785b115a1ef9e26874046ea84e68f2"]
  is: 477353398358696308686
  says: "the Safe holds 477 aEthwstETH"
  for: [what, notes]
- id: taken-2
  call: "0x9b4587e725785b115a1ef9e26874046ea84e68f2"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000cf04df9571bd057e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39c21996a5bb0c110394488078fbeb63309180ab14cf0cc94d4ef65e358f41c1c51867f7cb446af2e8f53187494a4583256a1414c85eb459ae9124b92e9d492ab1c7976856402ad7ec996651fe00d8f1c0f1767628539c5b7bf71e8f1c7b5c5dcb15b1dbeda0abc67541176e2f80347f38184fa28336cab14b69023ebc550890ed61bf19be40bccd2b8bc5e93279b3c7c3f0248cea9f317ebc2b2b70a69b84ebb331a53787f819c98cf4024f532beaebb1890b384409fadbaf5422c70d5de2cc43d951c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9b4587e725785b115a1ef9e26874046ea84e68f2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 239 aEthwstETH to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 Safe with five ECDSA owners; three test keys move 10.03 aEthcbBTC, refused with real owners and one key short; no module or guard; mixed whose backed by owner and non-owner transfers."
  claims: "0b44e4520846a610872789d0f18f01955ef6cd3f18dd6d08cd64e7497541fc56"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.4.1 proxy, 3-of-5 plain ECDSA owners, no modules or guard, 20.05 aEthcbBTC and 477 aEthwstETH held, $1.1M Aave debt; test keys move them."
  claims: "17de8c8f736a5a99576da55232a2a2523d216b68331729066342d1775d717744"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 20.05 aEthcbBTC and 477 aEthwstETH, less the $1.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9b4587e725785b115a1ef9e26874046ea84e68f2#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 10.03 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0x9b4587e725785b115a1ef9e26874046ea84e68f2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9b4587e725785b115a1ef9e26874046ea84e68f2: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.32 ETH + 0 priced tokens = $491
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 20.05 aEthcbBTC ($1.0M), 477 aEthwstETH ($0.9M), 107 aEthWETH ($0.2M), 673 aEthAAVE ($61k). It owes $1.1M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $2.1M of deposits against $1.2M of debt, so $0.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: part is the owners' own, part isn't shown to be. Owner 0x7df38874 paid in 676 aEthwstETH and 138 aEthWETH (checks paid-by-owner). But 0x6fbf4db7 paid in 289,570 USDT and 0x3d5dc8d8 paid in 102,200 USDT (checks paid-by-other), and neither is an owner. Whose that money is was not established.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` corrected from `operator` to `mixed`: accounts that are no owner paid in more than 1% (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
