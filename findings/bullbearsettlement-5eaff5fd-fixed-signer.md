---
id: bullbearsettlement-5eaff5fd-fixed-signer
format: 2
title: BullBear settlement attestor is fixed at deployment and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the relayed swap and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eaff5fd39058968809daf8a8a21291465663509'
  name: BullBearSettlement
  code: verified
  code_url: https://etherscan.io/address/0x5eaff5fd39058968809daf8a8a21291465663509#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the attestor's account free of real code, or deploy a replacement with a new attestor first.
evidence_level: source
checks:
- id: route
  source: '0x5eaff5fd39058968809daf8a8a21291465663509'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1256
  - 1258
  has: routeSignature) != BENCHMARK_ATTESTOR) revert RouteNotAttested();
  says: a relayed swap reverts unless the route recovers to the attestor
  for:
  - evidence-1
  - justification
  - what
- id: bench
  source: '0x5eaff5fd39058968809daf8a8a21291465663509'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1725
  - 1726
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the fee benchmark counts only when it recovers to the attestor
  for:
  - justification
  - what
  - whose
- id: immutable
  source: '0x5eaff5fd39058968809daf8a8a21291465663509'
  file: contracts/BullBearSettlement.sol
  line: 416
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is immutable
  for:
  - action
  - justification
  - what
- id: execute
  source: '0x5eaff5fd39058968809daf8a8a21291465663509'
  file: contracts/BullBearSettlement.sol
  lines:
  - 1121
  - 1131
  has: _safeTransferFrom(params.sellToken, msg.sender, address(this), params.sellAmount);
  says: execute pulls from the caller with no attestor signature
  for:
  - justification
  - what
- id: attestor
  call: '0x5eaff5fd39058968809daf8a8a21291465663509'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  says: the attestor at the block
  for:
  - evidence-2
- id: attestor-code
  code: '0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4'
  is: empty
  says: the attestor has no code
  for:
  - action
  - evidence-2
- id: tx
  tx: '0x2cb5c9815a3363b37e1a408dfa1f47aa79295620c228e4cc7a2b874c07cf371d'
  to: '0x5eaff5fd39058968809daf8a8a21291465663509'
  ok: true
  says: a recent call to this contract that recovered the attestor succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5eaff5fd39058968809daf8a8a21291465663509'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: no-1271
  bytecode: '0x5eaff5fd39058968809daf8a8a21291465663509'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5eaff5fd39058968809daf8a8a21291465663509'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: "who-sends"
  source: "0x5eaff5fd39058968809daf8a8a21291465663509"
  file: "contracts/BullBearSettlement.sol"
  line: 1181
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
- who: RefuterB58b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BullBearSettlement: the immutable BENCHMARK_ATTESTOR gates the relayed route and the fee benchmark;
    execute() is live and needs no attestor; it holds no ETH, so the lost fee is the operator''s: a migration notice,
    as its three siblings. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swappers bring the key's signature and lose the relayed swap; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "b3d7151f277e2215e5963bf815d3899cf0a07334badc38b8e07e9e669b09ba72"
related: []
---

## What happens

BullBear's relayed swaps need a route co-signed by an attestor fixed at deployment, and its fee needs that attestor's benchmark signature. If that account takes real code, relayed swaps revert and fees become zero. Swappers cannot make it vouch. Direct swaps need no attestor.

## Evidence

- [_executeRelayed](https://etherscan.io/address/0x5eaff5fd39058968809daf8a8a21291465663509#code) reverts unless the route signature recovers to BENCHMARK_ATTESTOR.
- The [attestor](https://etherscan.io/address/0xa7001d0c7570b0242c28831f70cf2ea53d7f3cd4) is an account without code that signed recently.

## Reviewer notes

### Mechanism

_executeRelayed (lines 1213-1270) recovers the route signature with _recoverAttestor (ecrecover, lines 1075-1093) and reverts RouteNotAttested unless it equals BENCHMARK_ATTESTOR, an immutable set in the constructor (line 966). _benchmarkAttested (lines 1713-1727) returns false when the benchmark signature does not recover to it, and the fee is then zero. No function changes the attestor and the code holds no isValidSignature selector. execute, executeNative and executeWithPermit2 take no attestor signature. GUARDIAN can pause but cannot replace the attestor. Amended text: swappers need the key's signature and lose the relayed swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: locked funds: the contract holds no ETH between trades; users keep the direct execute path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
