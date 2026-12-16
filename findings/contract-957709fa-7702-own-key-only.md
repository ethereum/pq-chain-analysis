---
id: contract-957709fa-7702-own-key-only
format: 2
title: Signed requests to this account logic need the account's own key
status: candidate
severity: INFORMATIONAL
justification: A delegated account runs a signed request from its own key; a request signed by another key reverts.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x957709fa636a2da816965b9f0cb3d96d9bec2186'
  code: bytecode
  code_url: https://etherscan.io/address/0x957709fa636a2da816965b9f0cb3d96d9bec2186#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders of accounts delegated to this logic not to move those accounts to real code while they rely
  on its signed requests.
evidence_level: bytecode
checks:
- id: code
  code: '0x957709fa636a2da816965b9f0cb3d96d9bec2186'
  is: contract
  bytes: 5357
  says: the address holds 5,357 bytes of runtime code that no explorer has verified
  for:
  - evidence-1
- id: sel
  selector: '0x957709fa636a2da816965b9f0cb3d96d9bec2186'
  fn: executeWithSig((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the runtime code has an entry for a signed batch request
  for:
  - evidence-1
- id: own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: executeWithSig((address,uint256,bytes)[],uint256,uint256,bytes)(bytes[])
  args:
  - []
  - 0
  - 1099511627776
  - '0xe8fe0275f1e59b90ffa26eff611397bb0124a4ffa8293597964a1ab236be1b44752841eec4957d385de69935fe419371d97398ab6a6763fab85767ff43c389cb1c'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100957709fa636a2da816965b9f0cb3d96d9bec2186'
  is: []
  says: on a throwaway account given a delegation to this code, a request signed by that account's own key runs
    and returns an empty result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: executeWithSig((address,uint256,bytes)[],uint256,uint256,bytes)(bytes[])
  args:
  - []
  - 0
  - 1099511627776
  - '0x6ea9cfbcfa51ebf774cf7177d292ed1461f45643b468aa613d38599734d7ca34795475405ab818316ab51d3956b2537c658c29fb6170973fdc0ac649c15490391c'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100957709fa636a2da816965b9f0cb3d96d9bec2186'
  reverts_with: '0x5cd5d233'
  says: the same call with the same digest signed by a different key reverts with the code's bad-signature error
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x957709fa636a2da816965b9f0cb3d96d9bec2186'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x957709fa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1/evidence-1: the own-key call uses an empty batch, so it shows the signature passes, not that
    calls run (minor)'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and other differential calls (same args, only the signature differs) show the own-key request runs and the other key's reverts; every sentence is within what they read."
  claims: "e027b70dca286af0d3d9c6e2a10f4d65bc8238ef84f4dd5cdce073fecf742e9c"
related: []
---

## What happens

On a test account given a delegation to this code, a signed batch request from the account's own key runs and one signed by another key reverts.

## Evidence

- [Runtime code](https://etherscan.io/address/0x957709fa636a2da816965b9f0cb3d96d9bec2186#code): a request signed by the test account's own key runs.
- [Runtime code](https://etherscan.io/address/0x957709fa636a2da816965b9f0cb3d96d9bec2186#code): the same request signed by another key reverts.

## Reviewer notes

### Mechanism

Check sel finds the signed-request entry in the runtime code. Checks own and other call it on a throwaway account given a delegation to this code, with the same request and digest signed by the account's key and by another key: the first runs, the second reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the runtime code holds no isValidSignature selector (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
