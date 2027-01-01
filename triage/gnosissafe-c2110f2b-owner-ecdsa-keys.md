---
id: gnosissafe-c2110f2b-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2438909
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
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  fn: "getOwners()(address[])"
  is: ["0x0038474270eb625be89ab5896b3b3f61f88a0248", "0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x19015ab0603a02641632e8d002cd7345ead69ea7", "0x5fafeb4aedc51e2b30b7a3e0c73f1571245e250f", "0xe287737059ea5487329ee77f50ed4d75dfbe1edc", "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5", "0x43a330dec81bbd5e21f41c6b8354e54d481efc93", "0x087e9c8ef2d97740340a471ff8bb49f5490f6cf6"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0038474270eb625be89ab5896b3b3f61f88a0248"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x19015ab0603a02641632e8d002cd7345ead69ea7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5fafeb4aedc51e2b30b7a3e0c73f1571245e250f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe287737059ea5487329ee77f50ed4d75dfbe1edc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x43a330dec81bbd5e21f41c6b8354e54d481efc93"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x087e9c8ef2d97740340a471ff8bb49f5490f6cf6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  fn: "nonce()(uint256)"
  is: 248
  says: "the Safe has run 248 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"]
  is: 1898134111169
  says: "the Safe holds 1,898,134 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001b9f19c03c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37409f922fb7dd208b5f6391dc18c4163c342cffbeabda25f1f96642e650874b82ae5f2faed23b998f80f4189b3ede26bda27a45ac275e503d547bf6e9c9216ad1b41f45ca6f90cf9e63332dd44fb74fd0d03386db5fe3c0c3ed53586bd46c6139770e88a80be4f32c3f4f79e4abed178c01e006223999f713be3c08af1884ed7b51bf0e5319f8fc2fcbeaaf1e1bb46fc6e1356cc0c36ea86a175ef3b1df75a946ad0224ce0daec0ec0dfde26db5c6dcc50e5c33957969587afdf8021622b76ff57aa1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001b9f19c03c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37409f922fb7dd208b5f6391dc18c4163c342cffbeabda25f1f96642e650874b82ae5f2faed23b998f80f4189b3ede26bda27a45ac275e503d547bf6e9c9216ad1b41f45ca6f90cf9e63332dd44fb74fd0d03386db5fe3c0c3ed53586bd46c6139770e88a80be4f32c3f4f79e4abed178c01e006223999f713be3c08af1884ed7b51bf0e5319f8fc2fcbeaaf1e1bb46fc6e1356cc0c36ea86a175ef3b1df75a946ad0224ce0daec0ec0dfde26db5c6dcc50e5c33957969587afdf8021622b76ff57aa1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001b9f19c03c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37409f922fb7dd208b5f6391dc18c4163c342cffbeabda25f1f96642e650874b82ae5f2faed23b998f80f4189b3ede26bda27a45ac275e503d547bf6e9c9216ad1b41f45ca6f90cf9e63332dd44fb74fd0d03386db5fe3c0c3ed53586bd46c6139770e88a80be4f32c3f4f79e4abed178c01e006223999f713be3c08af1884ed7b51bf0e5319f8fc2fcbeaaf1e1bb46fc6e1356cc0c36ea86a175ef3b1df75a946ad0224ce0daec0ec0dfde26db5c6dcc50e5c33957969587afdf8021622b76ff57aa1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000038474270eb625be89ab5896b3b3f61f88a0248000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000038474270eb625be89ab5896b3b3f61f88a0248000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x3c3a81e81dc49a522a592e7622a7e711c06bf354"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"]
  is: 6379529000000000000000000
  says: "and 6,379,529 MNT"
  for: [what, notes]
- id: holds-3
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2"]
  is: 541802561942
  says: "and 541,803 USDT"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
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

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,898,134 USDC, 6,379,529 MNT and 541,803 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xc2110f2bc454f73cf8f1405ceaa49261b953b0e2: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $2,438,909
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.9M, MNT $1.2M, USDT $541k; $3.6M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out MNT ($1.2M).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x2f10e235 paid in $2.7M; the owners took out $820k. Six former owners count as owners. $2.3M of the $2.7M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0xa2af5286, so it doesn't count as the owners'. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x1b9cef6b ($109.5M), 0x61b9d364 ($6.2M), 0x9fae6435 ($2.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
