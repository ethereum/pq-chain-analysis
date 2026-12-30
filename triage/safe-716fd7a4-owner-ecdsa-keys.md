---
id: safe-716fd7a4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x716fd7a421b7eeac5d5c658ddc824656e3e0f526#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 355194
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
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  fn: "getOwners()(address[])"
  is: ["0xe01b54b104f53a134fd31959231bdb56320c5f57", "0xe5579f2203c4878f3252d8238fe292388ccffdad", "0xcfc0ce815c457a5f02309e5fcb5ba640fea2900d", "0x1c2bdf67b5b49dda4f6c6741be82485e619b2f57"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe01b54b104f53a134fd31959231bdb56320c5f57"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe5579f2203c4878f3252d8238fe292388ccffdad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcfc0ce815c457a5f02309e5fcb5ba640fea2900d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1c2bdf67b5b49dda4f6c6741be82485e619b2f57"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  fn: "nonce()(uint256)"
  is: 536
  says: "the Safe has run 536 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"]
  is: 1565854623853
  says: "the Safe holds 1,565,855 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000016c9435686d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f3c9af728409fe486639eddee28e8ee171534fa2e7121ec1e8472e1cf2a89887770bf18d0ba28ff9159ae9418a8ad4e073ec95c159d06c3183164681cb4b16841c3bfa0573a1b87c94ec28d13f2c9fc057d54f4e37a6b9a677d8f9c0aa71d36934563617df8d28208f9d20d2928e0bc57e6db78910112faf15e48a247e573ca4811b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000016c9435686d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f3c9af728409fe486639eddee28e8ee171534fa2e7121ec1e8472e1cf2a89887770bf18d0ba28ff9159ae9418a8ad4e073ec95c159d06c3183164681cb4b16841c3bfa0573a1b87c94ec28d13f2c9fc057d54f4e37a6b9a677d8f9c0aa71d36934563617df8d28208f9d20d2928e0bc57e6db78910112faf15e48a247e573ca4811b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000016c9435686d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f3c9af728409fe486639eddee28e8ee171534fa2e7121ec1e8472e1cf2a89887770bf18d0ba28ff9159ae9418a8ad4e073ec95c159d06c3183164681cb4b16841c3bfa0573a1b87c94ec28d13f2c9fc057d54f4e37a6b9a677d8f9c0aa71d36934563617df8d28208f9d20d2928e0bc57e6db78910112faf15e48a247e573ca4811b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e01b54b104f53a134fd31959231bdb56320c5f57000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x716fd7a421b7eeac5d5c658ddc824656e3e0f526"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e01b54b104f53a134fd31959231bdb56320c5f57000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5579f2203c4878f3252d8238fe292388ccffdad", "0x000000000000000000000000716fd7a421b7eeac5d5c658ddc824656e3e0f526"]
  from: 23526329
  to: 23526329
  min: 1
  has: "00000000000000000000000000000000000000000000000000000074cdfb3a00"
  says: "owner 0xe5579f22 paid 501,672 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5579f2203c4878f3252d8238fe292388ccffdad", "0x000000000000000000000000716fd7a421b7eeac5d5c658ddc824656e3e0f526"]
  from: 23526379
  to: 23526379
  min: 1
  has: "000000000000000000000000000000000000000000000000000000746a5bfd21"
  says: "owner 0xe5579f22 paid 500,001 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5579f2203c4878f3252d8238fe292388ccffdad", "0x000000000000000000000000716fd7a421b7eeac5d5c658ddc824656e3e0f526"]
  from: 23526372
  to: 23526372
  min: 1
  has: "000000000000000000000000000000000000000000000000000000746a528800"
  says: "owner 0xe5579f22 paid 500,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5579f2203c4878f3252d8238fe292388ccffdad", "0x000000000000000000000000716fd7a421b7eeac5d5c658ddc824656e3e0f526"]
  from: 23526337
  to: 23526337
  min: 1
  has: "000000000000000000000000000000000000000000000000000000746a528800"
  says: "owner 0xe5579f22 paid 500,000 USDC into the Safe"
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,565,855 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x716fd7a421b7eeac5d5c658ddc824656e3e0f526#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x716fd7a421b7eeac5d5c658ddc824656e3e0f526) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x716fd7a421b7eeac5d5c658ddc824656e3e0f526: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 132.65 ETH + 4 priced tokens = $355,194
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,565,419 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0xe5579f22 paid in 2,001,673 USDC (checks paid-by-owner). At the block's prices that is worth about $2.0M, about as much as the $1.9M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
