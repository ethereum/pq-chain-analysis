---
id: contract-e7494b6a-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this transfer logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xe7494b6a465ef855ea946d7b6c19c02401921bdf"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe7494b6a465ef855ea946d7b6c19c02401921bdf#code
  proxy_of: 
  copies: 13
  family: '0xcf5194819c3f0aafe10b9338b10c49a22b442aa6facd0c66970781d28ae1133a'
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
  code: "0xe7494b6a465ef855ea946d7b6c19c02401921bdf"
  is: "delegation"
  target: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  is: "contract"
  bytes: 2854
  says: "the delegate is a 2854-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  has: "1b03811630146101c657"
  says: "the transfer goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-transfer"
  selector: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  fn: "transfer((address,address,uint256,uint256)[])"
  says: "the delegate has a signed transfer entry point"
  for:
  - what
  - notes
- id: "sel-nonce"
  selector: "0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c"
  fn: "nonce()"
  says: "the delegate exposes its nonce"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xe7494b6a465ef855ea946d7b6c19c02401921bdf"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xe7494b6a465ef855ea946d7b6c19c02401921bdf"
  is: 2
  says: "the account has sent 2 transactions"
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

This account delegates through EIP-7702 to transfer logic that recovers the signer and moves funds only when it equals the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x9b9caddd7168114cbc8f5e75dde71fe7af5f338c#code) recovers the signer through the 0x01 precompile and goes on only when it equals the account's own address.
- This [account](https://etherscan.io/address/0xe7494b6a465ef855ea946d7b6c19c02401921bdf) delegates to that code, has sent 2 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The delegate (2,854 bytes, no verified source) has two signed transfer entry points (0x0924d01b and 0x2685ec69, plus transfer((address,address,uint256,uint256)[])), all built the same way: they hash the transfer list with the nonce, recover the signer through the 0x01 precompile and go on only when it equals ADDRESS; the only CALLs are after that check and the only SSTOREs bump the nonce. nonce() is a view. No stored key and no ERC-1271 call stand beside the comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the transfer functions cannot run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (13) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
