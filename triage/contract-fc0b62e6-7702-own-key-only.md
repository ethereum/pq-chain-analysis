---
id: contract-fc0b62e6-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this batch-call logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfc0b62e64c404d3725054a9cddc63da63082c7f3#code
  proxy_of: 
  copies: 13
  family: '0x9631d8add6328564b7886606ad0ba04af3db3d593b8f51f1913864c121fbcd0b'
  upgradeable: 
  admin: 
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: "delegation"
  target: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  is: "contract"
  bytes: 4267
  says: "the delegate is a 4267-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461024857"
  says: "the signed batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "self"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461011257"
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  has: "6001888888886040515f81526020016040526040516106c39493929190611032565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-batch"
  selector: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  fn: "execute((address,uint256,bytes)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: "sel-signed"
  selector: "0xbe15f159dc73592b329801ebaa6ff7df38edf1c4"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: "9428657314007"
  says: "the account holds 0.000009429 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xfc0b62e64c404d3725054a9cddc63da63082c7f3"
  is: 44
  says: "the account has sent 44 transactions"
  for:
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the account calls itself or when the signature recovers the account. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xbe15f159dc73592b329801ebaa6ff7df38edf1c4#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0xfc0b62e64c404d3725054a9cddc63da63082c7f3) delegates to that code, has sent 44 transactions and holds 0.000009429 ETH.

## Reviewer notes

### Mechanism

The delegate (4,267 bytes, no verified source) has two batch entry points. execute((address,uint256,bytes)[]) compares the caller with ADDRESS and reverts otherwise. execute((address,uint256,bytes)[],bytes) recovers the batch's signer through the 0x01 precompile and goes on only when it equals ADDRESS. nonce() is a view. No stored key and no ERC-1271 call stand beside these comparisons. Read from a disassembly: the only CALL is inside the batch after the guards, the only STATICCALL is the recovery, and there is no DELEGATECALL, CREATE or SELFDESTRUCT. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither entry point can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (13) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
