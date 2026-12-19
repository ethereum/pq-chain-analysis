---
id: fintoch-1fc03ab8-wallets-fixed-signers
format: 2
title: Fintoch wallet owners must move its funds before two of them take real code
status: confirmed
severity: INFORMATIONAL
justification: The three owners are fixed; once two of them move their accounts to real code, nothing can spend.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  name: Fintoch
  project: fintoch
  code: verified
  code_url: https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code
  copies: 3980
  family: bec1df86e699d7156b90d0f9eaf49def
  upgradeable: 'no'
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's USDT to a new wallet with two owners' signatures before a second owner moves its account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  file: Fintoch.sol
  line: 409
  has: addrs[i] = ecrecover(message, vs[i] + 27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: thresh
  source: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  file: Fintoch.sol
  line: 404
  has: require(vs.length >= required);
  says: at least the required number of signatures
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  file: Fintoch.sol
  line: 438
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner
  for:
  - evidence-1
  - what
- id: fixed
  source: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  file: Fintoch.sol
  lines:
  - 213
  - 221
  has: owners = _owners;
  says: owners are set in the constructor
  for:
  - justification
  - what
- id: owners
  call: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  fn: getOwners()(address[])
  is:
  - '0x3a89c96f1bf0550bad6060c76f78a20fb43fd5cc'
  - '0x800a219cb7d17b09a3bd2e1205a3d2bc770872fa'
  - '0x8195a34b3cc69eb3444df66c467edd17631246ed'
  says: three owners stored
  for:
  - action
  - justification
  - what
- id: req
  call: '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  fn: getRequired()(uint256)
  is: '2'
  says: two signatures required
  for:
  - what
- id: o1
  code: '0x3a89c96f1bf0550bad6060c76f78a20fb43fd5cc'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: o2
  code: '0x800a219cb7d17b09a3bd2e1205a3d2bc770872fa'
  is: empty
  says: owner 2 has no code
  for:
  - action
- id: o3
  code: '0x8195a34b3cc69eb3444df66c467edd17631246ed'
  is: empty
  says: owner 3 has no code
  for:
  - action
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f'
  is: '15000000'
  says: the wallet holds 15 USDT
  for:
  - action
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1fc03ab8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Fintoch wallet (15 USDT): three fixed owners, two signatures to spend; no setter. Moved to wallets-fixed-signers,
    PQ-17, INFORMATIONAL: locks once two owners take real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This Fintoch wallet holds 15 USDT and spends only when two of its three owners sign with ECDSA. The owners are set once at deployment and cannot be replaced. Once two owners move their accounts to real code, nothing moves the funds; an EIP-7702 delegation keeps working.

## Evidence

- [_validSignature](https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code) recovers each signature with ecrecover and requires the required count of distinct owners.

## Reviewer notes

### Mechanism

spend, spendERC20, crossChain, liquidatedAssets, setBorrowInfo call _validSignature, toSwap and spendAny call _validSignatureAny (lines 397-430): each requires at least `required` signatures, recovers each with ecrecover (lines 409, 426), and _distinctOwners requires every recovered address to be in isOwner (line 438). isOwner and owners are written only in the constructor (lines 213-221); no function adds or replaces an owner. Any account may submit the transaction; no path accepts an owner's direct call instead of its signature. At the block getOwners() returns three EOAs (no code) and getRequired() is 2, so funds lock once two owners have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,980 addresses run this code.
- Ruled out: an ERC-1271 or direct-call path for owners: none in the source (lines 397-450).
- Ruled out: an owner setter: isOwner is written only at line 218 in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
