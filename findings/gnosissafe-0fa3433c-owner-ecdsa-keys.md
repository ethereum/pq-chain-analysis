---
id: gnosissafe-0fa3433c-owner-ecdsa-keys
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
  address: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10684034
  whose: mixed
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
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  fn: "getOwners()(address[])"
  is: ["0x48ca8cb51a0a1b56ccbd0662f8b92a764a9a0092", "0xf0f51f50565c1a4ea9889ba9dfd2afa4defb6d9f", "0xb848a0b0ba24a233e2f05d0a382e1c2035bfc5f0", "0x52272438ee8999b176d86b6ed2784bfcd9eea494"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x48ca8cb51a0a1b56ccbd0662f8b92a764a9a0092"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf0f51f50565c1a4ea9889ba9dfd2afa4defb6d9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb848a0b0ba24a233e2f05d0a382e1c2035bfc5f0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x52272438ee8999b176d86b6ed2784bfcd9eea494"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"]
  is: 3446459217664902783683
  says: "the Safe holds 3,446 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bad53ace57bb3562c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008278b2551e90d031268966a245fc5970856be381951a3ec9cc754d89e3392f7f0972e4f7193239bf7b5d0577982d21c837366f2080cbc24a26aa8523697e30c48c1cf86853b3d6f503eaffc18f2a393d177159fa1b732d247f105ea38f9ce4cfbaf80388e21680fe931b14895738d609b65f75440caf42593e4857111e37d353a2261c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bad53ace57bb3562c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008278b2551e90d031268966a245fc5970856be381951a3ec9cc754d89e3392f7f0972e4f7193239bf7b5d0577982d21c837366f2080cbc24a26aa8523697e30c48c1cf86853b3d6f503eaffc18f2a393d177159fa1b732d247f105ea38f9ce4cfbaf80388e21680fe931b14895738d609b65f75440caf42593e4857111e37d353a2261c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000bad53ace57bb3562c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008278b2551e90d031268966a245fc5970856be381951a3ec9cc754d89e3392f7f0972e4f7193239bf7b5d0577982d21c837366f2080cbc24a26aa8523697e30c48c1cf86853b3d6f503eaffc18f2a393d177159fa1b732d247f105ea38f9ce4cfbaf80388e21680fe931b14895738d609b65f75440caf42593e4857111e37d353a2261c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000048ca8cb51a0a1b56ccbd0662f8b92a764a9a0092000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000048ca8cb51a0a1b56ccbd0662f8b92a764a9a0092000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"]
  is: 1864536087647462569536
  says: "and 1,865 rETH"
  for: [what, notes]
- id: holds-3
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6"]
  is: 651292977250421286444
  says: "and 651 wstETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1a4-36f5-7164-914c-13a5e4a72e4c, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: At block 26,740,000 the 2-of-4 Safe has four code-less owners, no module or guard, two forged keys move its stETH, swapOwner exists and runs, and the pinned table backs mixed."
  claims: "6569c02052a40e52bb821e58f7b4fdb884d1ad835c3af205748d0801f17cb8c1"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,446 stETH, 1,865 rETH and 651 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x0fa3433cd67b1c3d024d67c61aaa018b46456fe6: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 540.41 ETH + 4 priced tokens = $10,684,034
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $5.3M, rETH $3.3M, wstETH $1.3M, ETH $832k; $10.7M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xf0f51f50 paid in $5.0M; the owners took out $770k. No owner was ever removed. $40k of the $5.0M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x99f5acc8, so it doesn't count as the owners'. Of what it holds today, 34 to 37% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xb4c05cef ($5.2M), 0xa47445f9 ($2.0M), 0x21a31ee1 ($542k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: read and confirmed for #7282.
