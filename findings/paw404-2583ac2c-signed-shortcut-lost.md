---
id: paw404-2583ac2c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and has no ERC-1271 selector; the holder's direct erc20Approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  name: Paw404
  code: verified
  code_url: https://etherscan.io/address/0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98b2f593d84b22fcdacdcd7d21834c0d83296593'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask holders whose accounts will take real code to call erc20Approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: contract Paw404 is
  says: the contract declaration
  line: 1473
  for:
  - name
- id: permit
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: function permit(
  says: the whole permit function
  lines:
  - 1066
  - 1119
  for:
  - evidence-1
- id: permith
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: function permit(
  says: permit header
  line: 1066
  for:
  - action
  - justification
  - what
- id: sig
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: address recoveredAddress = ecrecover(
  says: permit recovers with ecrecover
  line: 1088
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: recoveredAddress != owner_
  says: permit rejects a recovered address that differs from the owner argument
  line: 1112
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: allowance[recoveredAddress][spender_] = value_;
  says: permit writes the allowance of the recovered address
  line: 1116
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: function erc20Approve(
  says: erc20Approve header
  line: 921
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dact
  source: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  file: contracts/standard/Contract.sol
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve writes the caller's allowance
  line: 929
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e'
  fn: totalSupply()(uint256)
  says: total supply reads 10000000000000000000000
  is: 10000000000000000000000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x2583ac2c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and has no ERC-1271 selector; the holder''s
    direct erc20Approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecover (l.1088), owner comparison (l.1112), allowance write (l.1116), erc20Approve (l.921-929), absent 1626ba7e and totalSupply value are each backed by their own check."
  claims: "b9781e0172f85eff9bddc67fd7b9b77ab2d0e38b875f48c233015cf222e04617"
related: []
---

## What happens

permit recovers the signer with ecrecover and rejects a result that differs from the owner argument. The holder's own erc20Approve call writes the allowance too. Total supply reads 10000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e#code) recovers with ecrecover, compares to the owner and writes the allowance.
- [erc20Approve](https://etherscan.io/address/0x2583ac2ce30658a1437a3c39a26a9d149eb4a91e#code) writes the caller's allowance.

## Reviewer notes

### Mechanism

permit (permit, permith) recovers with ecrecover (sig), rejects a recovered address unequal to owner_ (cmp) and writes the allowance (act); erc20Approve (direct, dact) is the direct twin; no 1626ba7e selector (noerc).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
