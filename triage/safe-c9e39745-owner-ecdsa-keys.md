---
id: safe-c9e39745-owner-ecdsa-keys
format: 2
title: "Three forged owner keys control this 3-of-5 Safe, whose USDY is blocked"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys control it, while its USDY is blocked; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9e397454f5478f4418e45181849c6ea66303d5a#code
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  fn: "getOwners()(address[])"
  is: ["0x0b7ac9af90cacba30b20139bca0c710c6f1ae171", "0xaa6ace71d64bda707b30805f204441e0230d1c38", "0x0ca7e7bb020f5891c165bb7de3ce5d4f89a77cc6", "0x81677d4c9e2794b9216732649692dce0bb609858", "0x3612f3230953be6140999c6f62af93c1c1c3229c"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0b7ac9af90cacba30b20139bca0c710c6f1ae171"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xaa6ace71d64bda707b30805f204441e0230d1c38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0ca7e7bb020f5891c165bb7de3ce5d4f89a77cc6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x81677d4c9e2794b9216732649692dce0bb609858"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3612f3230953be6140999c6f62af93c1c1c3229c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: usdy-list
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "blocklist()(address)"
  is: "0xd8c8174691d936e2c80114ec449037b13421b0a8"
  says: "the USDY token asks this list of Ondo's"
  for: [notes]
- id: usdy-blocked
  call: "0xd8c8174691d936e2c80114ec449037b13421b0a8"
  fn: "isBlocked(address)(bool)"
  args: ["0xc9e397454f5478f4418e45181849c6ea66303d5a"]
  is: true
  says: "Ondo has blocked this address, so its USDY cannot move"
  for: [what, justification, notes]
- id: stuck
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000f0cfb69d15fd5ada5cf570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c07033f3bdd2b7631679e7fcb7b30d0d43c0a277731c86d5a102fb623fda073040f0e3de26cd61a35e4c8980b8319495ca6af5ad95dbf9bb34941e9edff51311c68ed83f1ea58856be00c02b56582dad5bfc0a9121d4c7c74e957147bd46550f96538e55fe0ad1be00cc71657c3e9202b3bdf389d01e1e649ea4d65a7b2871af11c66eb097807534feea14cc9717561079b108a80352d191d4a4b8f2627a7e3bbf232d21be63bc6f40e6b7440997fdad22c70409d7b81aa38ecbcfb6d4a0dfb7f631c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xc9e397454f5478f4418e45181849c6ea66303d5a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "while it is blocked, forged owner keys cannot send the USDY either"
  for: [what, evidence-3, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9e397454f5478f4418e45181849c6ea66303d5a"]
  is: 18195193449757389921570647
  says: "the Safe holds 18,195,193 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000f0cfb69d15fd5ada5cf570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c07033f3bdd2b7631679e7fcb7b30d0d43c0a277731c86d5a102fb623fda073040f0e3de26cd61a35e4c8980b8319495ca6af5ad95dbf9bb34941e9edff51311c68ed83f1ea58856be00c02b56582dad5bfc0a9121d4c7c74e957147bd46550f96538e55fe0ad1be00cc71657c3e9202b3bdf389d01e1e649ea4d65a7b2871af11c66eb097807534feea14cc9717561079b108a80352d191d4a4b8f2627a7e3bbf232d21be63bc6f40e6b7440997fdad22c70409d7b81aa38ecbcfb6d4a0dfb7f631c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc9e397454f5478f4418e45181849c6ea66303d5a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xd8c8174691d936e2c80114ec449037b13421b0a8":
      stateDiff:
        "0x90edb40e5284f01cbfc3f34d43e3fe0c863e090eaa9648a658e2974cceeee968": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send (with the block lifted) all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000f0cfb69d15fd5ada5cf570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c07033f3bdd2b7631679e7fcb7b30d0d43c0a277731c86d5a102fb623fda073040f0e3de26cd61a35e4c8980b8319495ca6af5ad95dbf9bb34941e9edff51311c68ed83f1ea58856be00c02b56582dad5bfc0a9121d4c7c74e957147bd46550f96538e55fe0ad1be00cc71657c3e9202b3bdf389d01e1e649ea4d65a7b2871af11c66eb097807534feea14cc9717561079b108a80352d191d4a4b8f2627a7e3bbf232d21be63bc6f40e6b7440997fdad22c70409d7b81aa38ecbcfb6d4a0dfb7f631c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000f0cfb69d15fd5ada5cf570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38c07033f3bdd2b7631679e7fcb7b30d0d43c0a277731c86d5a102fb623fda073040f0e3de26cd61a35e4c8980b8319495ca6af5ad95dbf9bb34941e9edff51311c68ed83f1ea58856be00c02b56582dad5bfc0a9121d4c7c74e957147bd46550f96538e55fe0ad1be00cc71657c3e9202b3bdf389d01e1e649ea4d65a7b2871af11c66eb097807534feea14cc9717561079b108a80352d191d4a4b8f2627a7e3bbf232d21be63bc6f40e6b7440997fdad22c70409d7b81aa38ecbcfb6d4a0dfb7f631c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc9e397454f5478f4418e45181849c6ea66303d5a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xd8c8174691d936e2c80114ec449037b13421b0a8":
      stateDiff:
        "0x90edb40e5284f01cbfc3f34d43e3fe0c863e090eaa9648a658e2974cceeee968": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b7ac9af90cacba30b20139bca0c710c6f1ae171000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc9e397454f5478f4418e45181849c6ea66303d5a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b7ac9af90cacba30b20139bca0c710c6f1ae171000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4eee9b7cb2d80da668f874b1b9c76323cf2d82eb/safe-cards/whose/group-46d3-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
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

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them controls it. It holds above all 18,195,193 USDY, which Ondo has blocked: they can't move today, but can once Ondo lifts that.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc9e397454f5478f4418e45181849c6ea66303d5a#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places can't move the [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0xc9e397454f5478f4418e45181849c6ea66303d5a) while it is blocked; with the block lifted they send all of it to a stranger.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xc9e397454f5478f4418e45181849c6ea66303d5a: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $500
- No module and no guard at the block, so no other key set moves the money.
- Ondo has blocked this Safe (check usdy-blocked). Its USDY, worth $21.0M, can't be moved by anyone who holds its keys until Ondo lifts that. It holds next to nothing else.
- What it holds, read for every token with a price that it ever received: USDY $21.0M; $21.0M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out USDY ($21.0M).
- The simulation writes test keys into the owner list, and lifts the issuer's block for the run called taken, and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xd4bb02ca ($60.0M), 0x28c6c062 ($16.6M), 0x505ff446 ($1.1M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, which the lists had left out because its USDY is blocked.
