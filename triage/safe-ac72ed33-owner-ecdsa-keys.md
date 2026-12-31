---
id: safe-ac72ed33-owner-ecdsa-keys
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
  address: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac72ed3390cfb7bf0f101262648a6afc2bef99c1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 25263167
  whose: operator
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
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "getOwners()(address[])"
  is: ["0x1cb416b7e8352878fd23ab3d40147fb58af98104", "0x97d0ce5cab584dd42ba61952a0ff9740454c3a6c", "0x76c3618dee0cac520ee41e67e3e0055abd943e38", "0x168ae36b4386cea14475faa41498a0ea63c67dd7", "0xd28c567f1b52119b32a3af6066c36149c2f86d12"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1cb416b7e8352878fd23ab3d40147fb58af98104"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x97d0ce5cab584dd42ba61952a0ff9740454c3a6c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x76c3618dee0cac520ee41e67e3e0055abd943e38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x168ae36b4386cea14475faa41498a0ea63c67dd7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd28c567f1b52119b32a3af6066c36149c2f86d12"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"]
  is: 16520374157869602572333
  says: "the Safe holds 16,520 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000037f923f3fe388b4082d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3de9e901498e273d603ca1ab888e1f2d2c167e212da9215877dabb07235b1079f20165d20cf62c63c0a17c7e07e5274a7634efe65215b377875f7156bb0508a841b91080d45a9ad29786c606913cf9aaccce57b64fbc0e0fff289b89c1699f9911f74bf2502306dc3d879f89425cccd7f3148140e55710b1218573ac585c22aa6691ba008b4c35a7413ae36bb88f01411291b97ac06ae8e69e0ebda43beaafc184058371702a1f89dd9f9c2a28740495c8ebf163ce6925e2f471ec77319e48856ed3c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000037f923f3fe388b4082d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3de9e901498e273d603ca1ab888e1f2d2c167e212da9215877dabb07235b1079f20165d20cf62c63c0a17c7e07e5274a7634efe65215b377875f7156bb0508a841b91080d45a9ad29786c606913cf9aaccce57b64fbc0e0fff289b89c1699f9911f74bf2502306dc3d879f89425cccd7f3148140e55710b1218573ac585c22aa6691ba008b4c35a7413ae36bb88f01411291b97ac06ae8e69e0ebda43beaafc184058371702a1f89dd9f9c2a28740495c8ebf163ce6925e2f471ec77319e48856ed3c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000037f923f3fe388b4082d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3de9e901498e273d603ca1ab888e1f2d2c167e212da9215877dabb07235b1079f20165d20cf62c63c0a17c7e07e5274a7634efe65215b377875f7156bb0508a841b91080d45a9ad29786c606913cf9aaccce57b64fbc0e0fff289b89c1699f9911f74bf2502306dc3d879f89425cccd7f3148140e55710b1218573ac585c22aa6691ba008b4c35a7413ae36bb88f01411291b97ac06ae8e69e0ebda43beaafc184058371702a1f89dd9f9c2a28740495c8ebf163ce6925e2f471ec77319e48856ed3c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001cb416b7e8352878fd23ab3d40147fb58af98104000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001cb416b7e8352878fd23ab3d40147fb58af98104000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000168ae36b4386cea14475faa41498a0ea63c67dd7"]
  from: 23444849
  to: 23444849
  min: 1
  has: "0000000000000000000000000000000000000000000000a2a15d09519be00000"
  says: "owner 0x168ae36b paid 3,000 ETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000168ae36b4386cea14475faa41498a0ea63c67dd7"]
  from: 23444910
  to: 23444910
  min: 1
  has: "0000000000000000000000000000000000000000000001d88192f797dbc40000"
  says: "owner 0x168ae36b paid 8,716 ETH into the Safe"
  for: [whose, notes]
- id: paid-by-safe
  logs: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000db28b7788973920f4ad6caf04f79571a758cce82"]
  from: 23522241
  to: 23522241
  min: 1
  has: "0000000000000000000000000000000000000000000000e3aeb5737240a00000"
  says: "the Safe 0xdb28b778 paid 4,200 ETH into this one"
  for: [whose, notes]
- id: payer-owners-then
  call: "0xdb28b7788973920f4ad6caf04f79571a758cce82"
  fn: "getOwners()(address[])"
  is: ["0x1cb416b7e8352878fd23ab3d40147fb58af98104", "0x97d0ce5cab584dd42ba61952a0ff9740454c3a6c", "0x76c3618dee0cac520ee41e67e3e0055abd943e38", "0x168ae36b4386cea14475faa41498a0ea63c67dd7", "0xd28c567f1b52119b32a3af6066c36149c2f86d12"]
  at: 23522241
  says: "the paying Safe 0xdb28b778 had these five owners when that payment was made"
  for: [whose, notes]
- id: payer-threshold-then
  call: "0xdb28b7788973920f4ad6caf04f79571a758cce82"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 23522241
  says: "the paying Safe 0xdb28b778 needed three of them then"
  for: [whose, notes]
- id: own-owners-then
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "getOwners()(address[])"
  is: ["0x1cb416b7e8352878fd23ab3d40147fb58af98104", "0x97d0ce5cab584dd42ba61952a0ff9740454c3a6c", "0x76c3618dee0cac520ee41e67e3e0055abd943e38", "0x168ae36b4386cea14475faa41498a0ea63c67dd7", "0xd28c567f1b52119b32a3af6066c36149c2f86d12"]
  at: 23522241
  says: "this Safe had these five owners when that payment was made"
  for: [whose, notes]
- id: own-threshold-then
  call: "0xac72ed3390cfb7bf0f101262648a6afc2bef99c1"
  fn: "getThreshold()(uint256)"
  is: 3
  at: 23522241
  says: "this Safe needed three of them then"
  for: [whose, notes]
- id: payer-paid-by-owner-1
  logs: "0xdb28b7788973920f4ad6caf04f79571a758cce82"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000d28c567f1b52119b32a3af6066c36149c2f86d12"]
  from: 23437933
  to: 23437933
  min: 1
  has: "0000000000000000000000000000000000000000000000a2a15d09519be00000"
  says: "owner 0xd28c567f paid 3,000 ETH into the paying Safe before that"
  for: [whose, notes]
- id: payer-paid-by-owner-2
  logs: "0xdb28b7788973920f4ad6caf04f79571a758cce82"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000d28c567f1b52119b32a3af6066c36149c2f86d12"]
  from: 23438007
  to: 23438007
  min: 1
  has: "0000000000000000000000000000000000000000000001c4da99344e75280000"
  says: "owner 0xd28c567f paid 8,354 ETH into the paying Safe before that"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 16,520 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xac72ed3390cfb7bf0f101262648a6afc2bef99c1#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xac72ed3390cfb7bf0f101262648a6afc2bef99c1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xac72ed3390cfb7bf0f101262648a6afc2bef99c1: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $25,263,167
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: stETH worth $25,263,166.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x168ae36b paid in $18.0M. The Safe 0xdb28b778 paid in $6.6M; at that block it had the same five owners and the same threshold of three (checks `payer-owners-then`, `payer-threshold-then`), so it is the owners' own account. All its money but about $9 came from owner 0xd28c567f. The owners took out nothing and nobody else paid in. Amounts are from Etherscan's full lists up to block 26,738,500, for ETH and the tokens of our price list. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: `whose` changed from mixed to operator: the one other payer is a Safe with the same owners and threshold, by the census's ruling on #6709.
