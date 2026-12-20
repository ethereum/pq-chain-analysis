---
id: contract-accf6469-7702-own-key-only
format: 2
title: Account's own-key-only delegate logic locks its funds as real code
status: candidate
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-20
block: 26668129
contract:
  address: '0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2#code
  proxy_of: null
  copies: 6
  family: '0xefbec6536fc2f12f5aed8478065e0f9bb6f826fca6bc9fc83baa36248f58b68a'
  upgradeable: null
  admin: null
value:
  usd: 4325
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a290a0-3954-721a-811d-75f7ec150eb8, Amazon Ergo
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: deleg
  code: '0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2'
  is: delegation
  target: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  says: the account's code is an EIP-7702 delegation to 0x8da00456
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2'
  is: 23
  says: the account's transaction nonce is 23
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2'
  is: '3387792638541753'
  says: the account holds 0.003388 ETH
  for:
  - evidence-2
- id: impl
  code: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  is: contract
  bytes: 6922
  says: the delegate is a 6,922-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 60015afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: self1
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 163003610f7157
  says: a recovered address is compared with the account's own address
  for:
  - evidence-1
  - justification
  - what
- id: self2
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 16300361109e5760207f1626ba7e
  says: isValidSignature returns its magic value only when the signer is the account itself
  for:
  - evidence-1
  - justification
  - what
- id: toksteth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2'
  is: '2773016158793665634'
  says: the account holds 2.773 stETH
  for:
  - evidence-2
---


## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/0b6aa46b9a4d3b5e894200df5303e0e23442acc667af2dc44a4ad66911b9e2e6.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0xaccf6469d2711303b9c3b5f183a7b977af2d0bb2) delegates to this logic, has nonce 23 and holds 0.003388 ETH and 1 priced token.

## Reviewer notes

### Mechanism

The decompiled validateUserOp helper and isValidSignature both recover a signer and compare it with address(this). The inheritance module and DelegationManager work only while the account keeps its delegation or need its own signature (reader-29's reading of this code). No stored key or other signer replaces the account's own key. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- At block 26,668,129: the account's code is an EIP-7702 delegation to 0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0; the delegate's runtime code is 6,922 bytes. The account has nonce 23 and holds 0.003388 ETH and 1 priced token.
- Accounts on this delegate: 6: 5 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority), plus the study's family-richest account, which delegates here. 1 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the account card contract-44b3564d-7702-own-key-only and reader-29 read the same code: both signature paths compare the recovered address with the account itself.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: found by task #3824 from public Xatu type-4 authorizations since 2026-10-20; scaffolded by tools/new_finding.py at block 26,668,129; the logic is read from #3733's decompiled code and the earlier account cards of the same code.
