---
id: contract-d12129e1-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this shielded-wallet logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd12129e17c1504f7d580e3f50cd85a75dc502aa8#code
  proxy_of: 
  copies: 7
  family: '0x94ae51b753aab63e1f172bea72ffd834966d3026b4306c5dfac93c473185ebfe'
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
  code: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: "delegation"
  target: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  is: "contract"
  bytes: 17305
  says: "the delegate is a 17305-byte contract"
  for:
  - what
- id: "self"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146103da57"
  says: "the value-moving functions go on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "own"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "3073ffffffffffffffffffffffffffffffffffffffff1661152d8287878080601f0160208091040260200160405190810160405280939291908181526020018383808284375f81840152601f19601f820116905080830192505050505050506119cb565b73ffffffffffffffffffffffffffffffffffffffff161461158357"
  says: "the signed batch passes the account's own address to the signature check"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "6001888888886040515f8152602001604052604051611f079493929190614320565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-multicall"
  selector: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  fn: "multicall(bool,(address,bytes,uint256)[],uint256,bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "sel-transfer"
  selector: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  fn: "transfer(((uint8,address,uint256),address,uint256)[])"
  says: "the delegate has a transfer entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: 1
  says: "the account has sent 1 transactions"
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

This account delegates through EIP-7702 to shielded-wallet logic whose value-moving functions run only on the account's own call, and whose signed batch recovers the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x48cf4b897f64d81212c1423d78a05e828d0ce19d#code) runs its transfer, shield and wrap functions only on the account's own call, and its signed batch only when the signer is the account itself.
- This [account](https://etherscan.io/address/0xd12129e17c1504f7d580e3f50cd85a75dc502aa8) delegates to that code, has sent 1 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The delegate (17,305 bytes, no verified source) is a RAILGUN EIP-7702 delegate. Its value-moving functions (transfer, shield, wrapBase, unwrapBase) require the caller to be the account itself ("RelayAdapt: External call to onlySelf function" otherwise). Its signed batch, multicall(bool,(address,bytes,uint256)[],uint256,bytes), recovers the signer through the 0x01 precompile and goes on only when it equals ADDRESS; the account's self-call from that batch is what reaches the onlySelf functions. adaptImplementation() is itself onlySelf, and the remaining selectors are views (nonce, DOMAIN_SEPARATOR, hashes, railgun, wBase). No stored key and no ERC-1271 call stand beside these checks. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot move funds.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (7) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
