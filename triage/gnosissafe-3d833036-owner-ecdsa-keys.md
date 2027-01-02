---
id: gnosissafe-3d833036-owner-ecdsa-keys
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
  address: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d8330369f7efe5feb8062fce54d7b466492f3d3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1505634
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
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "getOwners()(address[])"
  is: ["0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9de6de21007312eeb6cd90500ffecafec297b70d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa8c85045c91d59b07d87b6bd3667e781c7973091"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "nonce()(uint256)"
  is: 23
  says: "the Safe has run 23 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3d8330369f7efe5feb8062fce54d7b466492f3d3"]
  is: 3125223902
  says: "the Safe holds 31.25 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000ba4721de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e9907e8634c0cabb9876a7e51b7cc8aabedf2c571d213b637e7acdb07687c0af7bd0e06f2cc9a2729ab6821d3245ee1188b85b18f2d2ffc28560dfa4fdf8ea231bf581560f005e82487cfcb867707c018f900ed1837ef1ef24293c76ff04fed5b573d892bc0dfb240e5508e987f78028151bd6f333ee77daed61cce1627ecea7e51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d8330369f7efe5feb8062fce54d7b466492f3d3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000ba4721de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e9907e8634c0cabb9876a7e51b7cc8aabedf2c571d213b637e7acdb07687c0af7bd0e06f2cc9a2729ab6821d3245ee1188b85b18f2d2ffc28560dfa4fdf8ea231bf581560f005e82487cfcb867707c018f900ed1837ef1ef24293c76ff04fed5b573d892bc0dfb240e5508e987f78028151bd6f333ee77daed61cce1627ecea7e51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000ba4721de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e9907e8634c0cabb9876a7e51b7cc8aabedf2c571d213b637e7acdb07687c0af7bd0e06f2cc9a2729ab6821d3245ee1188b85b18f2d2ffc28560dfa4fdf8ea231bf581560f005e82487cfcb867707c018f900ed1837ef1ef24293c76ff04fed5b573d892bc0dfb240e5508e987f78028151bd6f333ee77daed61cce1627ecea7e51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d8330369f7efe5feb8062fce54d7b466492f3d3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000031dc6d8afd5a379ea168c21da87f376d67c4ebf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000031dc6d8afd5a379ea168c21da87f376d67c4ebf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x86f4d92b25bd0838f36ee1168296def9b904e1f9"
  fn: "getOwners()(address[])"
  is: ["0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0x86f4d92b has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x86f4d92b25bd0838f36ee1168296def9b904e1f9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-2
  call: "0xa8f2cf30556ba5a1be74b1db1d75d0c8104c1ddd"
  fn: "getOwners()(address[])"
  is: ["0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0xa8f2cf30 has 4 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xa8f2cf30556ba5a1be74b1db1d75d0c8104c1ddd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-3
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "getOwners()(address[])"
  is: ["0xa8c85045c91d59b07d87b6bd3667e781c7973091", "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0x9de6de21007312eeb6cd90500ffecafec297b70d"]
  says: "Safe 0x9d982061 has 4 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-3-holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d9820615298380d2f51b3f8c9abefb676da3263"]
  is: 6840598447038157226783162
  says: "what 0x9d982061 holds in sUSDS, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-86f4d92b-owner-ecdsa-keys, gnosissafe-a8f2cf30-owner-ecdsa-keys, safe-9d982061-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 31.25 WBTC. Two of the same keys also open three more Safes; the four hold about $14 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3d8330369f7efe5feb8062fce54d7b466492f3d3#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0x3d8330369f7efe5feb8062fce54d7b466492f3d3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x3d8330369f7efe5feb8062fce54d7b466492f3d3: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $1,505,634
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: WBTC $1.5M; $1.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x86f4d92b $21k, 0xa8f2cf30 $4.5M, 0x9d982061 $7.7M. With this one's $1.5M, $13.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
