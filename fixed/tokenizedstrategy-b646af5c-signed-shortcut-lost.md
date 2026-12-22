---
id: tokenizedstrategy-b646af5c-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb646af5c5176eb8a3de8c65ba0fb827520644ca7'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xbb51273d6c746910c7c06fe718f30c936170fed0#code
  proxy_of: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  copies: 220
  family: 873b9ba15da43c1e01ff6a1e3fb1e513
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: delegate
  source: '0xb646af5c5176eb8a3de8c65ba0fb827520644ca7'
  file: lib/tokenized-strategy/src/BaseStrategy.sol
  line: 101
  has: '0xBB51273D6c746910C7C06fe718f30c936170feD0'
  says: the strategy delegates its standard functions to this implementation
  for:
  - what
- id: recover
  source: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  file: TokenizedStrategy.sol
  line: 3258
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  file: TokenizedStrategy.sol
  line: 3283
  has: recoveredAddress == owner
  says: the recovered signer must be the share owner
  for:
  - evidence-1
  - what
  - whose
- id: approve-src
  source: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  file: TokenizedStrategy.sol
  lines:
  - 3027
  - 3028
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets an allowance for the caller directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbb51273d6c746910c7c06fe718f30c936170fed0'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xb646af5c5176eb8a3de8c65ba0fb827520644ca7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: last-report
  call: '0xb646af5c5176eb8a3de8c65ba0fb827520644ca7'
  fn: lastReport()(uint256)
  is: '1727789531'
  says: the strategy last reported on 2024-10-01
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b646af5c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Yearn V3-style tokenized strategy (one of 220 addresses of this code; this address only): its
    fallback delegatecalls the constant TokenizedStrategy code, whose permit requires ecrecover to return the owner
    with no ERC-1271 path, and approve sets the caller''s allowance directly. A holder whose account takes real
    code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. Dormant: no
    shares exist at the block, it holds nothing and its last report was in October 2024; it is initialized and not
    shut down, so deposits could resume. The project stays unnamed (only an explorer label). The refuter agreed.
    Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (TokenizedStrategy.sol:3244-3288) requires ecrecover==owner with no ERC-1271 path, while approve (line 3027) sets the allowance by direct call."
  claims: "f8242e368be4198b36d417f34e3720a390decab7f0c2c855378d2346bdab7472"
related: []
---

## What happens

This strategy's shares accept permit, which recovers the holder's ECDSA signature and has no ERC-1271 path. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open. At the block no shares exist and its last report was in October 2024.

## Evidence

- [permit](https://etherscan.io/address/0xbb51273d6c746910c7c06fe718f30c936170fed0#code) requires the recovered ECDSA signer to equal the owner.
- [approve](https://etherscan.io/address/0xbb51273d6c746910c7c06fe718f30c936170fed0#code) lets a holder approve by a direct call.

## Reviewer notes

### Mechanism

The address is a strategy whose fallback delegatecalls the constant TokenizedStrategy implementation 0xbb51...fed0 (BaseStrategy.sol line 100). permit (TokenizedStrategy.sol lines 3244-3288) recovers the signer with ecrecover and requires it to equal owner, then approves. approve (line 3027) approves msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 220 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation holds neither isValidSignature selector.
- Ruled out: other copies of this code (220 addresses) are rows of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
