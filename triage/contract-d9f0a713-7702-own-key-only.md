---
id: contract-d9f0a713-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this validator logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd9f0a713c78511aaa98554ab43d2451472b306ff#code
  proxy_of: 
  copies: 14
  family: '0x562c8264d02c6897c6965f96ead730dc6dac83564c9e6beacae1bc528b1ec8ec'
  upgradeable: 
  admin: 
value:
  usd: 8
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
  code: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: "delegation"
  target: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  is: "contract"
  bytes: 2303
  says: "the delegate is a 2303-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "60a01b031630149056"
  says: "the recovery goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "entrypoint"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "4337084d9e255ff0702461cf8895ce9e3b5ff108"
  says: "the delegate names the EntryPoint v0.8 address in its code"
  for:
  - notes
- id: "prec"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "60015afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-validate"
  selector: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)"
  says: "the delegate validates ERC-4337 operations"
  for:
  - what
  - notes
- id: "sel-1271"
  selector: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  fn: "isValidSignature(bytes32,bytes)"
  says: "the delegate answers ERC-1271 signature checks"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: "5187726463173900"
  says: "the account holds 0.005188 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: 13
  says: "the account has sent 13 transactions"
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

This account delegates through EIP-7702 to an ERC-4337 account whose validation and signature checks recover the signer and compare it with the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xb186bee71b0e12d0c6909e50296c349d15441799#code) recovers the signer through the 0x01 precompile and goes on only when it equals the account's own address.
- This [account](https://etherscan.io/address/0xd9f0a713c78511aaa98554ab43d2451472b306ff) delegates to that code, has sent 13 transactions and holds 0.005188 ETH.

## Reviewer notes

### Mechanism

The delegate (2,303 bytes, no verified source) is an ERC-4337 account: validateUserOp checks the caller against the stored EntryPoint (0x4337084d...f108) and recovers the operation's signer through the 0x01 precompile, going on only when it equals ADDRESS; isValidSignature does the same for a hash. Other selectors are the ERC-721/1155 receivers, supportsInterface, the ENTRY_POINT() getter, and three helpers (0x19c0f409, 0x9265bb9d, 0x94430fa5, 0xf0513f6e): one calls a view on a hardcoded helper with no value, one is callable only from the zero address, and none moves value. No stored key and no ERC-1271 call stand beside the recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot authorize anything.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (14) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
