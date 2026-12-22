---
id: contract-c4790681-7702-own-key-only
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
  address: "0xc4790681ced6113430336528eba3c46459c67516"
  name: 
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62796a096a3a59e03261595309e5755deda8cd52#code
  proxy_of: 
  copies: 1
  family: '0x01eae0a2d17475227411a404aa781ed8f58acd7b095555a11a7db680be17b007'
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
  code: "0xc4790681ced6113430336528eba3c46459c67516"
  is: "delegation"
  target: "0x62796a096a3a59e03261595309e5755deda8cd52"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x62796a096a3a59e03261595309e5755deda8cd52"
  is: "contract"
  bytes: 5929
  says: "the delegate is a 5929-byte contract"
  for:
  - what
- id: "self"
  source: "0x62796a096a3a59e03261595309e5755deda8cd52"
  file: "contracts/Universal.sol"
  line: 53
  has: "require(msg.sender == address(this), \"Invalid authority\");"
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "own"
  source: "0x62796a096a3a59e03261595309e5755deda8cd52"
  file: "contracts/Universal.sol"
  line: 43
  has: "require(signer == address(this), \"Invalid signature\");"
  says: "the signed batch goes on only when the signer is the account itself"
  for:
  - what
  - evidence-1
- id: "own-2"
  bytecode: "0x62796a096a3a59e03261595309e5755deda8cd52"
  has: "565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461066f57"
  says: "the signed batch compares the recovered address with the account itself"
  for:
  - what
  - evidence-1
- id: "self-2"
  bytecode: "0x62796a096a3a59e03261595309e5755deda8cd52"
  has: "60603073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461021557"
  says: "the unsigned batch compares the caller with the account itself"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x62796a096a3a59e03261595309e5755deda8cd52"
  has: "6001868285856040515f81526020016040526040516103d4949392919061139d565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-batch"
  selector: "0x62796a096a3a59e03261595309e5755deda8cd52"
  fn: "executeBatch((address,uint256,bytes,uint256)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: "sel-signed"
  selector: "0x62796a096a3a59e03261595309e5755deda8cd52"
  fn: "executeBatch((address,uint256,bytes,uint256)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xc4790681ced6113430336528eba3c46459c67516"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xc4790681ced6113430336528eba3c46459c67516"
  is: 9
  says: "the account has sent 9 transactions"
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

- The verified [delegate's code](https://etherscan.io/address/0x62796a096a3a59e03261595309e5755deda8cd52#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0xc4790681ced6113430336528eba3c46459c67516) delegates to that code, has sent 9 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The verified delegate (Universal, 5,929 bytes) has three value-moving entry points. executeBatch((address,uint256,bytes,uint256)[]) requires msg.sender == address(this) ("Invalid authority"). executeBatch((address,uint256,bytes,uint256)[],bytes) and executeTransaction(address,uint256,bytes,uint256) recover the signer and require it to equal address(this) ("Invalid signature"). No stored key and no ERC-1271 call stand beside these checks. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code no entry point can run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
