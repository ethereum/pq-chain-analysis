---
id: contract-bf783fa7-7702-own-key-only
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
  address: '0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723#code
  proxy_of: null
  copies: 3
  family: '0x2ff3c9076722f2c588813670b26a7537c3aeba3562c0877e4287a3945d08fdc2'
  upgradeable: null
  admin: null
value:
  usd: 0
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
  code: '0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723'
  is: delegation
  target: '0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03'
  says: the account's code is an EIP-7702 delegation to 0xbaa66503
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723'
  is: 4
  says: the account's transaction nonce is 4
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723'
  is: '57397509184588'
  says: the account holds 0.000057 ETH
  for:
  - evidence-2
- id: impl
  code: '0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03'
  is: contract
  bytes: 6922
  says: the delegate is a 6,922-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03'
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
  bytecode: '0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03'
  has: 163003610f7157
  says: a recovered address is compared with the account's own address
  for:
  - evidence-1
  - justification
  - what
- id: self2
  bytecode: '0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03'
  has: 16300361109e5760207f1626ba7e
  says: isValidSignature returns its magic value only when the signer is the account itself
  for:
  - evidence-1
  - justification
  - what
---



## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/36ef36d4af8f34927ff2fc8d7a2afa19500f03f95bdb7285db6a6fe60e71b32d.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0xbf783fa7afd09d8ae3ef5c5019ba8f1048ccb723) delegates to this logic, has nonce 4 and holds 0.000057 ETH.

## Reviewer notes

### Mechanism

The decompiled validateUserOp helper and isValidSignature both recover a signer and compare it with address(this). The inheritance module and DelegationManager work only while the account keeps its delegation or need its own signature (reader-29's reading of this code). No stored key or other signer replaces the account's own key. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- value.usd rounds to 0; the account still holds 0.000057 ETH.
- At block 26,668,129: the account's code is an EIP-7702 delegation to 0xbaa66503f6e444beb8f9a46d7366eb6845bc5f03; the delegate's runtime code is 6,922 bytes. The account has nonce 4 and holds 0.000057 ETH.
- Accounts on this delegate: 3 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority). 0 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the account card contract-44b3564d-7702-own-key-only and reader-29 read the same code: both signature paths compare the recovered address with the account itself.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: found by task #3824 from public Xatu type-4 authorizations since 2026-10-20; scaffolded by tools/new_finding.py at block 26,668,129; the logic is read from #3733's decompiled code and the earlier account cards of the same code.
