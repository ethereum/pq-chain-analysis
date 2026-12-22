---
id: brandedtoken-22248ed0-rotate-signer-before-migrating
format: 2
title: LGBT Token workers must be replaced before their keys move to real code
status: candidate
severity: INFORMATIONAL
justification: Stake acceptance stops for a worker whose account takes real code; the organization's owner can set
  a new worker.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22248ed0575d8c740154897d6322bc461223379c'
  name: BrandedToken
  code: verified
  code_url: https://etherscan.io/address/0x22248ed0575d8c740154897d6322bc461223379c#code
  copies: 12
  family: 09cf26b934bdc974896da1ef0dea9a94
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new worker key with the organization's setWorker before a worker moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x22248ed0575d8c740154897d6322bc461223379c'
  file: BrandedToken.sol
  line: 1343
  has: return organization.isWorker(ecrecover(typedData, _v, _r, _s));
  says: the signer is recovered with ecrecover and must be a worker of the organization
  for:
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x22248ed0575d8c740154897d6322bc461223379c'
  file: BrandedToken.sol
  lines:
  - 909
  - 930
  has: verifySigner(stakeRequest, _r, _s, _v),
  says: acceptStakeRequest, callable by anyone, requires the worker signature
  for:
  - what
- id: revoke
  source: '0x22248ed0575d8c740154897d6322bc461223379c'
  file: BrandedToken.sol
  line: 1027
  has: stakeRequests[_stakeRequestHash].staker == msg.sender,
  says: revokeStakeRequest lets the staker withdraw a pending stake directly
  for:
  - what
- id: stake-in
  source: '0x22248ed0575d8c740154897d6322bc461223379c'
  file: BrandedToken.sol
  line: 885
  has: valueToken.transferFrom(msg.sender, address(this), _stake),
  says: the value tokens held come from stakers
  for:
  - whose
- id: setworker-owner
  call: '0x23329f142da3c53e31145127333796d8e8634452'
  data: '0xea6790cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e0ff'
  from: '0x2ed9d28017e102d1fccc3b3bb940367bb804df71'
  is: 0x
  says: the organization's owner can set a worker
  for:
  - action
  - justification
- id: setworker-admin
  call: '0x23329f142da3c53e31145127333796d8e8634452'
  data: '0xea6790cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e0ff'
  from: '0xd08db251dcd167d6c34b999d7282cd2014c442bb'
  is: 0x
  says: the organization's admin can set a worker
  for:
  - action
- id: setworker-other
  call: '0x23329f142da3c53e31145127333796d8e8634452'
  data: '0xea6790cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e0ff'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only owner and admin are allowed to call this method.
  says: nobody else can set a worker
  for:
  - justification
- id: owner-eoa
  code: '0x2ed9d28017e102d1fccc3b3bb940367bb804df71'
  is: empty
  says: the organization's owner has no code
  for:
  - justification
- id: admin-eoa
  code: '0xd08db251dcd167d6c34b999d7282cd2014c442bb'
  is: empty
  says: the organization's admin has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-22248ed0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BrandedToken (verified): mints need a worker''s signature, recovered with ecrecover and checked
    by organization 0x23329f14 (no ERC-1271); the active worker 0x7f715eec (no code, expires at block 1e9) can be
    replaced by the organization''s owner or admin with setWorker; stakers revoke pending stakes directly, so liveness.
    Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed and named the worker.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed on the node (ecrecover plus isWorker at line 1343, the accept and revoke paths, and setWorker restricted to the owner and admin, both accounts without code); name() returns \"LGBT Token\", as the title says. INFORMATIONAL PQ-17 migration-notice with liveness impact follows the rules, and the open worker question keeps the card a candidate."
  claims: "c58aa6ab9960062f724cff4d90aec1f2167803e2fddf06d99e944d456c1425fd"
related: []
---

## What happens

This branded token mints to a staker when anyone submits a worker's ECDSA signature on the stake request. A worker whose account takes real code no longer recovers, so its signatures stop accepting stakes; an EIP-7702 delegation keeps working. A staker can still take back a pending stake.

## Evidence

- [verifySigner](https://etherscan.io/address/0x22248ed0575d8c740154897d6322bc461223379c#code) recovers the signer with ecrecover and asks the organization whether it is a worker.

## Reviewer notes

### Mechanism

acceptStakeRequest (line 909) deletes the pending request and requires verifySigner (line 930), which recovers the EIP-712 signature with ecrecover and returns organization.isWorker(recovered) (line 1343). The organization 0x23329f14 answers isWorker; its setWorker and unsetWorker succeed from its owner 0x2ed9d280 and admin 0xd08db251 (both accounts without code) and revert for others. revokeStakeRequest (line 1027) returns a pending stake to its staker by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: verifySigner has none (line 1343).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas.
- Ruled out: locked funds: stakers revoke pending requests directly (line 1027).

### Questions

- Which addresses are active workers of the organization 0x23329f14 at block 26,438,999 (its worker events)? Neither its owner nor its admin is one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
