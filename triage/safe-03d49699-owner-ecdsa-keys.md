---
id: safe-03d49699-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03d4969997a6f6cf8b8695c33087aa175a8463d6#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2909072
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  fn: "getOwners()(address[])"
  is: ["0xa1cd9c6c608a6d68c86b7963c8855a6cdec68d16", "0x0f8d15597b4fe8c76af2f15c6e2a8aa3cf9b8d89", "0x18133ccd5f5b090d775668fa05b2996c180da7c6"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa1cd9c6c608a6d68c86b7963c8855a6cdec68d16"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0f8d15597b4fe8c76af2f15c6e2a8aa3cf9b8d89"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x18133ccd5f5b090d775668fa05b2996c180da7c6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  fn: "nonce()(uint256)"
  is: 148
  says: "the Safe has run 148 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x18133ccd5f5b090d775668fa05b2996c180da7c6"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x18133ccd5f5b090d775668fa05b2996c180da7c6"
  is: empty
  says: "0x18133ccd has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "a queued transaction waits 4,838,400 seconds, 56 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  fn: "owner()(address)"
  is: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  fn: "target()(address)"
  is: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  data: "0x468721a7000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x18133ccd5f5b090d775668fa05b2996c180da7c6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x18133ccd can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xe1828e83b0910b1bb9662e7d07a1081f47712ca6"
  data: "0x468721a7000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1828e83b0910b1bb9662e7d07a1081f47712ca6"
  from: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0d3707c569ff8c87fa923d3823ec5d81c98be78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03d4969997a6f6cf8b8695c33087aa175a8463d6"]
  is: 1604302709519048882215
  says: "the Safe holds 1,604 iETHv2"
  for: [what, evidence-3]
- id: taken
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056f82c2e58f799b82700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008253d78867a435091ea025841300af20b0e14265f4acbf43d9775806ec5e28f9dd155b38245ae550547774d2479573d6fe2a799692c20c90c0209bddae150038bb1beac7f7e17957cc50b87d601e262fedabd460f6dd8e8ac7498b0b80a177e017992d22a697bd794b34eb1747234b6e7d974878526f82cf8e9e7ac2542148643f8f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x03d4969997a6f6cf8b8695c33087aa175a8463d6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the iETHv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056f82c2e58f799b82700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008253d78867a435091ea025841300af20b0e14265f4acbf43d9775806ec5e28f9dd155b38245ae550547774d2479573d6fe2a799692c20c90c0209bddae150038bb1beac7f7e17957cc50b87d601e262fedabd460f6dd8e8ac7498b0b80a177e017992d22a697bd794b34eb1747234b6e7d974878526f82cf8e9e7ac2542148643f8f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056f82c2e58f799b82700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008253d78867a435091ea025841300af20b0e14265f4acbf43d9775806ec5e28f9dd155b38245ae550547774d2479573d6fe2a799692c20c90c0209bddae150038bb1beac7f7e17957cc50b87d601e262fedabd460f6dd8e8ac7498b0b80a177e017992d22a697bd794b34eb1747234b6e7d974878526f82cf8e9e7ac2542148643f8f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x03d4969997a6f6cf8b8695c33087aa175a8463d6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1cd9c6c608a6d68c86b7963c8855a6cdec68d16000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x03d4969997a6f6cf8b8695c33087aa175a8463d6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1cd9c6c608a6d68c86b7963c8855a6cdec68d16000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,604 iETHv2. One owner alone can queue any transaction in its delay module; it runs after 56 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x03d4969997a6f6cf8b8695c33087aa175a8463d6#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [iETHv2](https://etherscan.io/address/0xa0d3707c569ff8c87fa923d3823ec5d81c98be78?a=0x03d4969997a6f6cf8b8695c33087aa175a8463d6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x03d4969997a6f6cf8b8695c33087aa175a8463d6: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 1,897.49 ETH + 3 priced tokens = $2,909,072
- Delay module 0xe1828e83: one of the owners can queue any transaction alone. It waits 56 days, in which the Safe can skip it.
- The module keeps obeying that key when the owners change, so it has to be disabled too. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $3,036,630 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
