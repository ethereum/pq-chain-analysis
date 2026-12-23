---
id: bullbearsettlement-7ee4770f-fixed-signer
format: 2
title: BullBear fees stop if its fixed attestor takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attestor moves its own account to real code; the attestor is fixed at deployment.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0x7ee4770f87f28eb55deded758445b1093fdb43e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Deploy a new settlement with a new attestor before moving the attestor account to real code.
evidence_level: source
checks:
- id: benchmark
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1026
  - 1039
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the fee benchmark counts only if the ecrecover result is the attestor
  for:
  - evidence-1
  - justification
  - what
- id: feezero
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  line: 946
  has: if (_benchmarkAttested(params)) {
  says: the fee is charged only when the benchmark is attested; otherwise it is zero
  for:
  - what
- id: immut
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  line: 350
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  line: 666
  has: BENCHMARK_ATTESTOR = benchmarkAttestor;
  says: the attestor is set in the constructor
  for:
  - justification
  - what
- id: bbs
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  line: 523
  has: a signing outage must cost BBS its fee,
  says: the code says a failed attestation costs the operator its fee, not the user the swap
  for:
  - what
  - whose
- id: execute
  source: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  file: contracts/BullBearSettlement.sol
  line: 745
  has: function execute(
  says: users can swap by calling execute directly
  for:
  - what
- id: attestor
  call: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  says: the attestor address
  for:
  - action
- id: attestor-eoa
  code: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  is: empty
  says: the attestor has no code today
  for:
  - action
  - what
- id: feerec
  call: '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  fn: FEE_RECIPIENT()(address)
  is: '0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53'
  says: fees go to a fixed recipient
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ee4770f87f28eb55deded758445b1093fdb43e1'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7ee4770f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullBearSettlement (earlier build): the immutable attestor signs only the fee benchmark; if it
    takes real code the fee is zero for good while every swap path keeps working: the operator''s own fee, a migration
    notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed (settled late: the row was missed at 19:20 UTC).'
related: []
---

## What happens

BullBear charges its swap fee only when a fixed attestor key signs the trade's benchmark. If the attestor takes real code, the fee is zero for good; every swap path keeps working. An EIP-7702 delegation keeps working.

## Evidence

- [_benchmarkAttested](https://etherscan.io/address/0x7ee4770f87f28eb55deded758445b1093fdb43e1#code) recovers the attestation with ecrecover and compares it with the immutable BENCHMARK_ATTESTOR.

## Reviewer notes

### Mechanism

_recoverAttestor (705-717) uses ecrecover. _benchmarkAttested (1026-1040) requires the result to equal BENCHMARK_ATTESTOR, immutable and set in the constructor (350, 666); the settlement charges a fee only when that holds (946), otherwise the fee is zero and the swap continues (comment 520-524). In this build executeRelayed (764-) needs only the user's Permit2 signature, no attestor route. Nothing replaces the attestor; the contract has no pause. It holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for an attestor with code: _recoverAttestor uses ecrecover only.
- Ruled out: a broken swap path: executeRelayed in this build has no attestor check; execute pulls tokens directly.
- Ruled out: locked funds: the contract holds no ETH and swaps settle in one transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
