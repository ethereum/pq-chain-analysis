---
id: safe-e56ba712-owner-ecdsa-keys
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
  address: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4286028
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
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  fn: "getOwners()(address[])"
  is: ["0xc7feea3c991f573a7ab3ce70fffb71a3a7291183", "0xa8dfcb883045465edad510c24b5e009604952e58", "0x24b9862760946502ad9f3b38de439d1baf2bbfea", "0x015d26b887357cb296618c2f766ba14a68d99266", "0x05a63861946aa4fac21b90daa39f9c53023439d3", "0xfe774a7aa2005d7b39f6179d407bcbd49d28658c", "0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4", "0xfce65cb62be3a503de55cbda7f7464b1c7b51e85"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc7feea3c991f573a7ab3ce70fffb71a3a7291183"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa8dfcb883045465edad510c24b5e009604952e58"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x24b9862760946502ad9f3b38de439d1baf2bbfea"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x015d26b887357cb296618c2f766ba14a68d99266"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x05a63861946aa4fac21b90daa39f9c53023439d3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfe774a7aa2005d7b39f6179d407bcbd49d28658c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xfce65cb62be3a503de55cbda7f7464b1c7b51e85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  fn: "nonce()(uint256)"
  is: 20
  says: "the Safe has run 20 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"]
  is: 1012300309016266126998794
  says: "the Safe holds 1,012,300 spDAI"
  for: [what, evidence-3]
- id: taken
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0x6a7612020000000000000000000000004dedf26112b3ec8ec46e7e31ea5e123490b05b8b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d65ce8e2e5645e013d0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047332e094ce47c418452768b72ab477a856d171f43c2b03ff87172eaa9cf3a801530cb182351c15d20482a15e2f0039c783e02fbbaba48422cb953ac873d0743a1c01afbba678aaa181ccc07a0890dce5f6ad5b887bda0b4a695ef5d784491a826a2f944ddaf5bb778aa33674aef8a713dfe7fafd25f0826430f9bc566b185cf7121c1d03693264053d7a18a2da32693850990c383692541f7672e887fb3fa9b8644b78bf3d806448ecc76afea7ea143ee96a5edbfac7059b4765d9b14ab2bf68ff851b36499ef6582d3fa9b62004f1589c16b847c3d068b28dba84b941a0f5314c90be0c16314ca35d04c127b35c7799ad9398e07f60ca4e8de8f60f6586ae6cdd34311c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the spDAI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0x6a7612020000000000000000000000004dedf26112b3ec8ec46e7e31ea5e123490b05b8b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d65ce8e2e5645e013d0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047332e094ce47c418452768b72ab477a856d171f43c2b03ff87172eaa9cf3a801530cb182351c15d20482a15e2f0039c783e02fbbaba48422cb953ac873d0743a1c01afbba678aaa181ccc07a0890dce5f6ad5b887bda0b4a695ef5d784491a826a2f944ddaf5bb778aa33674aef8a713dfe7fafd25f0826430f9bc566b185cf7121c1d03693264053d7a18a2da32693850990c383692541f7672e887fb3fa9b8644b78bf3d806448ecc76afea7ea143ee96a5edbfac7059b4765d9b14ab2bf68ff851b36499ef6582d3fa9b62004f1589c16b847c3d068b28dba84b941a0f5314c90be0c16314ca35d04c127b35c7799ad9398e07f60ca4e8de8f60f6586ae6cdd34311c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0x6a7612020000000000000000000000004dedf26112b3ec8ec46e7e31ea5e123490b05b8b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d65ce8e2e5645e013d0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047332e094ce47c418452768b72ab477a856d171f43c2b03ff87172eaa9cf3a801530cb182351c15d20482a15e2f0039c783e02fbbaba48422cb953ac873d0743a1c01afbba678aaa181ccc07a0890dce5f6ad5b887bda0b4a695ef5d784491a826a2f944ddaf5bb778aa33674aef8a713dfe7fafd25f0826430f9bc566b185cf7121c1d03693264053d7a18a2da32693850990c383692541f7672e887fb3fa9b8644b78bf3d806448ecc76afea7ea143ee96a5edbfac7059b4765d9b14ab2bf68ff851b36499ef6582d3fa9b62004f1589c16b847c3d068b28dba84b941a0f5314c90be0c16314ca35d04c127b35c7799ad9398e07f60ca4e8de8f60f6586ae6cdd34311c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c7feea3c991f573a7ab3ce70fffb71a3a7291183000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c7feea3c991f573a7ab3ce70fffb71a3a7291183000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"]
  is: 2784564087880579122307598
  says: "the Safe holds 2,784,564 DAI"
  for: [what, notes]
- id: taken-2
  call: "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000024da7858c828da18da20e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ab55dcf4c760c9764084ffbd2fe1cbea0089cf0c0703cb44ab2b85bca3f59b722b012a4c3898100cad4cad264b13f9da8de94a0028c08150473fa5952bac98381b72e33e171a4e40b50ee5effd9c43ca43b0a761a9c1d62046515a7dc5f778cc5b38efc84f958d277044eb0641bfaa1abe661e893056af3e9b5408dd7d95f225141ccfb6db88bc410b50c94f6b7d99ea398c38a4507cd8c5dd87aff8aab652e9d1c06665a23028c26d6cbe302244e586933ef76e378aebb390926567faf6142557c91b510081eb68616335e75ca10844a87bee6406a51df9e2121978bddc3d6b04bef72aa1b1d4793999f74046bbbef22096ede2dd8dbbb01e638b81638db271b309231c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,784,564 DAI to a stranger"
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,784,564 DAI and 1,012,300 spDAI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [spDAI](https://etherscan.io/address/0x4dedf26112b3ec8ec46e7e31ea5e123490b05b8b?a=0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xe56ba7128c2fa8ccb8733098ad7def4fd2974df6: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $4,286,028, of it $1,494,934 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,784,564 DAI ($2.8M), 1,012,300 spDAI ($1.0M), 461,704 spUSDC ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: one check named two owners where the Safe needs four (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
