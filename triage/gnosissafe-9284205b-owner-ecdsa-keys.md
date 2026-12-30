---
id: gnosissafe-9284205b-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9284205bb73efd293e310b12a37788114a7724a9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9284205bb73efd293e310b12a37788114a7724a9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 494546
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap the owner for a post-quantum signer contract."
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
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getOwners()(address[])"
  is: ["0x18a27db4c8053c436efe2549182580ad5ea92664"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x18a27db4c8053c436efe2549182580ad5ea92664"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x9284205bb73efd293e310b12a37788114a7724a9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "nonce()(uint256)"
  is: 592
  says: "the Safe has run 592 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"
  is: empty
  says: "0xbdf6f43e has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "owner()(address)"
  is: "0x9284205bb73efd293e310b12a37788114a7724a9"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "target()(address)"
  is: "0x9284205bb73efd293e310b12a37788114a7724a9"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  data: "0x468721a7000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xbdf6f43e can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  data: "0x468721a7000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  from: "0x9284205bb73efd293e310b12a37788114a7724a9"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x9284205bb73efd293e310b12a37788114a7724a9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9284205bb73efd293e310b12a37788114a7724a9"]
  is: 797812372084691522364430
  says: "the Safe holds 797,812 senPYUSDPRIMEv2"
  for: [what, evidence-3]
- id: taken
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a8f17ecf6beb41dd240e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e76c76d9c55af68f6a35aed998893e28a8d1f00174f110f2068beacbfdbbfd2e4c39739e433cc5311b267212c542d8c1a7e325c11e5a1556a1e73c75a504ccd81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9284205bb73efd293e310b12a37788114a7724a9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the senPYUSDPRIMEv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a8f17ecf6beb41dd240e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e76c76d9c55af68f6a35aed998893e28a8d1f00174f110f2068beacbfdbbfd2e4c39739e433cc5311b267212c542d8c1a7e325c11e5a1556a1e73c75a504ccd81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018a27db4c8053c436efe2549182580ad5ea92664000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9284205bb73efd293e310b12a37788114a7724a9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018a27db4c8053c436efe2549182580ad5ea92664000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000018a27db4c8053c436efe2549182580ad5ea92664", "0x0000000000000000000000009284205bb73efd293e310b12a37788114a7724a9"]
  from: 19968387
  to: 19968387
  min: 1
  has: "0000000000000000000000000000000000000000000000694a01ccf7f34ca2d4"
  says: "owner 0x18a27db4 paid 1,942 stETH into the Safe"
  for: [whose, notes]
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

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 797,812 senPYUSDPRIMEv2. One more key can queue any transaction in its delay module; it runs after 28 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9284205bb73efd293e310b12a37788114a7724a9#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [senPYUSDPRIMEv2](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd?a=0x9284205bb73efd293e310b12a37788114a7724a9) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9284205bb73efd293e310b12a37788114a7724a9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 8 priced tokens = $494,546
- Delay module 0xa1eb95d7: one more key can queue any transaction. It waits 28 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,944,290 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x18a27db4 paid in 1,942 stETH (check paid-by-owner). At the block's prices that is worth about $3.0M, more than the $2.4M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
