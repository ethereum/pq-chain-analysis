---
id: safe-9c6fa3b8-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 500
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  fn: "getOwners()(address[])"
  is: ["0xb329a48cbc093078dc96e938b1cdcb52f223475d", "0x01ab6de226ba53c2d16f64af5e57bdea6904e889", "0x6240e3d6c14e92d5b6490272a661e94d53c5fed5", "0x4f7dbf023d0997eefc18a60d6e34fdc5f63722a1", "0x67e0511582080ae7ad6dd3784913372b50ba6273"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb329a48cbc093078dc96e938b1cdcb52f223475d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x01ab6de226ba53c2d16f64af5e57bdea6904e889"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6240e3d6c14e92d5b6490272a661e94d53c5fed5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4f7dbf023d0997eefc18a60d6e34fdc5f63722a1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x67e0511582080ae7ad6dd3784913372b50ba6273"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"]
  is: 107549218331024638531249967
  says: "the Safe holds 107,549,218 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000058f66ecee4eeccead6a72f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d5d4f004244cb3e65991db617029a86fbd3a7b4c1cf3f0a80204c78d54e8d1322a7497c2e083f45235efefd3e96de2a931206a2aa74273251a437bb817312b891b75bf5170d5e9252977735eb379b35a16180c91e1d068edde0d524a124a2887ec46f7fa60b4cf316058385145a2189f5a86cb93fb81ead19d88072aae6fefdf881ce983c2b0977972d0a31f7771da759c3a0ef4b2f6d824b0b220e186ee25174f8218129c1b791df5c4f8019009a2fdfb5c91b4544f6d19b979fe1671a62f41b53f1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000058f66ecee4eeccead6a72f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d5d4f004244cb3e65991db617029a86fbd3a7b4c1cf3f0a80204c78d54e8d1322a7497c2e083f45235efefd3e96de2a931206a2aa74273251a437bb817312b891b75bf5170d5e9252977735eb379b35a16180c91e1d068edde0d524a124a2887ec46f7fa60b4cf316058385145a2189f5a86cb93fb81ead19d88072aae6fefdf881ce983c2b0977972d0a31f7771da759c3a0ef4b2f6d824b0b220e186ee25174f8218129c1b791df5c4f8019009a2fdfb5c91b4544f6d19b979fe1671a62f41b53f1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000058f66ecee4eeccead6a72f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d5d4f004244cb3e65991db617029a86fbd3a7b4c1cf3f0a80204c78d54e8d1322a7497c2e083f45235efefd3e96de2a931206a2aa74273251a437bb817312b891b75bf5170d5e9252977735eb379b35a16180c91e1d068edde0d524a124a2887ec46f7fa60b4cf316058385145a2189f5a86cb93fb81ead19d88072aae6fefdf881ce983c2b0977972d0a31f7771da759c3a0ef4b2f6d824b0b220e186ee25174f8218129c1b791df5c4f8019009a2fdfb5c91b4544f6d19b979fe1671a62f41b53f1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b329a48cbc093078dc96e938b1cdcb52f223475d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b329a48cbc093078dc96e938b1cdcb52f223475d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 107,549,218 USDY.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x9c6fa3b81ce92b7d82980d68ccce9d6e48fe4ac2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $500
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $120,455,125 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
