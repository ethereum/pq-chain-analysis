---
id: safe-3909ad7c-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2125129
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  fn: "getOwners()(address[])"
  is: ["0xe8f34af45427794f704c110917b7540ca8e33654", "0x3d0e2cd1d1cb6054ba8cd5c3f307716191b03a9b", "0x710ba438b04c00977643fc263e042865b6aaf3c0"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe8f34af45427794f704c110917b7540ca8e33654"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3d0e2cd1d1cb6054ba8cd5c3f307716191b03a9b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x710ba438b04c00977643fc263e042865b6aaf3c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"]
  is: 2125680133127
  says: "the Safe holds 2,125,680 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001eeec68c407000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082251e4ffed71b5edea1083c081660ef89abd65c404722500c9849dbb4c080828e5f7045dbaa3c9450f2b20a1c2bebacd06d1dd8f8e2d8dfa9190ff870258297471ce289f241d7f1003f64236cd434038d1abe5b72a7618d226a651ff5ec71364f80726682019cf32107d272c4c62e12473851c5e534567936bb9cd7a9bb65ec19651b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001eeec68c407000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082251e4ffed71b5edea1083c081660ef89abd65c404722500c9849dbb4c080828e5f7045dbaa3c9450f2b20a1c2bebacd06d1dd8f8e2d8dfa9190ff870258297471ce289f241d7f1003f64236cd434038d1abe5b72a7618d226a651ff5ec71364f80726682019cf32107d272c4c62e12473851c5e534567936bb9cd7a9bb65ec19651b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001eeec68c407000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082251e4ffed71b5edea1083c081660ef89abd65c404722500c9849dbb4c080828e5f7045dbaa3c9450f2b20a1c2bebacd06d1dd8f8e2d8dfa9190ff870258297471ce289f241d7f1003f64236cd434038d1abe5b72a7618d226a651ff5ec71364f80726682019cf32107d272c4c62e12473851c5e534567936bb9cd7a9bb65ec19651b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e8f34af45427794f704c110917b7540ca8e33654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e8f34af45427794f704c110917b7540ca8e33654000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: payer-funded-owner
  tx: "0x8175022e7647579358688b666f8da4a5dc07d152e410bb0195bcf787ad612a20"
  to: "0xe8f34af45427794f704c110917b7540ca8e33654"
  ok: true
  says: "0x9f09435f sent 0.01 ETH to owner 0xe8f34af4 with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0x7a0cff19fe347bf04b85b63b4512e3333ee16a29aa6bc97eba955d28fed8204f"
  to: "0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae"
  ok: true
  says: "owner 0xe8f34af4 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-funder
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009f09435f39fec1ff403a7d1e95d616ecc3d79f6a", "0x0000000000000000000000003909ad7c3a7f47f233e52a947aaaef32c8c3ebae"]
  from: 23097062
  to: 23097062
  min: 1
  has: "000000000000000000000000000000000000000000000000000002ba7e87c680"
  says: "0x9f09435f paid 3,000,010 USDC into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 plain-key Safe, no module or guard; taken, refused, one-short and swap-run ok; name and code settle; whose=operator backed by payer-funded-owner, owner-ran-safe, paid-by-funder; MEDIUM holds."
  claims: "17b7b95b89b1d61246677b99bcfbe8ab64933053ff0bdded52359d6105d8f55d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,125,129 equals the tool's figure (verify --value, deposits net of debt); the old note's own-price figure $2,125,089; changed text matches; nothing else changed."
  claims: "556b0e943061aca54537e9dbbc8573264e231bdfe44ce0f4b8c781b0c1669052"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,125,680 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x3909ad7c3a7f47f233e52a947aaaef32c8c3ebae: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $2,125,129, of it $2,125,129 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: 0x9f09435f paid in 3,000,010 USDC (check paid-by-funder). 0x9f09435f also sent owner 0xe8f34af4 ETH, and that owner runs the Safe. At the block's prices that is worth about $3.0M, more than the $2.1M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
