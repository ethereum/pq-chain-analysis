---
id: safe-488c053f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x488c053f07391dc78b12da7107eb22af77a255a1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1084303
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
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  fn: "getOwners()(address[])"
  is: ["0x487a0cd5b2e86fd74d59e17711520ec29bdb4bf1", "0x60a9709a59411ac1a234d53711b78bc63e56f603", "0xbb09c59defc6f34a6ea45565c8328290934a9abc", "0xcf7a448ba4db75bed1afaae0da2b80aad2e764fa", "0x7335ad567e05e2249d9a6765319b137a61bb05be", "0xee6ee63958a8f6ddc74d2a173c264a262e080335", "0x628df289701ca8ad0a334493e0ca4a3837ee4992"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x487a0cd5b2e86fd74d59e17711520ec29bdb4bf1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x60a9709a59411ac1a234d53711b78bc63e56f603"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbb09c59defc6f34a6ea45565c8328290934a9abc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcf7a448ba4db75bed1afaae0da2b80aad2e764fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7335ad567e05e2249d9a6765319b137a61bb05be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xee6ee63958a8f6ddc74d2a173c264a262e080335"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x628df289701ca8ad0a334493e0ca4a3837ee4992"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  fn: "nonce()(uint256)"
  is: 55
  says: "the Safe has run 55 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x488c053f07391dc78b12da7107eb22af77a255a1"]
  is: 11867265981735139918320
  says: "the Safe holds 11,867 AAVE"
  for: [what, evidence-3]
- id: taken
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000028353662eeb104dc1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3663316303fabf34b9194a21c1da238e2d640f0435cc8c46b5a6fd9ff8417c132741a571ba33c55c73acb8e041951f9104d5bb72ad2e69a25925793f910f037f01b912c86a43fbcc91ade0aed15824d25c843b68f1acce8e825cd13eaabf35ad37657df7e62f8c6a998d1bc15f8a448aa4e74ef130515484343f956b8b9579581e71c16c30e46a3bcb65eaeefbaa257962ea9fda4932d590288bc65dc169be903e33a515126f0e8c61a8bd6c0f7799c8d2a95fc3a6291a6e0b253f3b3b298079fe7431c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x488c053f07391dc78b12da7107eb22af77a255a1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the AAVE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000028353662eeb104dc1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3663316303fabf34b9194a21c1da238e2d640f0435cc8c46b5a6fd9ff8417c132741a571ba33c55c73acb8e041951f9104d5bb72ad2e69a25925793f910f037f01b912c86a43fbcc91ade0aed15824d25c843b68f1acce8e825cd13eaabf35ad37657df7e62f8c6a998d1bc15f8a448aa4e74ef130515484343f956b8b9579581e71c16c30e46a3bcb65eaeefbaa257962ea9fda4932d590288bc65dc169be903e33a515126f0e8c61a8bd6c0f7799c8d2a95fc3a6291a6e0b253f3b3b298079fe7431c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000028353662eeb104dc1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3663316303fabf34b9194a21c1da238e2d640f0435cc8c46b5a6fd9ff8417c132741a571ba33c55c73acb8e041951f9104d5bb72ad2e69a25925793f910f037f01b912c86a43fbcc91ade0aed15824d25c843b68f1acce8e825cd13eaabf35ad37657df7e62f8c6a998d1bc15f8a448aa4e74ef130515484343f956b8b9579581e71c16c30e46a3bcb65eaeefbaa257962ea9fda4932d590288bc65dc169be903e33a515126f0e8c61a8bd6c0f7799c8d2a95fc3a6291a6e0b253f3b3b298079fe7431c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x488c053f07391dc78b12da7107eb22af77a255a1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000487a0cd5b2e86fd74d59e17711520ec29bdb4bf1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x488c053f07391dc78b12da7107eb22af77a255a1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000487a0cd5b2e86fd74d59e17711520ec29bdb4bf1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md"
  says: "one payer only for this Safe: Aave's Ecosystem Reserve"
  for: [whose, notes]
- id: payer-1
  logs: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025f2226b597e8f9514b3f68f00f494cf4f286491", "0x000000000000000000000000488c053f07391dc78b12da7107eb22af77a255a1"]
  from: 26084198
  to: 26084198
  min: 1
  has: "0000000000000000000000000000000000000000000000a726bca33d447be06c"
  says: "Aave's Ecosystem Reserve paid 3,083 AAVE to this Safe"
  for: [whose, notes]
- id: reserve
  ref: "https://github.com/aave-dao/aave-address-book/blob/fb9c38502c5d3bbc82949ac1baf30d96f6e60c60/src/MiscEthereum.sol#L26"
  says: "Aave's address book names 0x25f2226b the Ecosystem Reserve"
  for: [whose, notes]
- id: who-paid
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/66bc0f744533b151e16937732dc5c5a03ac5ff80/whose-7390/README.md"
  says: "who paid in and took out, and the untied share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d394-1e2f-7477-b19a-92ad21767725, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-7 Safe, all owners plain ECDSA keys, no module or guard; the run takes all 11,867 AAVE with three test keys and refuses otherwise; whose operator from Aave's Ecosystem Reserve."
  claims: "35974e37b47fbd8fa3bb070ffad4952bb36d11e434451e502c7bb7e105e5f95a"
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 11,867 AAVE.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x488c053f07391dc78b12da7107eb22af77a255a1#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [AAVE](https://etherscan.io/address/0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9?a=0x488c053f07391dc78b12da7107eb22af77a255a1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x488c053f07391dc78b12da7107eb22af77a255a1: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,084,303
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: AAVE $1.1M; $1.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: Aave's governance handed the money out. Aave's Ecosystem Reserve, 0x25f2226b (reserve), paid in all of it: 11,867 AAVE in eight payments, the largest 3,083.4 in block 26,084,198 (named, payer-1, who-paid); nobody else paid in AAVE, the only thing of value it holds at the block (named, who-paid). Money that governance hands out counts as the operator's (the census on #6753), so none of what it holds today is untied. No page says who runs the Safe, so the team stays empty.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: Aave's governance handed the money out (#6610).
- 2027-01-02: read and confirmed for #7390; whose from Aave's address book and the payer list, the untied share zero.
