---
id: luckotto-22fdb74f-eip2537-preconf
format: 2
title: Lottery draws settle on drand rounds a quantum attacker can sign early
status: confirmed
severity: LOW
justification: "Its owner froze the lottery for good: it refuses every new bet and investment, and no function unfreezes it."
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
action: "Draw from a post-quantum beacon or commit-reveal in any new lottery; this one is closed."
evidence_level: source
checks:
- id: drand-verify
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: Luckotto.sol
  line: 953
  has: return QuicknetBLS.verifyAndHash(signature, targetRound);
  says: the draw settles on a drand Quicknet round signature, verified and hashed for the seed
  for: [what, evidence-1, action]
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
  for: [notes]
- id: activity
  tx: "0x6cd6f518df78564831e99646f1769e25f7b7fcbd9983f05b27206318b0c746be"
  to: "0x22fdb74f201401286f386a789235eff5221c32ac"
  ok: true
  says: a bankroll share was redeemed from the lottery on 2026-09-07
  for: [notes]
- id: frozen
  call: "0x22fdb74f201401286f386a789235eff5221c32ac"
  fn: "frozenAt()(uint64)"
  is: 1788774947
  says: "the lottery was frozen at this time"
  for: [what, justification, action, notes]
- id: bets-refused
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: "src/Luckotto.sol"
  line: 458
  has: "if (frozenAt != 0) revert BettingFrozen();"
  says: "a bet is first refused when frozenAt is set"
  for: [what, justification, notes]
- id: invest-refused
  call: "0x22fdb74f201401286f386a789235eff5221c32ac"
  data: "0x2afcf4800000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x56f757aa"
  says: "an investment is refused at the block with InvestingFrozen()"
  for: [justification, notes]
- id: freeze-once
  source: "0x22fdb74f201401286f386a789235eff5221c32ac"
  file: "src/Luckotto.sol"
  lines: [582, 585]
  has: "frozenAt = uint64(block.timestamp);"
  says: "freeze sets that time once; no other line in the source writes it"
  for: [justification, notes]
- id: no-shares
  call: "0x22fdb74f201401286f386a789235eff5221c32ac"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no bankroll share is outstanding, so nobody waits for a payout"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: the owner froze it for good (freeze-once, frozen), bets and investments revert, and its whole event list is one investment, one redemption and the freeze, so no player ever bet and nobody waits"
  claims: "0f02b8f6563197d8d7bd2aea129628e8b201272bc9b2fa3066d97c8d8517be91"
related: []
---

## What happens

The lottery settles each draw on a drand Quicknet round: it verifies the round's BLS12-381 signature with the EIP-2537 precompiles and hashes it into the seed, so nobody can choose the outcome. Whoever derives drand's secret signs rounds early and bets the winner. The owner has frozen it for good.

## Evidence

- The [draw](https://etherscan.io/address/0x22fdb74f201401286f386a789235eff5221c32ac#code) settles on a drand Quicknet signature checked with the pairing precompile and hashed into the seed.
- The contract keeps a [native-ETH bankroll](https://etherscan.io/address/0x22fdb74f201401286f386a789235eff5221c32ac#code) with ERC-20 bankroll shares that pays the winners.

## Reviewer notes

### Mechanism

The round's signature is checked through QuicknetBLS (G1ADD 0x0b, PAIRING 0x0f, MAP_FP_TO_G1 0x10; verifyAndHash at line 953 of Luckotto.sol, library lines 10-12), with a precompile self-test (line 228). `_drawSeed` hashes the verified signature; `_evaluateDraw` picks the winner and the bankroll pays. The owner froze the lottery (frozen). Since then a bet is refused before anything else is read (bets-refused), and so is an investment (invest-refused). freeze sets the time once and nothing in the source resets it (freeze-once), so no later draw can be won with an early signature. No bankroll share is left (no-shares).

Rated LOW: the path is closed for good, by the closed-path ruling on #5908 (2026-12-28).

### Checks

- eth_getCode at block 26,438,999: 19,677 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; not a proxy: no DELEGATECALL opcode and no upgrade selector; owner() at block 26,438,999: 0x02b1ad8a992bf581a930ccab660e20e821884001.
- A second account ran the same code at the census block: 0xe973e3a9… (Luckotto's second deployment); both share the deployer 0x02b1ad8a.
- Sourcify/Blockscout/Routescan for 0x22fdb74f201401286f386a789235eff5221c32ac: verified, name Luckotto
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and LOW rating re-judged against the classical-exposure rubric. The two questions closed as not affecting the claims: the bankroll is 0 at the block (own call check), so nothing can be taken through the check today whatever its past peak, and the redeem tx already shows the bankroll mechanics ran.
- 2026-12-28: reason line corrected (#5908): it had not named the freeze, and the notes cited the empty bankroll. LOW kept: the path is closed for good.
