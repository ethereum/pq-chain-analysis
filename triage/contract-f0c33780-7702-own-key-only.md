---
id: contract-f0c33780-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this entry-point logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xf0c33780f7e35e6920807a2232bd11dc479d1e02"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0c33780f7e35e6920807a2232bd11dc479d1e02#code
  proxy_of: 
  copies: 15
  family: '0x640ccd7b5399b84f7d6a0f545a867f885483283fcd86cef7cdd9f719482026e4'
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
  code: "0xf0c33780f7e35e6920807a2232bd11dc479d1e02"
  is: "delegation"
  target: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  is: "contract"
  bytes: 3330
  says: "the delegate is a 3330-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  has: "0390fd5b3073ffffffffffffffffffffffffffffffffffffffff1661030961030287875f54886104f256"
  says: "the signed path passes the account's own address to the signature check"
  for:
  - what
  - evidence-1
- id: "self"
  bytecode: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  has: "5050565b33301480159061039a57"
  says: "the call path goes on only when the caller is the account itself or the EntryPoint"
  for:
  - what
  - evidence-1
- id: "ep"
  bytecode: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  has: "81565b5f336f71727de22e5e9d8baf0edac6f37da032146101a857"
  says: "the validation path checks the caller against the stored EntryPoint"
  for:
  - notes
- id: "prec"
  bytecode: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-exec"
  selector: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  fn: "execute((address,uint256,bytes)[])"
  says: "the delegate has a batch entry point"
  for:
  - what
  - notes
- id: "sel-validate"
  selector: "0x1aa0a3b487a5420141210c7e77a081df62a1a4e2"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)"
  says: "the delegate validates ERC-4337 operations"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xf0c33780f7e35e6920807a2232bd11dc479d1e02"
  is: "200000000000000"
  says: "the account holds 0.0002 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xf0c33780f7e35e6920807a2232bd11dc479d1e02"
  is: 3
  says: "the account has sent 3 transactions"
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

This account delegates through EIP-7702 to account logic that runs calls only when the account calls itself or the EntryPoint does, and validates signatures by recovering the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x1aa0a3b487a5420141210c7e77a081df62a1a4e2#code) accepts only the account itself or the stored EntryPoint as caller, and checks signatures against the account's own address.
- This [account](https://etherscan.io/address/0xf0c33780f7e35e6920807a2232bd11dc479d1e02) delegates to that code, has sent 3 transactions and holds 0.0002 ETH.

## Reviewer notes

### Mechanism

The delegate (3,330 bytes, no verified source) has two value-moving entry points. execute((address,uint256,bytes)[]) goes on only when the caller is ADDRESS or the stored EntryPoint (0x71727de2...a032). validateUserOp checks the caller against the EntryPoint and recovers the operation's signer through the 0x01 precompile, comparing it with ADDRESS. A digest helper and nonce() are views. No stored key and no ERC-1271 call stand beside the recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code no entry point can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (15) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
