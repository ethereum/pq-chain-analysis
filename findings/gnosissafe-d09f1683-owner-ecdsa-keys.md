---
id: gnosissafe-d09f1683-owner-ecdsa-keys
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
  address: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd09f16830172e6073e8e5ee5053f35010f1c7d7a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 15892193
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  fn: "getOwners()(address[])"
  is: ["0x88882ae9fc8c4dda93a4d12b978aa703a316867c", "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8", "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66", "0xad8073a3dcdc2b14493983586499aba7f7a26380", "0xf4dfcd61c36fc3ac374e52206c43253e14c2ffe2"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x88882ae9fc8c4dda93a4d12b978aa703a316867c"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xad8073a3dcdc2b14493983586499aba7f7a26380"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf4dfcd61c36fc3ac374e52206c43253e14c2ffe2"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  fn: "nonce()(uint256)"
  is: 2529
  says: "the Safe has run 2,529 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb3973d459df38ae57797811f2a1fd061da1bc123"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"]
  is: 33838530938
  says: "the Safe holds 338 spcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000003f07780bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32500f6415f7f65a40bf2812e3e73486882260751fe20fa7f01c91e3100e7c767691aa5e1c9bb3b626676eef3495dc3043f7682cf803e0f0353b9829204a6abaf1baee78cd9a619ba33f291181ebf84530e11d029157b1590844544d359070037e36ef49732ca1b10472fb941546736f9a73f4b2dae424745368aadba8a2a04575d1bb6141bdf4382fe1a876cf77c3cef4167223b654660c5ae462be701fe4f26ec342b8dc5bdcdca2bfe51be7250078a7039f7c3c713dbac9a6599f58b83c8551f341b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 169 of the spcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000003f07780bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32500f6415f7f65a40bf2812e3e73486882260751fe20fa7f01c91e3100e7c767691aa5e1c9bb3b626676eef3495dc3043f7682cf803e0f0353b9829204a6abaf1baee78cd9a619ba33f291181ebf84530e11d029157b1590844544d359070037e36ef49732ca1b10472fb941546736f9a73f4b2dae424745368aadba8a2a04575d1bb6141bdf4382fe1a876cf77c3cef4167223b654660c5ae462be701fe4f26ec342b8dc5bdcdca2bfe51be7250078a7039f7c3c713dbac9a6599f58b83c8551f341b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000003f07780bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32500f6415f7f65a40bf2812e3e73486882260751fe20fa7f01c91e3100e7c767691aa5e1c9bb3b626676eef3495dc3043f7682cf803e0f0353b9829204a6abaf1baee78cd9a619ba33f291181ebf84530e11d029157b1590844544d359070037e36ef49732ca1b10472fb941546736f9a73f4b2dae424745368aadba8a2a04575d1bb6141bdf4382fe1a876cf77c3cef4167223b654660c5ae462be701fe4f26ec342b8dc5bdcdca2bfe51be7250078a7039f7c3c713dbac9a6599f58b83c8551f341b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088882ae9fc8c4dda93a4d12b978aa703a316867c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088882ae9fc8c4dda93a4d12b978aa703a316867c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"]
  is: [2150375087454048, 666497739178245, 1085842919588059, 8249, 8149, 2661441000276904839]
  says: "Spark counts $21.5M of this Safe's deposits and $6.7M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"]
  is: 2754440000000024086808
  says: "the Safe holds 2,754 spwstETH"
  for: [what, notes]
- id: taken-2
  call: "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000955188aa59f86389180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a70bf35adb572e9f5d8f4ad0e66c9171f9e210e2e7b7b126453c0034784e7daf295190da84c0290cca1413de34184f1c3852d69f680ae6a22d28e88648c2a55b1c09090353461a3a97469dbbbafff660c419e1daf366606ff99ed67b358fe28dd83aaf0a5a63e6d983fe746a15e49d7b2a8f9063e8eff75e99b74ac1e35bf2fbf41ce0174c1692910aa739d5701a74837602b03e727f66c8f32646f7a49e83f94ace7bd55ce6efd64f42891ae2d3c7f89fcd7ee83f7e1092693833136a9c161198be1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd09f16830172e6073e8e5ee5053f35010f1c7d7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,754 spwstETH to a stranger"
  for: [what, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/shares.tsv"
  says: "the owners' share of what this Safe holds now: 64.4%, 62.9% and 64.2%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, the forged-owner runs and the swap runs, all re-read; whose: mixed, read under the census's ruling of 17:10 on #6709 from the Safe's whole life: the payers it names include accounts that meet no limb, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "8ce5e7d845ab6700a5645a6cd7ac2afe7d7be3ca24e61bd12bd85840a5318314"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, the forged-owner runs and the swap runs, all re-read; whose: mixed, with the figures of the recount on #6709 that main now carries: the payers it names include accounts that meet no limb, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "d209ce726deab9ea34f4d1bc2433cd897e747ea2111adabb15c5b75811e1ab44"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: 3-of-5 plain ECDSA owners, no modules or guard, 338 spcbBTC and 2,754 spwstETH held, $6.7M Spark debt; test keys move them."
  claims: "55181140c72f27a903fd567a685095149e8a2fa0a6ec67e88cd6db2a29b58309"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mixed holds: held-today gives owners 64/63/64% of $22.5M, over 1% in all three; 0x011d1941 $60M and owners' $9.5M/$1.4M reproduce. Singleton 1.3.0, legacy selector, as the action says."
  claims: "113d8230e02dbefc05390635c0c42ed41e3f565d63beb584250b87d5764aa68a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches the row (0.6438/0.6289/0.6424 = 64.4, 62.9, 64.2%); untied 36-37% under all three, so mixed holds; other-accounts $125.3M equals 122.7+2.6; nothing else changed."
  claims: "af766f2fa0f840489d1d59f611626924865103e60713c232eae0c4bc10f28956"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $15,892,193 equals the tool's figure (verify --value, deposits net of debt); 338 spcbBTC and 2,754 spwstETH less $6.7M Spark debt is $14.8M; changed sentences match; nothing else changed."
  claims: "0ea6be943ce88d14bed7e24dc6f10bdb5cd61c9ddc1530b2315c4a52739a60c3"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 338 spcbBTC and 2,754 spwstETH, less the $6.7M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd09f16830172e6073e8e5ee5053f35010f1c7d7a#readProxyContract) needs three of its five owners; two of them carry an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send 169 [spcbBTC](https://etherscan.io/address/0xb3973d459df38ae57797811f2a1fd061da1bc123?a=0xd09f16830172e6073e8e5ee5053f35010f1c7d7a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.03 ETH + 8 priced tokens = $15,892,193, of it $14,925,021 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 338 spcbBTC ($16.2M), 2,754 spwstETH ($5.3M), 834,847 USDC ($0.8M), 85.37 WETH ($0.1M). It owes $6.7M to Spark. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Spark counts $21.5M of deposits against $6.7M of debt, so $14.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens. The owners' accounts paid in $9.5M and took out $1.4M. 0xf077da54 left $1.0M, and it was an owner before. Other accounts left $125.3M, the largest 0x011d1941 with $60.1M, and nothing shows whose that is. Of what it holds now, 64.4%, 62.9% and 64.2% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: #6656: confirmed again after the recount by a second reader (not the finder): owners and threshold, no module and no guard, every fact and check re-read at the block; whose read under the census's ruling of 17:10 on #6709, with nothing on the card or on chain against it; MEDIUM stands.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` kept: 0xbf94eed1 left out of the owners' side (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
