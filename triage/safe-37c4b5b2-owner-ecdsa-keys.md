---
id: safe-37c4b5b2-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37c4b5b239cfe0110d2538ae5550ce856193a6a2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1919482
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  fn: "getOwners()(address[])"
  is: ["0x71dfadba06acb9985d6f7c173780590060b461c5", "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x71dfadba06acb9985d6f7c173780590060b461c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  fn: "nonce()(uint256)"
  is: 17
  says: "the Safe has run 17 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", 0, 50]
  is: [["0x71dfadba06acb9985d6f7c173780590060b461c5", "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce"], 0]
  says: "two accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x71dfadba06acb9985d6f7c173780590060b461c5"
  is: empty
  says: "0x71dfadba has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x71dfadba06acb9985d6f7c173780590060b461c5", "0x0000000000000000000000000000000000000000"]
  is: [30000000000000000000, 0, 10080, 29975456, 4]
  says: "0x71dfadba may send 30 ETH a week"
  for: [what, action, notes]
- id: allow-1-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x71dfadba06acb9985d6f7c173780590060b461c5", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [30000000000000000000, 0, 10080, 29975457, 3]
  says: "0x71dfadba may send 30 rETH a week"
  for: [what, action, notes]
- id: allow-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x71dfadba06acb9985d6f7c173780590060b461c5", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [30000000000000000000, 0, 10080, 29970447, 1]
  says: "0x71dfadba may send 30 stETH a week"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce"
  is: empty
  says: "0x28ab9a08 has no code: a plain key"
  for: [what, action, notes]
- id: allow-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29968581, 2]
  says: "0x28ab9a08 may send 50 ETH a week"
  for: [what, action, notes]
- id: allow-2-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [30000000000000000000, 0, 10080, 29975458, 5]
  says: "0x28ab9a08 may send 30 rETH a week"
  for: [what, action, notes]
- id: allow-2-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2", "0x28ab9a08fbb92cca541573619d1e5fe5e09be9ce", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [30000000000000000000, 0, 10080, 29975458, 5]
  says: "0x28ab9a08 may send 30 stETH a week"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"]
  is: 659837389072226813000
  says: "the Safe holds 660 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c5155164934b8448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c71d431ab4d5c7f8cb716bc2184d501854b96d2f50bc428c56880443b1a19b6e28dfad1bbc071e4535bc6f0b3646ab63c1064a49a2b2f6351972e2780e8285a01c98c74b68a1c9447fa895efaaccc389db400ee815df7ed4b8bda49aa0c4dc1cde577280582853a0b0fcf1eaf9c1849b002834c15a09950dcc0f39bf1e2a06a4681b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c5155164934b8448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c71d431ab4d5c7f8cb716bc2184d501854b96d2f50bc428c56880443b1a19b6e28dfad1bbc071e4535bc6f0b3646ab63c1064a49a2b2f6351972e2780e8285a01c98c74b68a1c9447fa895efaaccc389db400ee815df7ed4b8bda49aa0c4dc1cde577280582853a0b0fcf1eaf9c1849b002834c15a09950dcc0f39bf1e2a06a4681b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000023c5155164934b8448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c71d431ab4d5c7f8cb716bc2184d501854b96d2f50bc428c56880443b1a19b6e28dfad1bbc071e4535bc6f0b3646ab63c1064a49a2b2f6351972e2780e8285a01c98c74b68a1c9447fa895efaaccc389db400ee815df7ed4b8bda49aa0c4dc1cde577280582853a0b0fcf1eaf9c1849b002834c15a09950dcc0f39bf1e2a06a4681b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000071dfadba06acb9985d6f7c173780590060b461c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000071dfadba06acb9985d6f7c173780590060b461c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37c4b5b239cfe0110d2538ae5550ce856193a6a2"]
  is: 306131859858765094256
  says: "and 306 rETH"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys both its owners, ECDSA keys. A quantum attacker who derives both can take all it holds, above all 660 wstETH and 306 rETH. Two of its owners can also each send set sums alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x37c4b5b239cfe0110d2538ae5550ce856193a6a2#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x37c4b5b239cfe0110d2538ae5550ce856193a6a2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x37c4b5b239cfe0110d2538ae5550ce856193a6a2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 68.13 ETH + 6 priced tokens = $1,919,482
- Allowance Module: 0x71dfadba (a key) may send 30 ETH a week; 0x71dfadba (a key) may send 30 rETH a week; 0x71dfadba (a key) may send 30 stETH a week; 0x28ab9a08 (a key) may send 50 ETH a week; 0x28ab9a08 (a key) may send 30 rETH a week; 0x28ab9a08 (a key) may send 30 stETH a week.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: wstETH $1.3M, rETH $545k, ETH $105k, USDC $2k; $1.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
