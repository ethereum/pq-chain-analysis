---
id: contract-c60229bc-wallets-fixed-signers
format: 2
title: Multisig wallet locks if two of its three owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; no function replaces an owner, so funds must
  leave first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  code: bytecode
  code_url: https://etherscan.io/address/0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any funds to a new wallet before two of the owners move their accounts to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 600183601b8c8c858181
  says: pushes the ecrecover precompile address 1 and adds 27 to each v before recovering a signature
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 855afa
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
- id: sig-message
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 19457468657265756d205369676e6564204d6573736167653a
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - evidence-1
- id: invalid
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 696e76616c6964207369676e617475726573
  says: a failed signature check reverts with 'invalid signatures'
  for:
  - notes
- id: no-1271
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: fn-spend
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: spend(address,uint256,uint8[],bytes32[],bytes32[])
  says: the wallet has a signed ETH spend
  for:
  - what
- id: fn-erc20
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: the wallet has a signed token spend
  for:
  - what
- id: fn-any
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: spendAny(address,uint256,uint8[],bytes32[],bytes32[],bytes)
  says: the wallet has a signed arbitrary call
  for:
  - what
- id: no-add
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: addOwner(address)
  absent: true
  says: no addOwner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-remove
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-replace
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-change-req
  selector: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: changeRequirement(uint256)
  absent: true
  says: no function changes the threshold
  for:
  - action
  - evidence-2
- id: owners
  call: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: getOwners()(address[])
  is:
  - '0xdb69295463cbd76ba6cdf98bc61d2be0eab5c8cf'
  - '0xedec8f84185c4652081d7e00dadae118d0d89793'
  - '0x365b9a2c0a9a9bf86caa08514e6efce2c2a991e6'
  says: the wallet's three owners
  for:
  - evidence-1
  - what
- id: required
  call: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: spend-nonce
  call: '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  fn: getSpendNonce()(uint256)
  is: 0
  says: no signed spend has ever succeeded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: owner1-code
  code: '0xdb69295463cbd76ba6cdf98bc61d2be0eab5c8cf'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: owner2-code
  code: '0xedec8f84185c4652081d7e00dadae118d0d89793'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: owner3-code
  code: '0x365b9a2c0a9a9bf86caa08514e6efce2c2a991e6'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: owner1-nonce
  nonce: '0xdb69295463cbd76ba6cdf98bc61d2be0eab5c8cf'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - notes
- id: owner2-nonce
  nonce: '0xedec8f84185c4652081d7e00dadae118d0d89793'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - notes
- id: owner3-nonce
  nonce: '0x365b9a2c0a9a9bf86caa08514e6efce2c2a991e6'
  is: 0
  says: owner 3 has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c60229bc, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (disassembly): every signed path needs 2 distinct owners'' ECDSA signatures
    recovered with all gas; the caller never counts; only the spend nonce is written, so owners and threshold are
    fixed; no ERC-1271. No ETH, spend nonce 0, owners have no code. Locks once two owners move to real code: migration
    notice PQ-17 INFORMATIONAL, re-rated from HIGH. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: 2-of-3 distinct owners via ECDSA with all gas, only the spend nonce written, no 1271"
  claims: "dfba1dff23fb0b5c0968327965c27e4647e7187253daabe956615fef225f47c5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet sends ETH, tokens or any call when two of its three fixed owner keys sign with ECDSA. No function replaces an owner: if two owners move their accounts to real code, it can no longer spend. An EIP-7702 delegation keeps working. It holds no ETH and has never spent.

## Evidence

- The [contract code](https://etherscan.io/address/0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732#code) recovers each signature with ECDSA and needs two of its three owners.
- The [code](https://etherscan.io/address/0xc60229bcf43d5ec5e6abf31a7d202f9ea355b732#code) has no function to add, remove or replace an owner, and no ERC-1271 check for owners with code.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Storage: slot 0 the isOwner mapping, slot 1 the owners array (3), slot 2 required (2), slot 3 spendNonce (0). spend, spendERC20, spendAny and a fourth function (0x15964862, transferFrom then a call to an address it is given) each build a hash over the wallet's own address, the arguments and spendNonce, prefix it with the Ethereum Signed Message header, and recover every (v+27, r, s) through the precompile at address 1 with all remaining gas (STATICCALL after GAS). The recovered addresses must be distinct owners in the isOwner mapping and at least required of them, else the call reverts with 'invalid signatures'. The only SSTOREs in the runtime code write slot 3 (spendNonce += 1); nothing writes the owners, the mapping or required after deployment. The dispatcher holds eight selectors: the four spend functions, getOwners, getRequired, getSpendNonce and MAX_OWNER_COUNT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call by an owner: CALLER is read only in the receive path, to log an incoming deposit; no spend function counts the caller as a signer.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code, and the two STATICCALLs are the recoveries.
- Ruled out: an owner setter: addOwner, removeOwner, replaceOwner and changeRequirement selectors are absent, and every SSTORE writes slot 3 only.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs forward all remaining gas (GAS opcode), so nothing breaks at activation by itself.
- Ruled out: keys already with code: the three owners have no code and a nonce of 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: not in use: the wallet is deployed and initialized with its owners, though it holds no ETH and its spendNonce is 0; no copies or dependents were listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
