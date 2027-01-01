---
id: gnosissafe-d2930c5e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2930c5e03543b4a7dc06c48acb12245eb2edeac#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2348128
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
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  fn: "getOwners()(address[])"
  is: ["0xc6b8888454be7e59649331a073e8a6fb4efb9c67", "0x0b7d04521ab5f5accb58ecc88e839ea860bb4ae9", "0x119c3e043faa997140802827f7b33903f5070bd4"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc6b8888454be7e59649331a073e8a6fb4efb9c67"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0b7d04521ab5f5accb58ecc88e839ea860bb4ae9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x119c3e043faa997140802827f7b33903f5070bd4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  fn: "nonce()(uint256)"
  is: 145
  says: "the Safe has run 145 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"]
  is: 2342654049549
  says: "the Safe holds 2,342,654 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000221710ffd0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dc4d144413e10707aa13bc9468d50bdfb14e4d79ba7f08b96178395c085818983ee37eeeb48a2be1836d664c8a93a2384276026522a555c12272c56af87a3f0e1b0c1976dffc54b3bb1aa379befaaf3ba79a0e70ce8ef0ee80fb309edc59e24da107e4bdca05069e78184b15629bc0198a5de21178fa67f612f0c4b54bd8e83d1f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000221710ffd0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dc4d144413e10707aa13bc9468d50bdfb14e4d79ba7f08b96178395c085818983ee37eeeb48a2be1836d664c8a93a2384276026522a555c12272c56af87a3f0e1b0c1976dffc54b3bb1aa379befaaf3ba79a0e70ce8ef0ee80fb309edc59e24da107e4bdca05069e78184b15629bc0198a5de21178fa67f612f0c4b54bd8e83d1f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000221710ffd0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dc4d144413e10707aa13bc9468d50bdfb14e4d79ba7f08b96178395c085818983ee37eeeb48a2be1836d664c8a93a2384276026522a555c12272c56af87a3f0e1b0c1976dffc54b3bb1aa379befaaf3ba79a0e70ce8ef0ee80fb309edc59e24da107e4bdca05069e78184b15629bc0198a5de21178fa67f612f0c4b54bd8e83d1f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c6b8888454be7e59649331a073e8a6fb4efb9c67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c6b8888454be7e59649331a073e8a6fb4efb9c67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "getOwners()(address[])"
  is: ["0xc6b8888454be7e59649331a073e8a6fb4efb9c67", "0xd5012982682bc33b86d25abf371496375ae2264d", "0x656d9d575f904f63687a4ea8e2a6bc80922e94bc", "0x119c3e043faa997140802827f7b33903f5070bd4"]
  says: "Safe 0x7c0db279 has 2 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"]
  is: 17115353387666609609140
  says: "what 0x7c0db279 holds in stETH, the group's largest holding"
  for: [what, notes]
- id: holds-2
  call: "0xca14007eff0db1f8135f4c25b34de49ab0d42766"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd2930c5e03543b4a7dc06c48acb12245eb2edeac"]
  is: 29800638560000000000000000
  says: "and 29,800,639 STRK"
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
related: [gnosissafe-7c0db279-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,342,654 USDC and 29,800,639 STRK. Two of the same keys also open one more Safe; the two hold about $32 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd2930c5e03543b4a7dc06c48acb12245eb2edeac#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xd2930c5e03543b4a7dc06c48acb12245eb2edeac) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd2930c5e03543b4a7dc06c48acb12245eb2edeac: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $2,348,128
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $2.3M, STRK $1.8M, stETH $6k; $4.2M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out STRK ($1.8M).
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x7c0db279 $27.7M. With this one's $4.2M, $31.9M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x119c3e04 paid in $119k; the owners took out $95k. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xf8191d98 ($257.4M), 0x65c4b6fe ($96.1M), 0xdbf5e9c5 ($19.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
