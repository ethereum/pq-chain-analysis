---
id: contract-e453cee1-7702-own-key-only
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
  address: "0xe453cee19a836f3e94ee100556609c1118a366a3"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe453cee19a836f3e94ee100556609c1118a366a3#code
  proxy_of: 
  copies: 17
  family: '0x5e0143c54203102b2a7b58fa81dffe14f6dcb7755f350000e775275b2d5420f0'
  upgradeable: 
  admin: 
value:
  usd: 140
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
  code: "0xe453cee19a836f3e94ee100556609c1118a366a3"
  is: "delegation"
  target: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  is: "contract"
  bytes: 5912
  says: "the delegate is a 5912-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461066f57"
  says: "the signed batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "self"
  bytecode: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  has: "60603073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461021557"
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  has: "6001868285856040515f81526020016040526040516103d4949392919061138c565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-batch"
  selector: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  fn: "executeBatch((address,uint256,bytes,uint256)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: "sel-signed"
  selector: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  fn: "executeBatch((address,uint256,bytes,uint256)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "sel-tx"
  selector: "0xa2e57571ed38a8007d4b06f2423664d518acb2b2"
  fn: "executeTransaction(address,uint256,bytes,uint256)"
  says: "the delegate has a single-call entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xe453cee19a836f3e94ee100556609c1118a366a3"
  is: "89651048250686955"
  says: "the account holds 0.089651 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xe453cee19a836f3e94ee100556609c1118a366a3"
  is: 20
  says: "the account has sent 20 transactions"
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

- The [delegate's code](https://etherscan.io/address/0xa2e57571ed38a8007d4b06f2423664d518acb2b2#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0xe453cee19a836f3e94ee100556609c1118a366a3) delegates to that code, has sent 20 transactions and holds 0.089651 ETH.

## Reviewer notes

### Mechanism

The delegate (5,912 bytes, no verified source) has three value-moving entry points. executeBatch((address,uint256,bytes,uint256)[]) compares the caller with ADDRESS and reverts otherwise. executeBatch((address,uint256,bytes,uint256)[],bytes) and executeTransaction(address,uint256,bytes,uint256) recover the signer through the 0x01 precompile and go on only when it equals ADDRESS. No stored key and no ERC-1271 call stand beside these comparisons. Read from a disassembly: the only CALL is inside the batch after the guards, the only STATICCALL is the recovery, and there is no DELEGATECALL, CREATE or SELFDESTRUCT. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code no entry point can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (17) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
