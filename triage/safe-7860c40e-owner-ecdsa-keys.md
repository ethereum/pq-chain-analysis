---
id: safe-7860c40e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7860c40ea085a2b4c275900def5f894570b452d1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5176849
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  fn: "getOwners()(address[])"
  is: ["0x3695b8a5ceb4dae4663a33fb943cd9418b561886", "0xa8e7b8169c0eb9587002c42135e9c35394fc7807", "0x4d2f01508c4004494f04bed2c99230414f9ff9ed", "0x6fb779bc93bdda02ab7935febd8339e2813fbc2d", "0xabb099de29e290708cedc2184d2f6631c8420def", "0x89c4e46ef5fbe6ce72223675015ab4ab998bb74e"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3695b8a5ceb4dae4663a33fb943cd9418b561886"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa8e7b8169c0eb9587002c42135e9c35394fc7807"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x4d2f01508c4004494f04bed2c99230414f9ff9ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6fb779bc93bdda02ab7935febd8339e2813fbc2d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xabb099de29e290708cedc2184d2f6631c8420def"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x89c4e46ef5fbe6ce72223675015ab4ab998bb74e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  fn: "nonce()(uint256)"
  is: 151
  says: "the Safe has run 151 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xed1671d417c4e6484a121913300d157aa3b6041e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7860c40ea085a2b4c275900def5f894570b452d1"]
  is: 331634353411984990297372
  says: "the Safe holds 331,634 PT-STRCx-25FEB2027"
  for: [what, evidence-3]
- id: taken
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  data: "0x6a761202000000000000000000000000ed1671d417c4e6484a121913300d157aa3b6041e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004639ef2fba17573e5d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38a37c306545048a61cd4896610b8375fb97b9467b558ad2ca8d479f16b9d51605388a834040d9f65cb9cc3cbb9b8028cfc0dee60bfe3228040597d6c731a17231ccf05b3e457810c7e06da3e96d436d8f32395fdb26e9e93b26f16936a0f7c06362707df7f9302860aa91307774b0e36255cda87f808737bfd45c149fd0987cbd71c4028aa5060bf46c2dd56a9ba40878331af948ba78cdc0018c3dc03bf40da0ce41e7625f9905f477176419734c12345eea7b3966943d879cdd949c3784b7019731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7860c40ea085a2b4c275900def5f894570b452d1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the PT-STRCx-25FEB2027 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  data: "0x6a761202000000000000000000000000ed1671d417c4e6484a121913300d157aa3b6041e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004639ef2fba17573e5d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38a37c306545048a61cd4896610b8375fb97b9467b558ad2ca8d479f16b9d51605388a834040d9f65cb9cc3cbb9b8028cfc0dee60bfe3228040597d6c731a17231ccf05b3e457810c7e06da3e96d436d8f32395fdb26e9e93b26f16936a0f7c06362707df7f9302860aa91307774b0e36255cda87f808737bfd45c149fd0987cbd71c4028aa5060bf46c2dd56a9ba40878331af948ba78cdc0018c3dc03bf40da0ce41e7625f9905f477176419734c12345eea7b3966943d879cdd949c3784b7019731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  data: "0x6a761202000000000000000000000000ed1671d417c4e6484a121913300d157aa3b6041e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004639ef2fba17573e5d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38a37c306545048a61cd4896610b8375fb97b9467b558ad2ca8d479f16b9d51605388a834040d9f65cb9cc3cbb9b8028cfc0dee60bfe3228040597d6c731a17231ccf05b3e457810c7e06da3e96d436d8f32395fdb26e9e93b26f16936a0f7c06362707df7f9302860aa91307774b0e36255cda87f808737bfd45c149fd0987cbd71c4028aa5060bf46c2dd56a9ba40878331af948ba78cdc0018c3dc03bf40da0ce41e7625f9905f477176419734c12345eea7b3966943d879cdd949c3784b7019731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7860c40ea085a2b4c275900def5f894570b452d1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003695b8a5ceb4dae4663a33fb943cd9418b561886000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7860c40ea085a2b4c275900def5f894570b452d1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003695b8a5ceb4dae4663a33fb943cd9418b561886000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 331,634 PT-STRCx-25FEB2027.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7860c40ea085a2b4c275900def5f894570b452d1#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [PT-STRCx-25FEB2027](https://etherscan.io/address/0xed1671d417c4e6484a121913300d157aa3b6041e?a=0x7860c40ea085a2b4c275900def5f894570b452d1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x7860c40ea085a2b4c275900def5f894570b452d1: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $5,176,849
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: apxUSD $5.18M. `value.usd` doesn't count PT-STRCx-25FEB2027 $31.94M, STRCx $19.25M. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x3695b8a5 paid in $5.0M; the owners took out $23.7M. One former owner counts as owner. By how withdrawals are counted, 16 to 22% of today's money traces to that owner. But the owners took out more than they paid in, and $1.0M of it had reached him within the week before. The most came from 0x5f7a4c11 ($49.7M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
