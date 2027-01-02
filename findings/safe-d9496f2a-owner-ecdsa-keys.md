---
id: safe-d9496f2a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  name: "Safe"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1114076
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
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  fn: "getOwners()(address[])"
  is: ["0x0660db80d6e5dfd9fe168b7967b09a09328e6bf2", "0x451dc89cf6394728cb3cfc338018add9038790fb", "0xdaa3202f8bc5d3db387683079c66cd02cf7c5bd7", "0xa415ab58938d58dc402b82d880130e00fbc8897e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0660db80d6e5dfd9fe168b7967b09a09328e6bf2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x451dc89cf6394728cb3cfc338018add9038790fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xdaa3202f8bc5d3db387683079c66cd02cf7c5bd7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa415ab58938d58dc402b82d880130e00fbc8897e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"]
  is: 723667343068947035480
  says: "the Safe holds 724 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000273ae6de5e07543558000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008201f381c4db6d8b97d465ef4f0236e1bf0f6d0d6bcf487d112af5e0603a68223578edbe42e0c83ec127d4839fc343d3d8ff0a910422132ad24bf42e5b3ba979791c93431113b21d39c81788241270e5b43f001943e4aa20ef8aabfd47074c6f90b56313c4c38cbb4d07cbd79e50b64d85528a3c4421a8bf7436288413c6aa7ce6e01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000273ae6de5e07543558000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008201f381c4db6d8b97d465ef4f0236e1bf0f6d0d6bcf487d112af5e0603a68223578edbe42e0c83ec127d4839fc343d3d8ff0a910422132ad24bf42e5b3ba979791c93431113b21d39c81788241270e5b43f001943e4aa20ef8aabfd47074c6f90b56313c4c38cbb4d07cbd79e50b64d85528a3c4421a8bf7436288413c6aa7ce6e01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000273ae6de5e07543558000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008201f381c4db6d8b97d465ef4f0236e1bf0f6d0d6bcf487d112af5e0603a68223578edbe42e0c83ec127d4839fc343d3d8ff0a910422132ad24bf42e5b3ba979791c93431113b21d39c81788241270e5b43f001943e4aa20ef8aabfd47074c6f90b56313c4c38cbb4d07cbd79e50b64d85528a3c4421a8bf7436288413c6aa7ce6e01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000660db80d6e5dfd9fe168b7967b09a09328e6bf2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000660db80d6e5dfd9fe168b7967b09a09328e6bf2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md"
  says: "Compound's own repository names this Safe as Compound DAO's, which gets the fees of its price feeds"
  for: [project, whose, notes]
- id: shared-1
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "getOwners()(address[])"
  is: ["0x0660db80d6e5dfd9fe168b7967b09a09328e6bf2", "0xa415ab58938d58dc402b82d880130e00fbc8897e", "0xf5e68cbd19d94d5e2ddeac8db020cae604074444"]
  says: "Safe 0xf9a83c05 has 2 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 on singleton 0x41675c09 (1.4.1): (bytes,bytes) fits; no module or guard; 723.67 ETH read; two owner keys on chain; Compound's proposal names this Safe its fee recipient; one payer: operator."
  claims: "ea4065fc3944d09f7afa72a4008bb471496b2ceec4c8fe06411314f0d3f0592b"
related: [safe-f9a83c05-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 724 ETH. Two of the same keys also open one more Safe; the two hold about $1 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 723.67 ETH + 1 priced token = $1,114,076
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.1M; $1.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: Compound's own repository calls this Safe the "Compound DAO multisig" and sends it the fees of its price feeds. All its ETH, 723.67, came from the Safe 0x149b41b1. A project's own treasury or budget counts as the operator's (the census on #6753).
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xf9a83c05 nothing. With this one's $1.1M, $1.1M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: the project names this Safe as its own (#6610).
