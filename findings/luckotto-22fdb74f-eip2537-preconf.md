---
id: luckotto-22fdb74f-eip2537-preconf
format: 2
title: Lottery draws settle on drand rounds a quantum attacker can sign early
status: confirmed
severity: LOW
justification: 'The draw seed is a drand Quicknet BLS signature; whoever derives the beacon key knows every round before it publishes.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x22fdb74f201401286f386a789235eff5221c32ac"
  name: "Luckotto"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x22fdb74f201401286f386a789235eff5221c32ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x02b1ad8a992bf581a930ccab660e20e821884001"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last: 2026-09-07
impact: funds-loss
action: Switch the draw seed to a post-quantum beacon or a commit-reveal before the bankroll grows.
evidence_level: source
checks:
- id: drand-verify
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: Luckotto.sol
  line: 953
  has: return QuicknetBLS.verifyAndHash(signature, targetRound);
  says: the draw settles on a drand Quicknet round signature, verified and hashed for the seed
  for: [what, evidence-1, justification, action]
- id: pairing
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: QuicknetBLS.sol
  line: 11
  has: uint256 private constant BLS12_PAIRING_CHECK = 0x0f;
  says: the round check runs on the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: selftest
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: Luckotto.sol
  line: 228
  has: if (!QuicknetBLS.selfTest()) revert BLSPrecompileSelfTestFailed();
  says: the contract self-tests the EIP-2537 precompiles before use
  for: [notes]
- id: bankroll
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: Luckotto.sol
  line: 87
  has: uint128 public bankrollAssets;
  says: the contract keeps a native-ETH bankroll that pays the winners
  for: [notes, evidence-2]
- id: balance-zero
  call: "0x22fdb74f201401286f386a789235eff5221c32ac"
  fn: bankrollAssets()(uint128)
  is: '0'
  says: the bankroll holds nothing at the block
  for: [justification, notes]
- id: activity
  tx: "0x6cd6f518df78564831e99646f1769e25f7b7fcbd9983f05b27206318b0c746be"
  to: "0x22fdb74f201401286f386a789235eff5221c32ac"
  ok: true
  says: a bankroll share was redeemed from the lottery on 2026-09-07
  for: [notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "d56abe3b73afc22b4a24ba77bb45b0c1838dbb601c2e4a0f9408028f2ef68da1"
related: []
---

## What happens

The lottery settles each draw on a drand Quicknet round: it verifies the round's BLS12-381 signature with the EIP-2537 precompiles and hashes it into the seed, so nobody can choose the outcome. Whoever derives drand's Quicknet secret signs rounds early and bets the winner. The bankroll pays.

## Evidence

- The [draw](https://etherscan.io/address/0x22fdb74f201401286f386a789235eff5221c32ac#code) settles on a drand Quicknet signature checked with the pairing precompile and hashed into the seed.
- The contract keeps a [native-ETH bankroll](https://etherscan.io/address/0x22fdb74f201401286f386a789235eff5221c32ac#code) with ERC-20 bankroll shares that pays the winners.

## Reviewer notes

### Mechanism

The round's signature is checked through QuicknetBLS (G1ADD 0x0b, PAIRING 0x0f, MAP_FP_TO_G1 0x10; verifyAndHash at line 953 of Luckotto.sol, library lines 10-12), with a precompile self-test (line 228). `_drawSeed` hashes the verified signature; `_evaluateDraw` picks the winner and the bankroll pays. Rounds freeze, refund and claim (freeze/redeem activity through 2026-09-07). The implementation is not a proxy; the scaffold read an admin at 0x02b1…4001 (the deployer account).

### Checks

- eth_getCode at block 26,438,999: 19,677 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; not a proxy: no DELEGATECALL opcode and no upgrade selector; owner() at block 26,438,999: 0x02b1ad8a992bf581a930ccab660e20e821884001.
- `bankrollAssets()` is 0 at the block (own call check), so the bankroll was empty when the state was read.
- A second account ran the same code at the census block: 0xe973e3a9… (Luckotto's second deployment); both share the deployer 0x02b1ad8a.
- Sourcify/Blockscout/Routescan for 0x22fdb74f201401286f386a789235eff5221c32ac: verified, name Luckotto
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and LOW rating re-judged against the classical-exposure rubric. The two questions closed as not affecting the claims: the bankroll is 0 at the block (own call check), so nothing can be taken through the check today whatever its past peak, and the redeem tx already shows the bankroll mechanics ran.
