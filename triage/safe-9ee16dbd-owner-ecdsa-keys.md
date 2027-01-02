---
id: safe-9ee16dbd-owner-ecdsa-keys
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
  address: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ee16dbde572886342fc1e2db8525defb007b27c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2876358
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
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  fn: "getOwners()(address[])"
  is: ["0x41948edf16a150e2da875b132d3e16d3d8e35f13", "0xcac616fffb687cbddd250b2ae6f672449462985c", "0x766cabe25634ac0778a5a479b43990fa7a4102b7", "0x8811e7dfef1cffd041a9fd39f7e42d0eed7eccc3", "0x49ce85e1c55cb5b41b8da2db85826e3b63a47e00"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x41948edf16a150e2da875b132d3e16d3d8e35f13"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcac616fffb687cbddd250b2ae6f672449462985c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x766cabe25634ac0778a5a479b43990fa7a4102b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8811e7dfef1cffd041a9fd39f7e42d0eed7eccc3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x49ce85e1c55cb5b41b8da2db85826e3b63a47e00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  fn: "nonce()(uint256)"
  is: 148
  says: "the Safe has run 148 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe1753f2e00940cc31213dd92013cf019dfe4ca1d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9ee16dbde572886342fc1e2db8525defb007b27c"]
  is: 1566055481569140156659206
  says: "the Safe holds 1,566,055 sGho"
  for: [what, evidence-3]
- id: taken
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000014ba009ab2195ab0ff6060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368329426e56b07c5d7b7c8a5a86131af45b7c9564097b3de5f947a8356b6b0857fe47543f825784200665cc22c3d0002a77a0cad8a2aec15f1ecdbef0d3baf091c653fb9ffa9993d1e088edd42640f8387252a75ee85785de27662f8a0e98223753d85c3695c0317bc160d62b987d6ac4f9aa2857f76e3dcdaf7f145e1c1bfd2691c055ce92651149de9a0bd5e1e165b102f076073659c2ef44ef32d3c6aed71ea5f6565d0153c930779bed1656851cb2492d60afc0d4fa359936046ecb5f308d7ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9ee16dbde572886342fc1e2db8525defb007b27c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the sGho to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000014ba009ab2195ab0ff6060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368329426e56b07c5d7b7c8a5a86131af45b7c9564097b3de5f947a8356b6b0857fe47543f825784200665cc22c3d0002a77a0cad8a2aec15f1ecdbef0d3baf091c653fb9ffa9993d1e088edd42640f8387252a75ee85785de27662f8a0e98223753d85c3695c0317bc160d62b987d6ac4f9aa2857f76e3dcdaf7f145e1c1bfd2691c055ce92651149de9a0bd5e1e165b102f076073659c2ef44ef32d3c6aed71ea5f6565d0153c930779bed1656851cb2492d60afc0d4fa359936046ecb5f308d7ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000014ba009ab2195ab0ff6060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368329426e56b07c5d7b7c8a5a86131af45b7c9564097b3de5f947a8356b6b0857fe47543f825784200665cc22c3d0002a77a0cad8a2aec15f1ecdbef0d3baf091c653fb9ffa9993d1e088edd42640f8387252a75ee85785de27662f8a0e98223753d85c3695c0317bc160d62b987d6ac4f9aa2857f76e3dcdaf7f145e1c1bfd2691c055ce92651149de9a0bd5e1e165b102f076073659c2ef44ef32d3c6aed71ea5f6565d0153c930779bed1656851cb2492d60afc0d4fa359936046ecb5f308d7ca1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9ee16dbde572886342fc1e2db8525defb007b27c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000041948edf16a150e2da875b132d3e16d3d8e35f13000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9ee16dbde572886342fc1e2db8525defb007b27c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000041948edf16a150e2da875b132d3e16d3d8e35f13000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,566,055 sGho.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9ee16dbde572886342fc1e2db8525defb007b27c#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [sGho](https://etherscan.io/address/0xe1753f2e00940cc31213dd92013cf019dfe4ca1d?a=0x9ee16dbde572886342fc1e2db8525defb007b27c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9ee16dbde572886342fc1e2db8525defb007b27c: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.36 ETH + 3 priced tokens = $2,876,358, of it $1,608,390 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
