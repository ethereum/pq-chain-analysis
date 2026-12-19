---
id: bullbearsettlement-e6869444-fixed-signer
format: 2
title: BullBear fees and relayed swaps stop if its fixed attestor takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attestor moves its own account to real code; the attestor is fixed at deployment.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe6869444b8201fc646eee5e918b5715ea116e900"
  name: "BullBearSettlement"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6869444b8201fc646eee5e918b5715ea116e900#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a new settlement with a new attestor before moving the attestor account to real code.
evidence_level: source
checks:
- id: benchmark
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 2058
  has: return rec != address(0) && rec == BENCHMARK_ATTESTOR;
  says: the fee benchmark counts only if the recovered address is the attestor
  for: [evidence-1, justification, what]
- id: recover
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1401
  has: return ecrecover(digest, v, r, s);
  says: the attestor is recovered with ECDSA only
  for: [evidence-1, what]
- id: feeonly
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1829
  has: if (attested) {
  says: the fee is charged only when the benchmark is attested
  for: [what]
- id: pro-user
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 988
  has: a signing outage must cost BBS its fee,
  says: the code says a failed attestation costs the operator its fee, not the user the swap
  for: [what, whose]
- id: route
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1571
  has: routeSignature) != BENCHMARK_ATTESTOR) revert RouteNotAttested();
  says: a relayed swap reverts unless the attestor signed the route
  for: [what]
- id: maker
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1801
  has: revert MakerLegNotAttested();
  says: a wallet swap with a maker leg also needs a valid attestation
  for: [what]
- id: execute
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1430
  has: function execute(
  says: users can swap by calling execute directly
  for: [what]
- id: immut
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 472
  has: address public immutable BENCHMARK_ATTESTOR;
  says: the attestor is immutable
  for: [action, justification, what]
- id: ctor
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 1263
  has: BENCHMARK_ATTESTOR = benchmarkAttestor;
  says: the attestor is set in the constructor
  for: [justification, what]
- id: noupgrade
  source: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  file: contracts/BullBearSettlement.sol
  line: 7
  has: No owner and no upgrade path. All configuration is immutable.
  says: the contract has no owner and cannot be upgraded
  for: [upgradeable, action]
- id: attestor
  call: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  fn: BENCHMARK_ATTESTOR()(address)
  is: '0x45183c1809583b41f1dde514ad9b6d1b8d2cca0a'
  says: the attestor at the block
  for: [action]
- id: attestor-eoa
  code: '0x45183c1809583b41f1dde514ad9b6d1b8d2cca0a'
  is: empty
  says: the attestor has no code at the block
  for: [action, what]
- id: feerec
  call: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  fn: FEE_RECIPIENT()(address)
  is: '0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53'
  says: fees go to a recipient fixed at deployment
  for: [whose]
- id: guardian
  call: '0xe6869444b8201fc646eee5e918b5715ea116e900'
  fn: GUARDIAN()(address)
  is: '0x4689ec8f7a3d45aace677177f23dbf7c361bf1ae'
  says: a guardian that can only pause, unpause and rescue unowed dust to the fee recipient
  for: [notes]
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _benchmarkAttested (BullBearSettlement.sol:2058) compares the ecrecover result with immutable BENCHMARK_ATTESTOR; execute (1430) swaps without it"
  claims: "11f01aa77f32e7e7802429553fd7572a4dbe578ecf94cdc4a93867ebc52b84c9"
related: [bullbearsettlement-ff73837f-fixed-signer]
---

## What happens

BullBear charges its swap fee only when a fixed attestor key signs the trade benchmark; relayed swaps and maker legs need that key too. If the attestor takes real code, fees fall to zero and those swaps revert; users still swap by calling execute. An EIP-7702 delegation keeps working.

## Evidence

- [_benchmarkAttested](https://etherscan.io/address/0xe6869444b8201fc646eee5e918b5715ea116e900#code) recovers the attestation with ecrecover and compares it with the immutable BENCHMARK_ATTESTOR.

## Reviewer notes

### Mechanism

_recoverAttestor (1384-1401) uses ecrecover. _benchmarkAttested (2045-2058) requires the result to equal BENCHMARK_ATTESTOR, immutable and set in the constructor (472, 1263). The settlement charges a fee only when that holds (1829); otherwise the fee is zero and the swap goes on (comment 985-989). _executeRelayed (1525-) reverts RouteNotAttested unless the attestor signed the route (1569-1571), and a wallet swap with a maker leg reverts MakerLegNotAttested without a valid attestation (1801). execute (1430-) and the other wallet-sent entries without a maker leg pull the seller's tokens with no attestor check. GUARDIAN can only pause, unpause and rescue unowed balances to the fixed fee recipient (2265-2276); nothing replaces the attestor. This is a later version of the code behind bullbearsettlement-ff73837f, with its own attestor.

### Checks

- Header facts: this address alone, at block 26,590,000; the contract holds no ETH and no priced token.
- Ruled out: an ERC-1271 route for an attestor with code: _recoverAttestor uses ecrecover only.
- Ruled out: locked funds: swaps settle in one transaction, and traders' recorded residue leaves through sweep and sweepTo (2213, 2233) with no signature.
- Ruled out: a pause or rescue as a fix: GUARDIAN cannot replace the attestor.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
