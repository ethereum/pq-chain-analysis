---
id: contract-e7fabc97-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this wallet logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xe7fabc979c133dad6c729428197939df23d4fafb"
  name: 
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d#code
  proxy_of: 
  copies: 1
  family: '0x6e81971d98a9865885caf014c5ceea2a817cdf8bf29f8b59c501433e4c262267'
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
evidence_level: source
checks:
- id: "deleg"
  code: "0xe7fabc979c133dad6c729428197939df23d4fafb"
  is: "delegation"
  target: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  is: "contract"
  bytes: 3859
  says: "the delegate is a 3859-byte contract"
  for:
  - what
- id: "own"
  source: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  file: "forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol"
  line: 45
  has: "return ECDSA.recover(hash, signature) == address(this);"
  says: "the signature check requires the recovery to equal the account itself"
  for:
  - what
  - evidence-1
- id: "self"
  source: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  file: "forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol"
  lines:
  - 50
  - 51
  has: "msg.sender == address(this) || msg.sender == address(entryPoint()),"
  says: "execute runs only on the account's own call or the EntryPoint's"
  for:
  - what
  - evidence-1
- id: "self-2"
  bytecode: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  has: "3e61046b565b333014806106a557"
  says: "the execute path checks the caller against the account itself"
  for:
  - what
  - evidence-1
- id: "sel-exec"
  selector: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  fn: "execute(address,uint256,bytes)"
  says: "the delegate has an execute entry point"
  for:
  - what
  - notes
- id: "sel-validate"
  selector: "0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)"
  says: "the delegate validates ERC-4337 operations"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xe7fabc979c133dad6c729428197939df23d4fafb"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xe7fabc979c133dad6c729428197939df23d4fafb"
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

This account delegates through EIP-7702 to Simple7702Account: its validation and ERC-1271 checks recover the signer and compare it with the account itself, and execute runs only on the account's own call or the EntryPoint's. As real code its own key recovers nothing, so its funds lock.

## Evidence

- The verified [delegate's code](https://etherscan.io/address/0xcdfcd0df607acbc76b60d6ca1ee97c69e9cfff5d#code) accepts a signature only when it recovers the account itself, and runs execute only on the account's own call or the EntryPoint's.
- This [account](https://etherscan.io/address/0xe7fabc979c133dad6c729428197939df23d4fafb) delegates to that code, has sent 1 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The verified delegate (Simple7702Account, 3,859 bytes) checks signatures in validateUserOp and isValidSignature by ECDSA.recover(hash, signature) == address(this); its execute runs only when msg.sender is address(this) or the EntryPoint. No stored key and no ERC-1271 path beside the account's own recovery move value. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot authorize anything.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
