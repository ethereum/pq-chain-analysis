---
id: contract-ba01249b-7702-own-key-only
format: 2
title: "Fee collector's funds lock if it takes this logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba01249b727d26a74a15410bfba4e1813af5238f#code
  proxy_of: 
  copies: 1
  family: '0x677a3ee9ead11f8e2d2ee2cf345b425044c0d9d00a24008bcebae89f3639c418'
  upgradeable: 
  admin: 
value:
  usd: 11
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
  code: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: "delegation"
  target: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  is: "contract"
  bytes: 9002
  says: "the delegate is a 9002-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  has: "30610957565b936001600160a01b031690565b6001600160a01b0384161490816112d457"
  says: "the initializer compares the recovered signer with the account itself"
  for:
  - what
  - evidence-1
- id: "role-call"
  call: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  data: "0x1a695230000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f"
  says: "transfer(token) from another address reverts with the AccessControl error"
  for:
  - what
  - evidence-1
- id: "sel-transfer"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "transfer(address)"
  says: "the delegate moves tokens through transfer(address)"
  for:
  - what
  - notes
- id: "sel-ether"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "transferEther()"
  says: "the delegate moves ETH through transferEther()"
  for:
  - what
  - notes
- id: "sel-init"
  selector: "0x98ac531df680f5354e0242f59862f298ccf8e775"
  fn: "initialize(address,uint256,bytes)"
  says: "the delegate has the signed initializer"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: "7141867559244976"
  says: "the account holds 0.007142 ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xba01249b727d26a74a15410bfba4e1813af5238f"
  is: 18
  says: "the account has sent 18 transactions"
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

This account delegates through EIP-7702 to fee-collector logic whose initializer recovers the account itself and grants the admin role to the account only. As real code its own key recovers nothing and it cannot send transactions, so the funds it holds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x98ac531df680f5354e0242f59862f298ccf8e775#code) compares the recovered initializer with the account itself and gives the admin role only to the account.
- This [account](https://etherscan.io/address/0xba01249b727d26a74a15410bfba4e1813af5238f) delegates to that code, has sent 18 transactions and holds 0.007142 ETH.

## Reviewer notes

### Mechanism

The delegate (9,002 bytes, no verified source; same selector set as the verified GlobalFeeCollectorEIP7702) initializes once: it recovers the signer of the initialization data through the 0x01 precompile and requires it to equal ADDRESS, then grants DEFAULT_ADMIN_ROLE to address(this) only. transfer(address) and transferEther() are onlyRole(DEFAULT_ADMIN_ROLE), and every role change is itself onlyRole(DEFAULT_ADMIN_ROLE); no other address holds a role. A call to transfer(token) from another address reverts AccessControlUnauthorizedAccount. No stored key and no ERC-1271 path stand beside the account's own recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot run its initializer or move the funds.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (1) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
