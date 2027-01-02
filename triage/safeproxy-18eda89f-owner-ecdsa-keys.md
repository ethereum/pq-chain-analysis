---
id: safeproxy-18eda89f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1187617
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
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  fn: "getOwners()(address[])"
  is: ["0xfca62b2f375060141bd20a61a20d5da9d973aaa5", "0x441e05c6a9261788ae49b04c50521730b0c79c89", "0x71b3c4635b7bafd0d69cce52117876ff17159b1c", "0xaab6788bb398f4dc3c8219d8b93091c81ddf3c7e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfca62b2f375060141bd20a61a20d5da9d973aaa5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x441e05c6a9261788ae49b04c50521730b0c79c89"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x71b3c4635b7bafd0d69cce52117876ff17159b1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xaab6788bb398f4dc3c8219d8b93091c81ddf3c7e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"]
  is: 383016834724
  says: "the Safe holds 383,017 spUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000592d9516a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3545fdf750a2f1ef5a195b9bfcfcc609873f5121979033acfdf394e23d768e74534d1bef9554b7cf1ffa7f75e03dd4104f86f3fedfc80084a8d872de3a53eb84c1cfdd0587284d04e09d1940b242bc87bb0e56012e5fdc7dd0304bd9e8979f9ab173eb9989e1aae5cd56a7f51f3e2ff3ea81055e839bb05f5710dd4864ca5c19f661c1683348e3289aa8b84e4f0e7f8fd8db0d81d2015f95ad9002d49db8f54aa7aa81b790404999c3b131a03bfa02586ba65484c9bbcb607d76824d5e05e8a6226f91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the spUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000592d9516a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3545fdf750a2f1ef5a195b9bfcfcc609873f5121979033acfdf394e23d768e74534d1bef9554b7cf1ffa7f75e03dd4104f86f3fedfc80084a8d872de3a53eb84c1cfdd0587284d04e09d1940b242bc87bb0e56012e5fdc7dd0304bd9e8979f9ab173eb9989e1aae5cd56a7f51f3e2ff3ea81055e839bb05f5710dd4864ca5c19f661c1683348e3289aa8b84e4f0e7f8fd8db0d81d2015f95ad9002d49db8f54aa7aa81b790404999c3b131a03bfa02586ba65484c9bbcb607d76824d5e05e8a6226f91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000592d9516a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3545fdf750a2f1ef5a195b9bfcfcc609873f5121979033acfdf394e23d768e74534d1bef9554b7cf1ffa7f75e03dd4104f86f3fedfc80084a8d872de3a53eb84c1cfdd0587284d04e09d1940b242bc87bb0e56012e5fdc7dd0304bd9e8979f9ab173eb9989e1aae5cd56a7f51f3e2ff3ea81055e839bb05f5710dd4864ca5c19f661c1683348e3289aa8b84e4f0e7f8fd8db0d81d2015f95ad9002d49db8f54aa7aa81b790404999c3b131a03bfa02586ba65484c9bbcb607d76824d5e05e8a6226f91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fca62b2f375060141bd20a61a20d5da9d973aaa5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fca62b2f375060141bd20a61a20d5da9d973aaa5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 383,017 spUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [spUSDC](https://etherscan.io/address/0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d?a=0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x18eda89fe97e29c85fcb1bee16dc4c4b6ce1014b: verified, name SafeProxy
- value at block 26,740,000: 204.99 ETH + 4 priced tokens = $1,187,617, of it $800,951 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: spUSDC $400k, aEthUSDC $400k, ETH $316k, XAUt $71k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xf3e9fdd1 ($154k), 0x6781b009 ($77k), 0x3d5dc8d8 ($43k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
