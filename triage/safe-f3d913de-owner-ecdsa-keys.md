---
id: safe-f3d913de-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can take the money of this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7544250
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
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  fn: "getOwners()(address[])"
  is: ["0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb", "0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x268fe83320f2aa82eb494b0c8490b0e3fd8e9f95", "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4", "0x1243994fa2751fe444265c6d23fbdce205d7e568"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbb1ac2f5916fa346820bac5df11a72c805cf6dcb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x4ee1bb0a1bf6e95e6fa0d8fba262048db1a35654"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x268fe83320f2aa82eb494b0c8490b0e3fd8e9f95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x80c8f7fd6416aae6a666b903f82bf4f8e97b35f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x1243994fa2751fe444265c6d23fbdce205d7e568"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  fn: "nonce()(uint256)"
  is: 866
  says: "the Safe has run 866 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"]
  is: 1001000003036303226610
  says: "the Safe holds 1,001 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b21d5339e3be53b79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104928bd1d3c2386a1a8110efe31cd7527c369373a6347f772852c58ac25c3fde0e3f5c4cd97d9845756d80eb0e8a52a4e950b09fb4b5d54f322141bf8dd50c06fc1c439c21075d2e5285e468ae1e35e8496bc4bb4d860f238e2a66b34beb558adf4c307faa5a0372b0fa92feb4758a65d64d661ab1bed2e8b88b06cdc8a64c3e9b8f1b4902d13a721c203bfb26273a9c606090a60dca213a6b8ad009604067818dce1f2b3a3e1acaa39819e4c939b265429cfb8381789c52b9c5d1aafbe98f317e8f371b84283c9030b08b7c43f06cdc182b96708c12005eb3162f0558ac6e809866ab7f7c161f28d94db514bfbc9427e061acec8580d6ffd3a34f74466b8bee59a042381c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send 501 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b21d5339e3be53b79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104928bd1d3c2386a1a8110efe31cd7527c369373a6347f772852c58ac25c3fde0e3f5c4cd97d9845756d80eb0e8a52a4e950b09fb4b5d54f322141bf8dd50c06fc1c439c21075d2e5285e468ae1e35e8496bc4bb4d860f238e2a66b34beb558adf4c307faa5a0372b0fa92feb4758a65d64d661ab1bed2e8b88b06cdc8a64c3e9b8f1b4902d13a721c203bfb26273a9c606090a60dca213a6b8ad009604067818dce1f2b3a3e1acaa39819e4c939b265429cfb8381789c52b9c5d1aafbe98f317e8f371b84283c9030b08b7c43f06cdc182b96708c12005eb3162f0558ac6e809866ab7f7c161f28d94db514bfbc9427e061acec8580d6ffd3a34f74466b8bee59a042381c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b21d5339e3be53b79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104928bd1d3c2386a1a8110efe31cd7527c369373a6347f772852c58ac25c3fde0e3f5c4cd97d9845756d80eb0e8a52a4e950b09fb4b5d54f322141bf8dd50c06fc1c439c21075d2e5285e468ae1e35e8496bc4bb4d860f238e2a66b34beb558adf4c307faa5a0372b0fa92feb4758a65d64d661ab1bed2e8b88b06cdc8a64c3e9b8f1b4902d13a721c203bfb26273a9c606090a60dca213a6b8ad009604067818dce1f2b3a3e1acaa39819e4c939b265429cfb8381789c52b9c5d1aafbe98f317e8f371b84283c9030b08b7c43f06cdc182b96708c12005eb3162f0558ac6e809866ab7f7c161f28d94db514bfbc9427e061acec8580d6ffd3a34f74466b8bee59a042381c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb1ac2f5916fa346820bac5df11a72c805cf6dcb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb1ac2f5916fa346820bac5df11a72c805cf6dcb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"]
  is: [192412250702727, 45181426177017, 106824251878137, 8200, 7900, 3492099717217316787]
  says: "Aave counts $1.9M of this Safe's deposits and $0.5M of its debt"
  for: [what, justification, notes]
- id: holds-1
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"]
  is: 2816032741602051822491
  says: "the Safe holds 2,816 wstETH"
  for: [what, notes]
- id: taken-2
  call: "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000098a84e0a8193ad139b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010419e9f1b784e9a9e7ca418ee4665a680f5dd68a079b1b46dd2a3d6558d50768885b3c79731440813cad7cd5ef101cfb6c6c80917b4ac7724eea95dc8a17aee2fd1cca6f2626f951f4b532c56255190c5b058a3868cdadbe6fe90a8f22813ece45770f5cb60f9ddfee12f19b513a3b8f0d04988b7775364bf6ed70d37bcd63e7ee381bcf014ace5cc46194d9745f21dc5dfe969b941120d7b32d428b1a6250a1553eda394dea14a6cfe695ffa95bb2b55897c1eae5ed5191d14d01818211a03900bd5a1cc17a8768955e92150dfd5a91f63e02a0fd3eb4c6a1bd6eaf024d5a3531b39edf492aed4ccf367e777d28a56ffdd597e33ec8ec36de117160c2eeab94b6549cce1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,816 wstETH to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x734eec7930bc84ec5732022b9eb949a81fb89abe"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4"]
  is: 624825095731759459525
  says: "the Safe holds 625 ETH0"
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take what it holds, above all 2,816 wstETH, 1,001 aEthwstETH and 625 ETH0, less the $0.5M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send 501 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xf3d913de4b23ddb9cfdfaf955bac5634cbae95f4: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 8.20 ETH + 3 priced tokens = $7,544,250, of it $1,466,657 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,816 wstETH ($5.4M), 1,001 aEthwstETH ($1.9M), 625 ETH0 ($1.0M), 416 WETH ($0.6M), 114,995 bUSD0 ($0.1M), Uniswap positions worth $0.1M ($0.1M). It owes $0.5M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $1.9M of deposits against $0.5M of debt, so $1.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
