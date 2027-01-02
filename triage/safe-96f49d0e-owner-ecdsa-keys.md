---
id: safe-96f49d0e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x96f49d0e9724dfd8780fa667ac37a993f005cb94#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5145557
  whose:
  basis: held
activity:
  txs_90d: 80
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
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  fn: "getOwners()(address[])"
  is: ["0xfe7f55df1f6c9a5932393f61a2a3b0fee67176eb", "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a", "0x947fd96e803d6ab91f9621547cedc5f7c2840688", "0x04c2fa4871ddfea6ce098679a1dacdb17fff2c9a"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfe7f55df1f6c9a5932393f61a2a3b0fee67176eb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x947fd96e803d6ab91f9621547cedc5f7c2840688"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x04c2fa4871ddfea6ce098679a1dacdb17fff2c9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  fn: "nonce()(uint256)"
  is: 699
  says: "the Safe has run 699 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x96f49d0e9724dfd8780fa667ac37a993f005cb94"]
  is: 21148017923229886772491
  says: "the Safe holds 21,148 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002636ec6b23a3b8082b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f628db02c88f23ad29e1cf9256b95f0e55a4b780a4738c8672ef78f603baf5ac41dbb38ee7263ff4c74e5ee22d3fe1a44039acaf1b8d995a2bb3ffb46e58bb861cf2a3846ed28c3479fcc14d997fae22b1f560da23cc3af1934acaca5d2913625564c3cc6abfa9186ea67c064cfae83fda8f4cb840dbbc25369d7933369177a4411c501bd84cd681db2eb15db2c84202ef617480509cebcc0fa0c3de88eeb98fcf7e6d6b6c291c1248fc3b67d643f41bb48e9010ed618acb429e54f38e3df20691361b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x96f49d0e9724dfd8780fa667ac37a993f005cb94":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 705 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002636ec6b23a3b8082b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f628db02c88f23ad29e1cf9256b95f0e55a4b780a4738c8672ef78f603baf5ac41dbb38ee7263ff4c74e5ee22d3fe1a44039acaf1b8d995a2bb3ffb46e58bb861cf2a3846ed28c3479fcc14d997fae22b1f560da23cc3af1934acaca5d2913625564c3cc6abfa9186ea67c064cfae83fda8f4cb840dbbc25369d7933369177a4411c501bd84cd681db2eb15db2c84202ef617480509cebcc0fa0c3de88eeb98fcf7e6d6b6c291c1248fc3b67d643f41bb48e9010ed618acb429e54f38e3df20691361b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002636ec6b23a3b8082b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f628db02c88f23ad29e1cf9256b95f0e55a4b780a4738c8672ef78f603baf5ac41dbb38ee7263ff4c74e5ee22d3fe1a44039acaf1b8d995a2bb3ffb46e58bb861cf2a3846ed28c3479fcc14d997fae22b1f560da23cc3af1934acaca5d2913625564c3cc6abfa9186ea67c064cfae83fda8f4cb840dbbc25369d7933369177a4411c501bd84cd681db2eb15db2c84202ef617480509cebcc0fa0c3de88eeb98fcf7e6d6b6c291c1248fc3b67d643f41bb48e9010ed618acb429e54f38e3df20691361b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x96f49d0e9724dfd8780fa667ac37a993f005cb94":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fe7f55df1f6c9a5932393f61a2a3b0fee67176eb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fe7f55df1f6c9a5932393f61a2a3b0fee67176eb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x96f49d0e9724dfd8780fa667ac37a993f005cb94"]
  is: 5920000000000347169238
  says: "the Safe holds 5,920 spwstETH"
  for: [what, notes]
- id: taken-2
  call: "0x96f49d0e9724dfd8780fa667ac37a993f005cb94"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000066b214cb09ea9f2980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d0f385c7f24dc21ada88e98c1982c489edd2bd20ea7b3d237a2a8091be22c39858c177ceb6a1e25c27eb71f9bf8fc0d789a594901ba1baa677da7582ded226381c60575350d8b884a6d767bad08b8f386cbb7a621f49e904536e00d1b1478ddeb711462a289ab073594bdf69609fbbe266cef0988a74ae8bbb9810599ff180fc7b1bc4a1cb72ee864ab7e50c7676e27406373f7f2852eed8d69fe25301c41568ae2863ef91093660a263d0ea095d4624853e56d6199f31a18390b7e1ecaf19b3ef8c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x96f49d0e9724dfd8780fa667ac37a993f005cb94":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 118 spwstETH to a stranger"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x96f49d0e9724dfd8780fa667ac37a993f005cb94"]
  is: [4065072645438510, 3640267134970196, 140250425287618, 9500, 9300, 1060861434060168887]
  says: "Aave counts $40.7M of this Safe's deposits and $36.4M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x96f49d0e9724dfd8780fa667ac37a993f005cb94"]
  is: [1137494965337430, 1032909789249855, 13585578860581, 9300, 9200, 1024165255062673426]
  says: "Spark counts $11.4M of this Safe's deposits and $10.3M of its debt"
  for: [what, justification, notes]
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
  claims: "297455a47304b4ccab4b893773a772a211db9041aa42ac1ebb18d3a77f0558a3"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 21,148 aEthwstETH and 5,920 spwstETH, less the $36.4M it owes Aave and $10.3M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x96f49d0e9724dfd8780fa667ac37a993f005cb94#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 705 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x96f49d0e9724dfd8780fa667ac37a993f005cb94) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $5,145,557, of it $5,145,556 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 21,148 aEthwstETH ($40.7M), 5,920 spwstETH ($11.4M). It owes $36.4M to Aave and $10.3M to Spark. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $21.4M and took out $80.6M. Of that, $8.2M had reached an owner within the week before, the most from 0xb42b010f. Others left $592.2M: 0x28c6c062 $93.1M, 0xee7ae85f $92.1M and 0x21a31ee1 $82.0M the most. The owners' net is negative: they took out $59.2M more than they paid in. So the rest isn't shown to be theirs.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: `project` emptied (#6921).
- 2026-12-31: the notes say that the owners' net is negative (#6964).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
