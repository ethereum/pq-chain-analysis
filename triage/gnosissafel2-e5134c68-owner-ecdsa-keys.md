---
id: gnosissafel2-e5134c68-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5134c688a5b505b2de239a6a3ef4afbb665e422#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5404511
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  fn: "getOwners()(address[])"
  is: ["0x15d0d186f78ab5cbd38a601a94231f4dd986dd26", "0xb7f6552da578ffc92f1d70606c8891062ff9c419", "0xd11362e062312e18aa9359c70d0c99e1ec16d213", "0xb21354871a0c974aa04e837a7a92321b11b26d4f", "0xeca7590a603a79364f1283e474c65cbc4a24bc2a", "0x7738668d7d75f1335298a4814d8106e12c702870", "0x597327950c6eb68e9a840423e6b83b520bd5045a"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x15d0d186f78ab5cbd38a601a94231f4dd986dd26"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb7f6552da578ffc92f1d70606c8891062ff9c419"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd11362e062312e18aa9359c70d0c99e1ec16d213"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb21354871a0c974aa04e837a7a92321b11b26d4f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xeca7590a603a79364f1283e474c65cbc4a24bc2a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7738668d7d75f1335298a4814d8106e12c702870"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x597327950c6eb68e9a840423e6b83b520bd5045a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe5134c688a5b505b2de239a6a3ef4afbb665e422"]
  is: 3525183333011978508991
  says: "the Safe holds 3,525 spWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bf19bf0c271288dabf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c395a92c9cf830de92fa72f8b35ab62d7a574c49b10f9ba5915d2332e9225a879121effc6c9f72d49f696b7264e6f274a6734c3ca12bf4370f2f4f8ef4d7b69df91b7ecaabd88c2ab5d5e667e62b9eaeff786ff66670bb67066a29a5f4b19c71218738c16b608da21550ca81a2cbff61756136966fbea366db2615e00b3c28f227981b5d3363b019ee4f79c1f152e0e4836ff8d532861515976e2f5daaff498ef1506c005d1cda254f4718a96ae2eb8b7ac7f864e10589c4b4ee511c75667f4ea04d591c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe5134c688a5b505b2de239a6a3ef4afbb665e422":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the spWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bf19bf0c271288dabf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c395a92c9cf830de92fa72f8b35ab62d7a574c49b10f9ba5915d2332e9225a879121effc6c9f72d49f696b7264e6f274a6734c3ca12bf4370f2f4f8ef4d7b69df91b7ecaabd88c2ab5d5e667e62b9eaeff786ff66670bb67066a29a5f4b19c71218738c16b608da21550ca81a2cbff61756136966fbea366db2615e00b3c28f227981b5d3363b019ee4f79c1f152e0e4836ff8d532861515976e2f5daaff498ef1506c005d1cda254f4718a96ae2eb8b7ac7f864e10589c4b4ee511c75667f4ea04d591c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bf19bf0c271288dabf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c395a92c9cf830de92fa72f8b35ab62d7a574c49b10f9ba5915d2332e9225a879121effc6c9f72d49f696b7264e6f274a6734c3ca12bf4370f2f4f8ef4d7b69df91b7ecaabd88c2ab5d5e667e62b9eaeff786ff66670bb67066a29a5f4b19c71218738c16b608da21550ca81a2cbff61756136966fbea366db2615e00b3c28f227981b5d3363b019ee4f79c1f152e0e4836ff8d532861515976e2f5daaff498ef1506c005d1cda254f4718a96ae2eb8b7ac7f864e10589c4b4ee511c75667f4ea04d591c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe5134c688a5b505b2de239a6a3ef4afbb665e422":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000015d0d186f78ab5cbd38a601a94231f4dd986dd26000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe5134c688a5b505b2de239a6a3ef4afbb665e422"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000015d0d186f78ab5cbd38a601a94231f4dd986dd26000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,525 spWETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe5134c688a5b505b2de239a6a3ef4afbb665e422#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [spWETH](https://etherscan.io/address/0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db?a=0xe5134c688a5b505b2de239a6a3ef4afbb665e422) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xe5134c688a5b505b2de239a6a3ef4afbb665e422: verified, name GnosisSafeProxy
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $5,404,511, of it $5,404,509 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the checks of the Safe's code read the code it runs (#6876).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
