---
id: safe-2a733823-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2a733823cebd188e80959118cef7f475676556e5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a733823cebd188e80959118cef7f475676556e5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1365935
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  fn: "getOwners()(address[])"
  is: ["0xdc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x7ae8fa921f90c4ce5c4b362dc10c1b102f191b78", "0xc902c3b726061cc58057323d5b8bca2d51affbe3"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdc103fc408a66b926f06a25ae4dd61aa6571f73e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7ae8fa921f90c4ce5c4b362dc10c1b102f191b78"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc902c3b726061cc58057323d5b8bca2d51affbe3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x2a733823cebd188e80959118cef7f475676556e5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  fn: "nonce()(uint256)"
  is: 126
  says: "the Safe has run 126 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2a733823cebd188e80959118cef7f475676556e5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a733823cebd188e80959118cef7f475676556e5"]
  is: 2039283272838
  says: "the Safe holds 2,039,283 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001dacec14c86000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082310afde8b88b61aa3582bf037b7a6bb4f5f3b46b3c6994ed52dc6b3d9fec8be06b86897dc1ab4c122e13f559c6dfa4f7e06f41af2ebdc7fe56a33b5904944bbb1c97fa78431ad78663c419700c7584b63bfedc5a0c4868332ac9c19f8b5b6532db577b148e9aa83095c5777d9ff48f81a91a9e1315bb96e7fea285d20ddf48b9721b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2a733823cebd188e80959118cef7f475676556e5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001dacec14c86000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082310afde8b88b61aa3582bf037b7a6bb4f5f3b46b3c6994ed52dc6b3d9fec8be06b86897dc1ab4c122e13f559c6dfa4f7e06f41af2ebdc7fe56a33b5904944bbb1c97fa78431ad78663c419700c7584b63bfedc5a0c4868332ac9c19f8b5b6532db577b148e9aa83095c5777d9ff48f81a91a9e1315bb96e7fea285d20ddf48b9721b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001dacec14c86000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082310afde8b88b61aa3582bf037b7a6bb4f5f3b46b3c6994ed52dc6b3d9fec8be06b86897dc1ab4c122e13f559c6dfa4f7e06f41af2ebdc7fe56a33b5904944bbb1c97fa78431ad78663c419700c7584b63bfedc5a0c4868332ac9c19f8b5b6532db577b148e9aa83095c5777d9ff48f81a91a9e1315bb96e7fea285d20ddf48b9721b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2a733823cebd188e80959118cef7f475676556e5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2a733823cebd188e80959118cef7f475676556e5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 25065949
  to: 25065949
  min: 1
  has: "000000000000000000000000000000000000000000000000000000d84aa24597"
  says: "owner 0xdc103fc4 paid 928,965 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 26028460
  to: 26028460
  min: 1
  has: "00000000000000000000000000000000000000000000000000000079a43300a0"
  says: "owner 0xdc103fc4 paid 522,446 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 25802778
  to: 25802778
  min: 1
  has: "0000000000000000000000000000000000000000000000000000006cec1a2405"
  says: "owner 0xdc103fc4 paid 467,818 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 24370136
  to: 24370136
  min: 1
  has: "0000000000000000000000000000000000000000000000000000006ceb863871"
  says: "owner 0xdc103fc4 paid 467,808 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 26571769
  to: 26571769
  min: 1
  has: "000000000000000000000000000000000000000000000000000000639d8f576c"
  says: "owner 0xdc103fc4 paid 427,845 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 25793105
  to: 25793105
  min: 1
  has: "000000000000000000000000000000000000000000000000000000610b64b51d"
  says: "owner 0xdc103fc4 paid 416,803 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-7
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 24424379
  to: 24424379
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005fbd5ee84d"
  says: "owner 0xdc103fc4 paid 411,199 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-8
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000dc103fc408a66b926f06a25ae4dd61aa6571f73e", "0x0000000000000000000000002a733823cebd188e80959118cef7f475676556e5"]
  from: 25320999
  to: 25320999
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005b7e487fbc"
  says: "owner 0xdc103fc4 paid 392,961 USDT into the Safe"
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,039,283 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2a733823cebd188e80959118cef7f475676556e5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x2a733823cebd188e80959118cef7f475676556e5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x2a733823cebd188e80959118cef7f475676556e5: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $1,365,935
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,038,716 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0xdc103fc4 paid in 3,642,884 USDC and 392,961 USDT (checks paid-by-owner). At the block's prices that is worth about $4.0M, more than the $3.4M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
