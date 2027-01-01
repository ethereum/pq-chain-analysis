---
id: gnosissafe-a500db56-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa500db5662bffeb88f1e4123b24beb02066bed4a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1530379
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  fn: "getOwners()(address[])"
  is: ["0xb1a291fbfd0e9e2928d988fe401b2b30a88899cd", "0x6c3f510d0b0d325bd432b7d908af889a3d0bb588", "0x20fd895e4289f2172a29c90f2c635c6076bbf8ad", "0x59e1dae7bcd0e55be036415ff69b1c2ffe29ed7c", "0xadded2915e834e458b51f49fa1c4a3186b89861a"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb1a291fbfd0e9e2928d988fe401b2b30a88899cd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6c3f510d0b0d325bd432b7d908af889a3d0bb588"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x20fd895e4289f2172a29c90f2c635c6076bbf8ad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x59e1dae7bcd0e55be036415ff69b1c2ffe29ed7c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xadded2915e834e458b51f49fa1c4a3186b89861a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  fn: "nonce()(uint256)"
  is: 47
  says: "the Safe has run 47 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0xaf7d8445 is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  fn: "getOwners()(address[])"
  is: ["0x1953f26d07c4dd57943349edc87cedb87cdb1c21", "0xf1c0aa21577a81e455fedf81c3b3ba26552d5d1f", "0xce33b17ed52c194e780755244b41050282fddacf", "0x035f609b88e71588752b473d563118d481bf1554"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "a queued transaction waits 4,838,400 seconds, 56 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  fn: "owner()(address)"
  is: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  fn: "target()(address)"
  is: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xaf7d8445 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xedf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000edf8a60b56293675b5c46e90fe024a5ef7ed2e42"
  from: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa500db5662bffeb88f1e4123b24beb02066bed4a"]
  is: 734000002000000000000
  says: "the Safe holds 734 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027ca4bd8eb9a02200000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c15af19113b2cb1f0da13d266ac2662e015b4835942f991571dd7cec570dbb551d6248cfa500069744830246fa7adbced4967946ee82958ad5374b290e7342f1ca309fd9c40a5c3b248c9ff88d88630915ff94d6514f24d2963c53d770807557e233ec663815ebdbdc88f71a77e2f148fa11a8f64eccd187bcf3188bd6ba771ac1ca407195b32b404651ce19233725ea143ba3a73354437f704fe9630eee25939d454462899b93a837aa025efae960b166a5a63a40b4052156e5a6f5e1cb73d148e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa500db5662bffeb88f1e4123b24beb02066bed4a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027ca4bd8eb9a02200000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c15af19113b2cb1f0da13d266ac2662e015b4835942f991571dd7cec570dbb551d6248cfa500069744830246fa7adbced4967946ee82958ad5374b290e7342f1ca309fd9c40a5c3b248c9ff88d88630915ff94d6514f24d2963c53d770807557e233ec663815ebdbdc88f71a77e2f148fa11a8f64eccd187bcf3188bd6ba771ac1ca407195b32b404651ce19233725ea143ba3a73354437f704fe9630eee25939d454462899b93a837aa025efae960b166a5a63a40b4052156e5a6f5e1cb73d148e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027ca4bd8eb9a02200000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c15af19113b2cb1f0da13d266ac2662e015b4835942f991571dd7cec570dbb551d6248cfa500069744830246fa7adbced4967946ee82958ad5374b290e7342f1ca309fd9c40a5c3b248c9ff88d88630915ff94d6514f24d2963c53d770807557e233ec663815ebdbdc88f71a77e2f148fa11a8f64eccd187bcf3188bd6ba771ac1ca407195b32b404651ce19233725ea143ba3a73354437f704fe9630eee25939d454462899b93a837aa025efae960b166a5a63a40b4052156e5a6f5e1cb73d148e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa500db5662bffeb88f1e4123b24beb02066bed4a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1a291fbfd0e9e2928d988fe401b2b30a88899cd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa500db5662bffeb88f1e4123b24beb02066bed4a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1a291fbfd0e9e2928d988fe401b2b30a88899cd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa500db5662bffeb88f1e4123b24beb02066bed4a"]
  is: 400500010800
  says: "and 400,500 USDC"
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

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 734 ETH and 400,500 USDC. Another Safe (2 of 4) can queue any transaction in its delay module; it runs after 56 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa500db5662bffeb88f1e4123b24beb02066bed4a#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xa500db5662bffeb88f1e4123b24beb02066bed4a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xa500db5662bffeb88f1e4123b24beb02066bed4a: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 734.00 ETH + 3 priced tokens = $1,530,379
- Delay module 0xedf8a60b: another Safe (2 of 4) can queue any transaction. It waits 56 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.1M, USDC $400k; $1.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
