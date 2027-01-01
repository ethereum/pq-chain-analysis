---
id: safe-89b61b11-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1233359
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
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  fn: "getOwners()(address[])"
  is: ["0xc71a389b03078e5cf733024251f736fdc35af68e", "0x16aec746529cab548a33ae0ca52a2913a8fafe26"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc71a389b03078e5cf733024251f736fdc35af68e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x16aec746529cab548a33ae0ca52a2913a8fafe26"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"]
  is: 801149952868410600000
  says: "the Safe holds 801 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b6e3065759e8e2a4000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c8d558a0401dc6109a28e96c711c8d9587c243a7d5478c60c732669b13a8b2f07d01406df3cc611dea2d4c570b2373f7421b522f3bce5d4a953b25aaff679031c62407d2f34fab32655c7fa1cbb31da590ae8ec70ec51df6834512b3e7bcb07a075b6f9f717357256ba3cfa860a2e314a3aef03a9c5c5ac9db3f5ff1625b9c9d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b6e3065759e8e2a4000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c8d558a0401dc6109a28e96c711c8d9587c243a7d5478c60c732669b13a8b2f07d01406df3cc611dea2d4c570b2373f7421b522f3bce5d4a953b25aaff679031c62407d2f34fab32655c7fa1cbb31da590ae8ec70ec51df6834512b3e7bcb07a075b6f9f717357256ba3cfa860a2e314a3aef03a9c5c5ac9db3f5ff1625b9c9d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b6e3065759e8e2a4000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c8d558a0401dc6109a28e96c711c8d9587c243a7d5478c60c732669b13a8b2f07d01406df3cc611dea2d4c570b2373f7421b522f3bce5d4a953b25aaff679031c62407d2f34fab32655c7fa1cbb31da590ae8ec70ec51df6834512b3e7bcb07a075b6f9f717357256ba3cfa860a2e314a3aef03a9c5c5ac9db3f5ff1625b9c9d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c71a389b03078e5cf733024251f736fdc35af68e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c71a389b03078e5cf733024251f736fdc35af68e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 801 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x89b61b11bfbdcbfe6f2fef0eef9bc50c4b2b2d3b: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 801.15 ETH + 0 priced tokens = $1,233,359
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.2M; $1.2M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
