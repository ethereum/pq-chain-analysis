---
id: contract-88649f47-rotate-signer-before-migrating
format: 2
title: Binance Wallet vault signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the role admin can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88649f4743a758171077b98ee2003f1989b1615a'
  project: binance
  code: bytecode
  code_url: https://etherscan.io/address/0x88649f4743a758171077b98ee2003f1989b1615a#code
  proxy_of: '0x471a8de3eec36775d230070f9704cc86bf0f360d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 622657
  basis: held
activity: {}
impact: liveness
action: Grant ROLE_SIGNER to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x471a8de3eec36775d230070f9704cc86bf0f360d'
  has: 82805260015afa15
  says: the implementation calls the ecrecover precompile (address 1) with GAS before branching on success
  for:
  - evidence-1
  - what
- id: role-signer-n
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: 1
  says: ROLE_SIGNER has exactly one member
  for:
  - evidence-1
  - what
- id: role-signer-m
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - 0
  is: '0x6fa9e206217e6ce7535257e44f03d23acb3044ad'
  says: the one ROLE_SIGNER member is 0x6fa9e206…
  for:
  - what
- id: paused
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: paused()(bool)
  is: true
  says: the vault is paused at the block
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88649f4743a758171077b98ee2003f1989b1615a'
  is: 566270515854
  says: the vault holds about 566,270 USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88649f4743a758171077b98ee2003f1989b1615a'
  is: 56898300274
  says: the vault holds about 56,898 USDC
  for:
  - notes
- id: revoke-signer
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0xd547741f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca400000000000000000000000006fa9e206217e6ce7535257e44f03d23acb3044ad'
  from: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  is: 0x
  says: a call from the ROLE_ADMIN holder to revokeRole(ROLE_SIGNER, 0x6fa9e206…) succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: grant-signer
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0x2f2ff15d2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  is: 0x
  says: the ROLE_ADMIN holder can grant the signer role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-member
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - 0
  is: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  says: the ROLE_ADMIN member is 0xAD1B7C3A…
  for:
  - what
- id: admin-nonce
  nonce: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  min: 1
  says: the ROLE_ADMIN holder is a live EOA that has sent transactions
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88649f47, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Binance Wallet vault signer must be replaced before moving to real code. This paused Binance
    Wallet vault swaps its stablecoins for orders signed with ECDSA by its one ROLE_SIGNER key. If that key''s account
    moves to real code, orders stop until the role admin, a live key, grants the role to a new key. Grant ROLE_SIGNER
    to a new key and revoke the old one before the signer''s account moves to real code. INFORMATIONAL PQ-17 (candidate),
    re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This paused Binance Wallet vault swaps its stablecoins for orders signed with ECDSA by its one ROLE_SIGNER key. If that key's account moves to real code, orders stop until the role admin, a live key, grants the role to a new key.

## Evidence

- The [implementation](https://etherscan.io/address/0x471a8de3eec36775d230070f9704cc86bf0f360d#code) calls the ecrecover precompile, and ROLE_SIGNER has one member.
- The [role admin](https://etherscan.io/address/0x88649f4743a758171077b98ee2003f1989b1615a#code) can revoke the signer role and grant it to another key.

## Reviewer notes

### Mechanism

ERC1967 proxy over unverified UUPS code 0x471a8de3. The swap path recovers an EIP-712 order signer with the ecrecover precompile and requires the ROLE_SIGNER member, 0x6fa9e206, the only one. The ROLE_ADMIN holder 0xad1b7c3a, a live account, can revoke that role and grant it to another key (both succeed in a call at the block). The vault is paused and holds about 566k USDT and 57k USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the order check calls only the ecrecover precompile (bytecode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
