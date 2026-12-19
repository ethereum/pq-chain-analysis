---
id: bullbearsettlement-128716ea-fixed-signer
format: 2
title: BullBear fee stops if its fixed attestor account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once the attestor key holder moves that account to real code; the attestor is immutable.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0x128716eaab226a68299d3c0198a38c1e90c52356#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Keep the attestor account free of real code (an EIP-7702 delegation works), or redeploy with a new attestor
  first.
evidence_level: source
checks:
- id: attestor
  call: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  says: the attestor at the block
  for:
  - action
- id: immut
  source: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  file: contracts/BullBearSettlement.sol
  line: 350
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is immutable
  for:
  - action
  - justification
- id: recover
  source: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  file: contracts/BullBearSettlement.sol
  lines:
  - 699
  - 716
  has: return ecrecover(digest, v, r, s);
  says: the attestor is recovered with ECDSA only
  for:
  - justification
  - what
- id: attested
  source: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1061
  - 1074
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the benchmark counts only when signed by the attestor
  for:
  - evidence-1
  - justification
  - what
- id: feezero
  source: '0x128716eaab226a68299d3c0198a38c1e90c52356'
  file: contracts/BullBearSettlement.sol
  lines:
  - 980
  - 983
  has: surplusFee = _calculateSurplusFee(
  says: the operator's fee is charged only on an attested benchmark, otherwise zero
  for:
  - evidence-1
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
- who: RefuterB55b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullBearSettlement (older code): relayed fills need no attestor signature here; only the operator''s
    fee depends on the fixed attestor and drops to zero if it takes code: a migration notice, the operator''s money.
    Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

The settlement charges its surplus fee only when the fixed attestor's ECDSA signature covers the trade. If that account takes real code, the fee falls to zero for every swap; swaps still settle.

## Evidence

- [_benchmarkAttested](https://etherscan.io/address/0x128716eaab226a68299d3c0198a38c1e90c52356#code) requires the recovered address to equal BENCHMARK_ATTESTOR; otherwise the fee is zero.

## Reviewer notes

### Mechanism

_recoverAttestor calls ecrecover. _benchmarkAttested returns true only when the recovered address equals the immutable BENCHMARK_ATTESTOR, and the settlement computes the surplus fee only then; otherwise the fee is 0 and the swap proceeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: _recoverAttestor only calls ecrecover.
- Ruled out: a setter for the attestor: BENCHMARK_ATTESTOR is immutable, set in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
