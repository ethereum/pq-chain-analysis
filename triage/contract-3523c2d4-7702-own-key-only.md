---
id: contract-3523c2d4-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this send logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0x3523c2d4a77aad7a872ee47fe2124bcf4eff4005"
  name: 
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999#code
  proxy_of: 
  copies: 24
  family: '0x056756a3ee580aa623f00ca0ca88fe802ac645d2309e04b5c6cde76a32660a94'
  upgradeable: 
  admin: 
value:
  usd: 34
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
  code: "0x3523c2d4a77aad7a872ee47fe2124bcf4eff4005"
  is: "delegation"
  target: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  is: "contract"
  bytes: 3839
  says: "the delegate is a 3839-byte contract"
  for:
  - what
- id: "own-native"
  source: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  file: "EIP7702AccountLogic.sol"
  line: 677
  has: "require(recovered == address(this), \"Invalid signer\");"
  says: "sendNative requires the recovered signer to be the account itself"
  for:
  - what
  - evidence-1
- id: "own-approve"
  source: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  file: "EIP7702AccountLogic.sol"
  line: 692
  has: "require(recovered == address(this), \"Invalid signer\");"
  says: "approveAndSend requires the recovered signer to be the account itself"
  for:
  - what
  - evidence-1
- id: "own"
  bytecode: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461012357"
  says: "the recovery goes on only when it equals the account's own address"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  has: "6001878787876040515f81526020016040526040516105f19493929190610e86565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-native"
  selector: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  fn: "sendNative(address,uint256,bytes)"
  says: "the delegate has a native-transfer entry point"
  for:
  - what
  - notes
- id: "sel-approve"
  selector: "0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999"
  fn: "approveAndSend(address,address,uint256,bytes)"
  says: "the delegate has a token-send entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x3523c2d4a77aad7a872ee47fe2124bcf4eff4005"
  is: "6750975693000"
  says: "the account holds 0.000006751 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0x3523c2d4a77aad7a872ee47fe2124bcf4eff4005"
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

This account delegates through EIP-7702 to send logic that recovers the signer and runs a transfer only when it equals the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The verified [delegate's code](https://etherscan.io/address/0xbcbf09d9fbe5f3d2470a3cd94338150ddba48999#code) requires the recovered signer to equal the account itself in both send functions.
- This [account](https://etherscan.io/address/0x3523c2d4a77aad7a872ee47fe2124bcf4eff4005) delegates to that code, has sent 25 transactions and holds 0.000006751 ETH.

## Reviewer notes

### Mechanism

The verified delegate (EIP7702AccountLogic, 3,839 bytes) has two value-moving functions: sendNative(address,uint256,bytes) and approveAndSend(address,address,uint256,bytes). Both hash the recipient and address(this) with a nonce, recover the signer through ECDSA, and require recovered == address(this) ("Invalid signer"); only then do they transfer. No stored key and no ERC-1271 call stand beside the comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither function can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (24) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
