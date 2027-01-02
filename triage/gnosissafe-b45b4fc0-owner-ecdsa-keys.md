---
id: gnosissafe-b45b4fc0-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb45b4fc01ea3f2063e12164e821e2e6669006b07#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4119487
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
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  fn: "getOwners()(address[])"
  is: ["0x0c008803bf437e37cd9185393c349c9162b43ea8", "0x55f57348fa4cbd2d918cbdb6025d41c5c628a7a4", "0xabab74e4d2dce18d08f7c19af3839b2e58c1fa66", "0x2e137bc55994a893f5142c9a4101b199408a7208"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0c008803bf437e37cd9185393c349c9162b43ea8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x55f57348fa4cbd2d918cbdb6025d41c5c628a7a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xabab74e4d2dce18d08f7c19af3839b2e58c1fa66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x2e137bc55994a893f5142c9a4101b199408a7208"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  fn: "nonce()(uint256)"
  is: 9
  says: "the Safe has run 9 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb45b4fc01ea3f2063e12164e821e2e6669006b07"]
  is: 1341713581952598412137
  says: "the Safe holds 1,342 rETH"
  for: [what, evidence-3]
- id: taken
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000048bc04321529960b690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822dcec85e911239b61b9bde55ce8a019ea07895826b4764442eadbe9738d620395f98259549a6ff7aae3ce942303a958cfcd7b325d2f52f51d0034bf7804136d51b80726e8af3e9bc245060d0657b973c0e15cdcf0c3079ce9f53cdc0c2df9d15c60f8a12ea5aabde680e5abae824c0ca6d977be7bbe7b96c625b205df4b098f0d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb45b4fc01ea3f2063e12164e821e2e6669006b07":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the rETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000048bc04321529960b690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822dcec85e911239b61b9bde55ce8a019ea07895826b4764442eadbe9738d620395f98259549a6ff7aae3ce942303a958cfcd7b325d2f52f51d0034bf7804136d51b80726e8af3e9bc245060d0657b973c0e15cdcf0c3079ce9f53cdc0c2df9d15c60f8a12ea5aabde680e5abae824c0ca6d977be7bbe7b96c625b205df4b098f0d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  data: "0x6a761202000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000048bc04321529960b690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822dcec85e911239b61b9bde55ce8a019ea07895826b4764442eadbe9738d620395f98259549a6ff7aae3ce942303a958cfcd7b325d2f52f51d0034bf7804136d51b80726e8af3e9bc245060d0657b973c0e15cdcf0c3079ce9f53cdc0c2df9d15c60f8a12ea5aabde680e5abae824c0ca6d977be7bbe7b96c625b205df4b098f0d71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb45b4fc01ea3f2063e12164e821e2e6669006b07":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000c008803bf437e37cd9185393c349c9162b43ea8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb45b4fc01ea3f2063e12164e821e2e6669006b07"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000c008803bf437e37cd9185393c349c9162b43ea8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb45b4fc01ea3f2063e12164e821e2e6669006b07"]
  is: 983196049891453175542
  says: "and 983 stETH"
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,342 rETH and 983 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb45b4fc01ea3f2063e12164e821e2e6669006b07#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [rETH](https://etherscan.io/address/0xae78736cd615f374d3085123a210448e74fc6393?a=0xb45b4fc01ea3f2063e12164e821e2e6669006b07) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xb45b4fc01ea3f2063e12164e821e2e6669006b07: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 144.95 ETH + 4 priced tokens = $4,119,487
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: rETH $2.4M, stETH $1.5M, ETH $223k; $4.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
