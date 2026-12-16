---
id: rink-260af7e4-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit from a holder whose account takes real code is refused; the holder's direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  name: RINK
  code: verified
  code_url: https://etherscan.io/address/0x260af7e4452e3085fac5a19fe46677a683d99e84#code
  copies: 1
  upgradeable: 'no'
  admin: '0x70ea38bea29b5bca3ed859d301feb84b51236f9c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: cname
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 1320
  has: contract RINK is
  says: the contract is declared RINK
  for:
  - name
- id: permit
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  lines:
  - 1358
  - 1369
  has: function permit(
  says: the whole permit function
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 1367
  has: require(owner == _recover(digest, v, r, s)
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 1368
  has: _approve(owner, spender, value);
  says: permit then approves
  for:
  - justification
  - what
- id: recover
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  lines:
  - 1371
  - 1396
  has: function _recover(
  says: the whole recovery function
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 1390
  has: address signer = ecrecover(
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: nodirect1271
  bytecode: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime
  for:
  - justification
  - what
- id: dirhdr
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 393
  has: function approve(address spender, uint256 amount)
  says: the direct approve function
  for:
  - action
  - justification
  - what
- id: diract
  source: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  file: RINK.sol
  line: 394
  has: _approve(_msgSender(), spender, amount);
  says: approve acts for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x260af7e4452e3085fac5a19fe46677a683d99e84'
  fn: totalSupply()(uint256)
  is: '320000000000000000000000000'
  says: total supply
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
- who: r-0x260af7e4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit from a holder whose account takes real code is refused; the holder''s
    direct approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (RINK.sol:1367) requires owner == _recover(...), which uses ecrecover (1390); no 1626ba7e in runtime; approve (393-394) acts for the caller; totalSupply read."
  claims: "1af17fec340c17c8833f4e088e3f3c2330e3230209cfe1896f8cacb1fd6b8a69"
related: []
---

## What happens

The permit function recovers the signer with ecrecover and requires it to equal the owner, then approves. It has no ERC-1271 branch. The holder's direct approve call still works. Total supply reads 320000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x260af7e4452e3085fac5a19fe46677a683d99e84#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

permit (check permit) calls the recovery function (check recover, ecr) and requires the result to equal the owner (check cmp), then approves (check appr). The direct approve (checks dirhdr, diract) needs no signature. nodirect1271 reads no 1626ba7e in the runtime.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: none in the whole of permit and the recovery function (checks permit, recover) and no 1626ba7e selector in the runtime (check nodirect1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
