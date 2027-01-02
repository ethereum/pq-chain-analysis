---
id: gnosissafe-2d81713c-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d81713c58452c92c19b2917e1c770eecf53fe41#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 479339
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "getOwners()(address[])"
  is: ["0xc9ac2cefc4c977b05c61dfd4ed26af469ddaa143", "0x11c99ab197dd704cd835a048dda9b56c372fe0ef", "0x9fe021606b3a50f39e5636d2bc660a6cdb6cc22b", "0x41294d8df4c12480e53d056f2982b275afefe210", "0x9fe9ff41d3efd3a7a37a88d7c693b1abff662824", "0xd9ac3a9f3ab447c0ddf7acb08767b5d30fc8c895"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc9ac2cefc4c977b05c61dfd4ed26af469ddaa143"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x11c99ab197dd704cd835a048dda9b56c372fe0ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9fe021606b3a50f39e5636d2bc660a6cdb6cc22b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x41294d8df4c12480e53d056f2982b275afefe210"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9fe9ff41d3efd3a7a37a88d7c693b1abff662824"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xd9ac3a9f3ab447c0ddf7acb08767b5d30fc8c895"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "nonce()(uint256)"
  is: 584
  says: "the Safe has run 584 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x2d81713c58452c92c19b2917e1c770eecf53fe41", 0, 50]
  is: [["0xc9706f1ddd4d3e2a9f851da80ecce27577724e44"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xc9706f1ddd4d3e2a9f851da80ecce27577724e44"
  is: empty
  says: "0xc9706f1d has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x2d81713c58452c92c19b2917e1c770eecf53fe41", "0xc9706f1ddd4d3e2a9f851da80ecce27577724e44", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 10080, 29976530, 17]
  says: "0xc9706f1d may send 10 ETH a week"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2d81713c58452c92c19b2917e1c770eecf53fe41"]
  is: 3576348612921162000000000
  says: "the Safe holds 3,576,349 ONDO"
  for: [what, evidence-3]
- id: taken
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002f5523f2d48c1ff446400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082600e827e19059e0e3be6d68f5c3bdd63a9c8b5bf9d5a034c2cef31c3145074dc18f777aad89fad9478a78c306e4e986827796a2b12ed64a0b87c3ef441a69db01c61df504711449a9430c020bbfcfcc377883d05a56b1cbc1598e3713db9f49ef7554bb6536eaf97c70a4676c94a302b27be8bb1103374d16529ed5ae6e777e58f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d81713c58452c92c19b2917e1c770eecf53fe41":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ONDO to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002f5523f2d48c1ff446400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082600e827e19059e0e3be6d68f5c3bdd63a9c8b5bf9d5a034c2cef31c3145074dc18f777aad89fad9478a78c306e4e986827796a2b12ed64a0b87c3ef441a69db01c61df504711449a9430c020bbfcfcc377883d05a56b1cbc1598e3713db9f49ef7554bb6536eaf97c70a4676c94a302b27be8bb1103374d16529ed5ae6e777e58f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0x6a761202000000000000000000000000faba6f8e4a5e8ab82f62fe7c39859fa577269be30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002f5523f2d48c1ff446400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082600e827e19059e0e3be6d68f5c3bdd63a9c8b5bf9d5a034c2cef31c3145074dc18f777aad89fad9478a78c306e4e986827796a2b12ed64a0b87c3ef441a69db01c61df504711449a9430c020bbfcfcc377883d05a56b1cbc1598e3713db9f49ef7554bb6536eaf97c70a4676c94a302b27be8bb1103374d16529ed5ae6e777e58f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d81713c58452c92c19b2917e1c770eecf53fe41":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9ac2cefc4c977b05c61dfd4ed26af469ddaa143000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9ac2cefc4c977b05c61dfd4ed26af469ddaa143000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2d81713c58452c92c19b2917e1c770eecf53fe41"]
  is: 115499167961288688331
  says: "and 115 stETH"
  for: [what, notes]
- id: holds-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2d81713c58452c92c19b2917e1c770eecf53fe41"]
  is: 105931450980799736900
  says: "and 106 ETH"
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

This Safe obeys two of its six owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,576,349 ONDO, 115 stETH and 106 ETH. One more key can also send 10 ETH a week alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2d81713c58452c92c19b2917e1c770eecf53fe41#readProxyContract) needs two of its six owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ONDO](https://etherscan.io/address/0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3?a=0x2d81713c58452c92c19b2917e1c770eecf53fe41) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x2d81713c58452c92c19b2917e1c770eecf53fe41: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 105.93 ETH + 4 priced tokens = $479,339
- Allowance Module: 0xc9706f1d (a key) may send 10 ETH a week.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ONDO $518k, stETH $177k, ETH $163k, USDC $139k, TORN $120k, MORPHO $11k, ENSO $7k; $1.1M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out ONDO ($518k), TORN ($120k).
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
