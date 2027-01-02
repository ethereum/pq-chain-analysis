---
id: safe-2a733823-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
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
  usd: 3404690
  whose: mixed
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
- id: holds-2
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a733823cebd188e80959118cef7f475676556e5"]
  is: 2849763772
  says: "the Safe holds 28.50 WBTC"
  for: [what, notes]
- id: taken-2
  call: "0x2a733823cebd188e80959118cef7f475676556e5"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000000a9dbf1bc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cbf4a597fb053f87153c31bc4289cee14ff9232acfad146bf0ef1173cdaffd7722e8213aaa2512aed8858467a87e3b6baa5e7a4e7baf4f78bc72cc911930ffa81c33af3b82be86878ccd1a098c5a8922de65b2e999bfef12aa9f44abe4fee0d05f128e88531b6732c5a8365d0b33c683b691d5b393e31de5dfae3ef325db4f7af11b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2a733823cebd188e80959118cef7f475676556e5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 28.50 WBTC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  fn: "ownerOf(uint256)(address)"
  args: [1419773]
  is: "0x2a733823cebd188e80959118cef7f475676556e5"
  says: "the Safe owns Uniswap position 1419773, one of its two with liquidity"
  for: [what, notes]
- id: position-1418247
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe000000000000000000000000000000000000000000000000000000000015a40700000000000000000000000000000000000000000000000000000060e16b7207000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x2a733823cebd188e80959118cef7f475676556e5"
  is: "0x000000000000000000000000000000000000000000000000000000003352e7d700000000000000000000000000000000000000000000000000000009dd702b5e"
  says: "the Safe can take 8.61 WBTC and 42,370 USDC out of its Uniswap position 1418247"
  for: [what, notes]
- id: position-1419773
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe000000000000000000000000000000000000000000000000000000000015a9fd000000000000000000000000000000000000000000000000000000528489f37e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x2a733823cebd188e80959118cef7f475676556e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000638ee307fc"
  says: "the Safe can take 427,599 USDC out of its Uniswap position 1419773"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 plain-key Safe, no module or guard; taken, refused, one-short and swap-run ok; name and code settle; whose=mixed fits (owners paid in $6.3M, $828k unidentified); MEDIUM holds."
  claims: "43532b928c88c3f6a3a314b5370e81e87c6b0e3dff94d0e85b899c3c5e3d969c"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Exactly two of its 15 Uniswap positions have liquidity; decreaseLiquidity gives 8.61 WBTC + 42,370 USDC and 427,599 USDC, about $0.88M. Singleton 1.4.1 asks the legacy selector. mixed holds."
  claims: "4e8f08a0ac03a4f9228c67c8dd2cd9cf68c98e74b3d183230a432ac6e43cc24c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $3,404,690 equals the tool's figure (verify --value, deposits net of debt); aEthUSDC $2.04M on deposit plus WBTC $1.37M; changed text matches; nothing else changed."
  claims: "8e9f12cdf573565ea8e933ebe8a1aa7f7e523bfc0d33daa9386cfcc47b70ea80"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,039,283 aEthUSDC, 28.50 WBTC and Uniswap positions worth $0.9M.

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
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $3,404,690, of it $2,038,755 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,039,283 aEthUSDC ($2.0M), 28.50 WBTC ($1.4M), Uniswap positions worth $0.9M ($0.9M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $6.3M and took out $2.6M. Other accounts left $828k, the largest 0x21a31ee1 with $514k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: a check of what the Uniswap positions pay out added (#6966).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
