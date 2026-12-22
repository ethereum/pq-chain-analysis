---
id: soup-28cfe98c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder's direct approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  name: Soup
  code: verified
  code_url: https://etherscan.io/address/0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x10c2e8dd13074b1058d6d99672d288a227443192'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 24
  has: contract Soup is
  says: the contract is Soup
  for:
  - name
- id: permit
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  lines:
  - 443
  - 475
  has: function permit(
  says: the whole permit function
  for:
  - what
- id: permith
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 443
  has: function permit(
  says: permit header
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 472
  has: require(owner == ecrecover(digest, v, r, s)
  says: permit requires the owner to equal the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: pact
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 473
  has: _allowedFragments[owner][spender] = value;
  says: permit stores the amount for the owner's spender
  for:
  - evidence-1
- id: approve
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 399
  has: function approve(address spender, uint256 value)
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  file: project:/contracts/soup.sol
  line: 400
  has: _allowedFragments[msg.sender][spender] = value;
  says: approve stores the amount for the caller's spender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd'
  fn: totalSupply()(uint256)
  is: 2038496626036204813173390
  says: total supply reads 2038496626036204813173390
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
- who: r-0x28cfe98c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (soup.sol:443,472-473) requires owner == ecrecover, no 1626ba7e in runtime; approve (399-400) is the direct twin; no guard closes permit (grep: no pause/cap/window), matching accepted PQ-19 precedent."
  claims: "26ef06ce601b62854b5d96f8cbe49c9f3b668b68524452b6cdd8a4b5f9c4d260"
related: []
---

## What happens

permit requires the owner argument to equal the ecrecover result. The holder's own approve call stores the amount for a spender. Total supply reads 2038496626036204813173390.

## Evidence

- [permit](https://etherscan.io/address/0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd#code) requires owner == ecrecover(...) and then stores the amount for the spender.
- [approve](https://etherscan.io/address/0x28cfe98c33b8a8bb5f5ac5068a95d9db6bee5ffd#code) stores the amount for the caller's spender.

## Reviewer notes

### Mechanism

permit (permith, permit) compares the owner argument with the ecrecover result (cmp) and stores the amount (pact); the runtime has no 1626ba7e selector (noerc); approve (approve, appr) is the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
