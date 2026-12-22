---
id: contract-6a8699f3-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this signed-send logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0x6a8699f36b40677197994b1cd42b1057d18dee8b"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6a8699f36b40677197994b1cd42b1057d18dee8b#code
  proxy_of: 
  copies: 3
  family: '0x07c85a8bab6ca4959dcfe30e36813e29e8a3243a731805aa502d291a6c4cce96'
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
  code: "0x6a8699f36b40677197994b1cd42b1057d18dee8b"
  is: "delegation"
  target: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  is: "contract"
  bytes: 4554
  says: "the delegate is a 4554-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff16600182868686604051600081526020016040526040516100ff9493929190610c7856"
  says: "the first send passes the account's own address as the expected signer"
  for:
  - what
  - evidence-1
- id: "own2"
  bytecode: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff16600182868686604051600081526020016040526040516105339493929190610c7856"
  says: "the second send passes the account's own address as the expected signer"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  has: "600182868686604051600081526020016040526040516100ff9493929190610c78565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-one"
  bytecode: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  has: "63237625a2"
  says: "the delegate dispatches selector 0x237625a2"
  for:
  - what
  - notes
- id: "sel-two"
  bytecode: "0x63fbcde933ce1930d7d63b3d0f554f2691784473"
  has: "63b99c0712"
  says: "the delegate dispatches selector 0xb99c0712"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x6a8699f36b40677197994b1cd42b1057d18dee8b"
  is: "2561208846000"
  says: "the account holds 0.000002561 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0x6a8699f36b40677197994b1cd42b1057d18dee8b"
  is: 25
  says: "the account has sent 25 transactions"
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

This account delegates through EIP-7702 to signed-send logic that recovers the signer and moves ETH or tokens only when it equals the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x63fbcde933ce1930d7d63b3d0f554f2691784473#code) passes the account's own address as the expected signer of both send functions.
- This [account](https://etherscan.io/address/0x6a8699f36b40677197994b1cd42b1057d18dee8b) delegates to that code, has sent 25 transactions and holds 0.000002561 ETH.

## Reviewer notes

### Mechanism

The delegate (4,554 bytes, no verified source) has two value-moving functions (0x237625a2 and 0xb99c0712): each hashes the transfer with the nonce, recovers the signer through the 0x01 precompile and goes on only when it equals ADDRESS; the only CALLs are after that check (ETH send, ERC-20 transfer). No stored key and no ERC-1271 call stand beside the comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither function can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (3) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
