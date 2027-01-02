---
id: gnosissafe-1390047a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1390047a78a029383d0adcc1adb5053b8fa3243f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1948036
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
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  fn: "getOwners()(address[])"
  is: ["0x29450829d8d2ceb3b45750010f10833cee64468c", "0x0e19fad56864eadf64848bdc79ee6299c3374b0f", "0x3e8c6676eef25c7b18a7ac24271075f735c79a16", "0x3bc15f3601ea7b65a9a8e7f8c776d4ab5e2bc002", "0xcc7c7a44397107891e5e28600222137b2f2bb822", "0x929c6d5b37620a9e3eff79ddc701830b70a7a84c"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x29450829d8d2ceb3b45750010f10833cee64468c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0e19fad56864eadf64848bdc79ee6299c3374b0f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3e8c6676eef25c7b18a7ac24271075f735c79a16"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x3bc15f3601ea7b65a9a8e7f8c776d4ab5e2bc002"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xcc7c7a44397107891e5e28600222137b2f2bb822"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x929c6d5b37620a9e3eff79ddc701830b70a7a84c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  fn: "nonce()(uint256)"
  is: 459
  says: "the Safe has run 459 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1390047a78a029383d0adcc1adb5053b8fa3243f"]
  is: 1450005360440
  says: "the Safe holds 1,450,005 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001519b0def380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c305a5d38cc49a9e3386b19f9733dce6d950a08982c52cd49abb1b6df7be56213c24423e420571fc3eb320681e5b2590fd50dafeb705a416c4f36b270747bed6161bb799fa179b61d72d54c6430562cc39b75a12471b5f6d262522fb763e91def49b37476e167887a214dae7197b17e3da0cc9b4526cfecf8f54f22c73705e5a5ad01b1e19e4f5d74b1421b915d768c8944d455cfc7031ae8c0a05c283e0fb16c70dfc22f6b052cfc27dcb660af88464ff0c3056cc8ed3eb7aeabc98c41439d354b23c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1390047a78a029383d0adcc1adb5053b8fa3243f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001519b0def380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c305a5d38cc49a9e3386b19f9733dce6d950a08982c52cd49abb1b6df7be56213c24423e420571fc3eb320681e5b2590fd50dafeb705a416c4f36b270747bed6161bb799fa179b61d72d54c6430562cc39b75a12471b5f6d262522fb763e91def49b37476e167887a214dae7197b17e3da0cc9b4526cfecf8f54f22c73705e5a5ad01b1e19e4f5d74b1421b915d768c8944d455cfc7031ae8c0a05c283e0fb16c70dfc22f6b052cfc27dcb660af88464ff0c3056cc8ed3eb7aeabc98c41439d354b23c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001519b0def380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c305a5d38cc49a9e3386b19f9733dce6d950a08982c52cd49abb1b6df7be56213c24423e420571fc3eb320681e5b2590fd50dafeb705a416c4f36b270747bed6161bb799fa179b61d72d54c6430562cc39b75a12471b5f6d262522fb763e91def49b37476e167887a214dae7197b17e3da0cc9b4526cfecf8f54f22c73705e5a5ad01b1e19e4f5d74b1421b915d768c8944d455cfc7031ae8c0a05c283e0fb16c70dfc22f6b052cfc27dcb660af88464ff0c3056cc8ed3eb7aeabc98c41439d354b23c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1390047a78a029383d0adcc1adb5053b8fa3243f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000029450829d8d2ceb3b45750010f10833cee64468c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1390047a78a029383d0adcc1adb5053b8fa3243f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000029450829d8d2ceb3b45750010f10833cee64468c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1390047a78a029383d0adcc1adb5053b8fa3243f"]
  is: 200895509020065379734
  says: "and 201 wstETH"
  for: [what, notes]
- id: shared-1
  call: "0x11986f428b22c011082820825ca29b21a3c11295"
  fn: "getOwners()(address[])"
  is: ["0xc18805fbc972f168d0a8e5002d6576a4f2d2e9cb", "0x929c6d5b37620a9e3eff79ddc701830b70a7a84c", "0x0e19fad56864eadf64848bdc79ee6299c3374b0f", "0x3bc15f3601ea7b65a9a8e7f8c776d4ab5e2bc002", "0xcc7c7a44397107891e5e28600222137b2f2bb822"]
  says: "Safe 0x11986f42 has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x11986f428b22c011082820825ca29b21a3c11295"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x11986f428b22c011082820825ca29b21a3c11295"]
  is: 2102071637648063471994
  says: "what 0x11986f42 holds in stETH, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-11986f42-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,450,005 USDT and 201 wstETH. Three of the same keys also open one more Safe; the two hold about $5 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1390047a78a029383d0adcc1adb5053b8fa3243f#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x1390047a78a029383d0adcc1adb5053b8fa3243f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x1390047a78a029383d0adcc1adb5053b8fa3243f: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 6.71 ETH + 7 priced tokens = $1,948,036
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $1.4M, wstETH $386k, USDC $100k, ETH $10k, COMP $3k; $1.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x11986f42 $3.2M. With this one's $1.9M, $5.2M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
