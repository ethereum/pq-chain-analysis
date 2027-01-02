---
id: safeproxy-ec97debc-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec97debcb2573f21a016cc045a88f4932fc4b862#code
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
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  fn: "getOwners()(address[])"
  is: ["0x9f5442e45f5fb4a3122a8692b857aa956cbac8b7", "0x71e9af6206f65d9aea9c511421c33584a42e810e", "0x2121a62607bc0aa7c8b2f74150f0188a64dc3c68", "0xb745694deeba87097b1d88493417efb8b343fecf", "0xcfd650b8d088c571d0419c986a63532ba5576402", "0xe38127cf9097237ee5f78287db479c3bc6c030f1"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9f5442e45f5fb4a3122a8692b857aa956cbac8b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x71e9af6206f65d9aea9c511421c33584a42e810e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2121a62607bc0aa7c8b2f74150f0188a64dc3c68"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb745694deeba87097b1d88493417efb8b343fecf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xcfd650b8d088c571d0419c986a63532ba5576402"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xe38127cf9097237ee5f78287db479c3bc6c030f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7122985656e38bdc0302db86685bb972b145bd3c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xec97debcb2573f21a016cc045a88f4932fc4b862"]
  is: 2622873807693599359795
  says: "the Safe holds 2,623 STONE"
  for: [what, evidence-3]
- id: taken
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  data: "0x6a7612020000000000000000000000007122985656e38bdc0302db86685bb972b145bd3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e2fafa7842d36433300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010423733dfcd9ad2be86ee930a15940ced0ced7d8ae9bb2f0c5b9be8ac85e057b4325858b2cfaaddb20ff2186d91fd6c133622fdadc7e208c1869372eb43085bb711c18dfc7c5aed20aa033a56d6d53e18b59803315a92b1b8bbf65e3e9242f31fdf101e938b3ad51aca6ae312bcd2ab9bd5bf9a8773a956a0e1fc052765989e9e40d1bc47b55db75c35920c69697c73f0e0965a1329aa6c50a29055770302068b236e072f764f75221867119332882ad56988655d090a83641cd2bb67b1640369d119c1c38f4aeef52452f90c4c79df735ab83c4a0edc45b8c4a22ceca41ff7ce068b19f054b1589f087d8b3c0743e1674b2b7b2c13bdbd5f1afd74a8115609ee53830af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xec97debcb2573f21a016cc045a88f4932fc4b862":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the STONE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  data: "0x6a7612020000000000000000000000007122985656e38bdc0302db86685bb972b145bd3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e2fafa7842d36433300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010423733dfcd9ad2be86ee930a15940ced0ced7d8ae9bb2f0c5b9be8ac85e057b4325858b2cfaaddb20ff2186d91fd6c133622fdadc7e208c1869372eb43085bb711c18dfc7c5aed20aa033a56d6d53e18b59803315a92b1b8bbf65e3e9242f31fdf101e938b3ad51aca6ae312bcd2ab9bd5bf9a8773a956a0e1fc052765989e9e40d1bc47b55db75c35920c69697c73f0e0965a1329aa6c50a29055770302068b236e072f764f75221867119332882ad56988655d090a83641cd2bb67b1640369d119c1c38f4aeef52452f90c4c79df735ab83c4a0edc45b8c4a22ceca41ff7ce068b19f054b1589f087d8b3c0743e1674b2b7b2c13bdbd5f1afd74a8115609ee53830af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  data: "0x6a7612020000000000000000000000007122985656e38bdc0302db86685bb972b145bd3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e2fafa7842d36433300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010423733dfcd9ad2be86ee930a15940ced0ced7d8ae9bb2f0c5b9be8ac85e057b4325858b2cfaaddb20ff2186d91fd6c133622fdadc7e208c1869372eb43085bb711c18dfc7c5aed20aa033a56d6d53e18b59803315a92b1b8bbf65e3e9242f31fdf101e938b3ad51aca6ae312bcd2ab9bd5bf9a8773a956a0e1fc052765989e9e40d1bc47b55db75c35920c69697c73f0e0965a1329aa6c50a29055770302068b236e072f764f75221867119332882ad56988655d090a83641cd2bb67b1640369d119c1c38f4aeef52452f90c4c79df735ab83c4a0edc45b8c4a22ceca41ff7ce068b19f054b1589f087d8b3c0743e1674b2b7b2c13bdbd5f1afd74a8115609ee53830af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xec97debcb2573f21a016cc045a88f4932fc4b862":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009f5442e45f5fb4a3122a8692b857aa956cbac8b7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xec97debcb2573f21a016cc045a88f4932fc4b862"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009f5442e45f5fb4a3122a8692b857aa956cbac8b7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,623 STONE.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xec97debcb2573f21a016cc045a88f4932fc4b862#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [STONE](https://etherscan.io/address/0x7122985656e38bdc0302db86685bb972b145bd3c?a=0xec97debcb2573f21a016cc045a88f4932fc4b862) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xec97debcb2573f21a016cc045a88f4932fc4b862: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: STONE $4.29M. `value.usd` counts none of it: our tool has no price for it. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
