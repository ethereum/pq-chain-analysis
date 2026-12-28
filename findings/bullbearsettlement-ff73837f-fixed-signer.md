---
id: bullbearsettlement-ff73837f-fixed-signer
format: 2
title: BullBear fees and relayed swaps stop if its fixed attestor takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the relayed swap and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0xff73837f97f43be5b05c20ae71fdeb11487e2d1a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Deploy a new settlement with a new attestor before moving the attestor account to real code.
evidence_level: source
checks:
- id: benchmark
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1416
  - 1429
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the fee benchmark counts only if the ecrecover result is the attestor
  for:
  - evidence-1
  - justification
  - what
- id: feezero
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  line: 1231
  has: if (_benchmarkAttested(params)) {
  says: the fee is charged only when the benchmark is attested; otherwise it is zero
  for:
  - what
- id: immut
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  line: 367
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  line: 759
  has: BENCHMARK_ATTESTOR = benchmarkAttestor;
  says: the attestor is set in the constructor
  for:
  - justification
  - what
- id: bbs
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  line: 606
  has: a signing outage must cost BBS its fee,
  says: the code says a failed attestation costs the operator its fee, not the user the swap
  for:
  - what
  - whose
- id: execute
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  line: 894
  has: function execute(
  says: users can swap by calling execute directly
  for:
  - what
- id: attestor
  call: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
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
  call: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  fn: FEE_RECIPIENT()(address)
  is: '0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53'
  says: fees go to a fixed recipient
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: route
  source: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  file: contracts/BullBearSettlement.sol
  lines:
  - 990
  - 992
  has: routeSignature) != BENCHMARK_ATTESTOR) revert RouteNotAttested();
  says: a relayed swap reverts unless the attestor signed the route
  for:
  - what
- id: guardian
  call: '0xff73837f97f43be5b05c20ae71fdeb11487e2d1a'
  fn: GUARDIAN()(address)
  is: '0x4689ec8f7a3d45aace677177f23dbf7c361bf1ae'
  says: a guardian can only pause and unpause
  for:
  - what
- id: "who-sends"
  source: "0xff73837f97f43be5b05c20ae71fdeb11487e2d1a"
  file: "contracts/BullBearSettlement.sol"
  line: 915
  has: "function executeRelayed("
  says: "any account can relay the swap; the trader and the attestor only sign"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ff73837f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullBearSettlement: the immutable attestor signs fee benchmarks and relayed routes; if it takes
    real code fees fall to zero and relayed swaps revert, while users still swap by calling execute directly: a
    migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed (settled late: the row was missed
    at 19:20 UTC).'
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable attestor; only relayed swaps and the fee stop, users swap via execute, and the contract holds no ETH. Nobody's funds sit behind the signature."
  claims: "3e94abc94fca21d5198ee2cdf9753ca67fb7bf0f9f405e532c00e0dadc3e29dc"
related: []
---

## What happens

BullBear charges its swap fee only when a fixed attestor key signs the trade benchmark; relayed swaps need that key to sign the route. If the attestor takes real code, fees fall to zero and relayed swaps revert; users still swap by calling execute directly. Swappers cannot make it vouch.

## Evidence

- [_benchmarkAttested](https://etherscan.io/address/0xff73837f97f43be5b05c20ae71fdeb11487e2d1a#code) recovers the attestation with ecrecover and compares it with the immutable BENCHMARK_ATTESTOR.

## Reviewer notes

### Mechanism

_recoverAttestor (848-866) uses ecrecover. _benchmarkAttested (1416-1430) requires the result to equal BENCHMARK_ATTESTOR, immutable and set in the constructor (367, 759); the settlement charges a fee only when that holds (1231), otherwise the fee is zero and the swap continues (comment 603-607). _executeRelayed (950-) reverts RouteNotAttested unless the attestor signed the route (990-992), before pulling the user's Permit2 transfer. execute (894-903) and the other wallet-sent entries pull the seller's tokens directly with no attestor route check. GUARDIAN can only pause; nothing replaces the attestor. The contract holds no ETH. Amended text: swappers need the key's signature and lose the relayed swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for an attestor with code: _recoverAttestor uses ecrecover only.
- Ruled out: locked funds: the contract holds no ETH and swaps settle in one transaction; execute stays open for users.
- Ruled out: a pause as a fix: GUARDIAN can pause and unpause but cannot replace the attestor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
