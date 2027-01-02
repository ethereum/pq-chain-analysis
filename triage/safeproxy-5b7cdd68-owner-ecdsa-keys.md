---
id: safeproxy-5b7cdd68-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  fn: "getOwners()(address[])"
  is: ["0x376f0331dd9679787159f74d881d2b529ae5c079", "0x1cb8d62ccc8da32bdd946e996c5ba79463db12f2", "0xb75f30954dfee482004ae503986cd562caa6d6d6", "0x6d67ef73c6ca767d9ad5a51d2bb28ebe2700141d", "0x1f7748af54293dbb6e297131b7c6dad60473f1f3", "0x3ca0afe0492bbfd408c99177330341115a54c650", "0x75fda34bbe283d89824faf719c6a30021430d026"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x376f0331dd9679787159f74d881d2b529ae5c079"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1cb8d62ccc8da32bdd946e996c5ba79463db12f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb75f30954dfee482004ae503986cd562caa6d6d6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6d67ef73c6ca767d9ad5a51d2bb28ebe2700141d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1f7748af54293dbb6e297131b7c6dad60473f1f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3ca0afe0492bbfd408c99177330341115a54c650"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x75fda34bbe283d89824faf719c6a30021430d026"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  fn: "nonce()(uint256)"
  is: 0
  says: "the Safe has run no transaction yet"
  for: [notes]
- id: no-modules
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x9f6f3991d525015a6f8caf062c83b62fd3ac4436"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"]
  is: 9817712085800
  says: "the Safe holds 9,817,712 OUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  data: "0x6a7612020000000000000000000000009f6f3991d525015a6f8caf062c83b62fd3ac44360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000008eddd3dcb280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35cafcf6f65198117ea7601ca37982413606117aff00cd7dcb84c1ac3b6bb0f876c727b1092bedc23f43b4b688458e34d20353db515deb159577396974a662d101c8b6dded2a182e6cfacf90f9fec44f6871cff3e84be7913ff07af47d00b309c2673b73e4988ff3cbbdda782dcad2bd889c57fbd974f88242aabecf52da54f5b421b9872bda2fff9609bfd3aef7f4167b5e80d154dd516f3b03cd9481559b94445b42cda0aaf94ad556ff1bf734e3feffa8fecf5f830632aef1818cee2a430d8dcd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the OUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  data: "0x6a7612020000000000000000000000009f6f3991d525015a6f8caf062c83b62fd3ac44360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000008eddd3dcb280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35cafcf6f65198117ea7601ca37982413606117aff00cd7dcb84c1ac3b6bb0f876c727b1092bedc23f43b4b688458e34d20353db515deb159577396974a662d101c8b6dded2a182e6cfacf90f9fec44f6871cff3e84be7913ff07af47d00b309c2673b73e4988ff3cbbdda782dcad2bd889c57fbd974f88242aabecf52da54f5b421b9872bda2fff9609bfd3aef7f4167b5e80d154dd516f3b03cd9481559b94445b42cda0aaf94ad556ff1bf734e3feffa8fecf5f830632aef1818cee2a430d8dcd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  data: "0x6a7612020000000000000000000000009f6f3991d525015a6f8caf062c83b62fd3ac44360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000008eddd3dcb280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35cafcf6f65198117ea7601ca37982413606117aff00cd7dcb84c1ac3b6bb0f876c727b1092bedc23f43b4b688458e34d20353db515deb159577396974a662d101c8b6dded2a182e6cfacf90f9fec44f6871cff3e84be7913ff07af47d00b309c2673b73e4988ff3cbbdda782dcad2bd889c57fbd974f88242aabecf52da54f5b421b9872bda2fff9609bfd3aef7f4167b5e80d154dd516f3b03cd9481559b94445b42cda0aaf94ad556ff1bf734e3feffa8fecf5f830632aef1818cee2a430d8dcd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000376f0331dd9679787159f74d881d2b529ae5c079000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000376f0331dd9679787159f74d881d2b529ae5c079000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b3c8fbee3932e4cbc0f4983f7e0ea1b4dab0d369/safe-cards/whose/group-c1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 9,817,712 OUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [OUSD](https://etherscan.io/address/0x9f6f3991d525015a6f8caf062c83b62fd3ac4436?a=0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x5b7cdd6896a7dd319eb768cd8d2c28506bc896fc: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: OUSD $9.81M. `value.usd` counts none of it: our tool has no price for it. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xb3f49ee5 ($9.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
