---
id: marketplace-2f13fa06-signed-shortcut-lost
format: 2
title: MarketPlace signed orders stop working for makers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders break for makers with real code; the same orders can still be posted on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f13fa06c0efd2a5c4cf2175a0467084672e648b'
  name: MarketPlace
  code: verified
  code_url: https://etherscan.io/address/0x2f13fa06c0efd2a5c4cf2175a0467084672e648b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x718b6aca52548416e27ab38699cbc4c0ed304b95'
value:
  usd: 4435
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() and cancel them on chain before moving a maker's account to real code.
evidence_level: source
checks:
- id: trade
  source: '0x2f13fa06c0efd2a5c4cf2175a0467084672e648b'
  file: MarketPlace.sol
  line: 316
  has: (orders[user][hash] || ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) &&
  says: trade takes an order posted on chain or signed by its maker with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0x2f13fa06c0efd2a5c4cf2175a0467084672e648b'
  file: MarketPlace.sol
  line: 289
  has: orders[msg.sender][hash] = true;
  says: order() posts a maker's order on chain without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x2f13fa06c0efd2a5c4cf2175a0467084672e648b'
  file: MarketPlace.sol
  line: 455
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder is called by the maker and accepts the on-chain order or a signature
  for:
  - action
  - what
- id: deposit
  source: '0x2f13fa06c0efd2a5c4cf2175a0467084672e648b'
  file: MarketPlace.sol
  line: 192
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
  says: ETH it holds is credited to depositors
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f13fa06, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarketPlace (EtherDelta fork, verified): orders fill and cancel by ECDSA signature or by an order
    posted on chain with order(); a maker with real code loses only the signed path: Re-rated from LOW to INFORMATIONAL
    PQ-19. Withdraw uses a 2,300-gas transfer, but migrateFunds moves a depositor''s whole balance with full gas
    and needs no signature, so impact stays liveness. No calls in 90 days. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 289, 316 and 455 show trade and cancelOrder accept an on-chain order() or the maker's ECDSA signature, so only the signed shortcut is lost under EIP-8151: PQ-19, migration-notice, INFORMATIONAL, liveness, with a sound action. Deposits are credited per user and withdrawals need no signature, which backs whose: users."
  claims: "f3ae00d0d228dc0201425a781c6145de75ff50c5141f4a87271d9092ded0f62e"
related: []
---

## What happens

This exchange fills a maker's order when it was posted on chain or signed with ECDSA, and cancels it the same two ways. A maker whose account takes real code loses the signed path; posting on chain still works. An EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0x2f13fa06c0efd2a5c4cf2175a0467084672e648b#code) accepts an order posted on chain or an ECDSA signature by its maker.
- [order](https://etherscan.io/address/0x2f13fa06c0efd2a5c4cf2175a0467084672e648b#code) lets a maker post the same order on chain with no signature.

## Reviewer notes

### Mechanism

trade (lines 313-323) hashes the order and requires orders[user][hash] (set by order(), lines 287-291, for msg.sender) or ecrecover of the signed hash equal to user. cancelOrder (lines 453-458) accepts either the on-chain order or a signature by msg.sender, who is the maker calling it directly. availableVolume and testTrade are views that read the same check. Recovery uses the ecrecover builtin with all gas. Deposits credit tokens[token][msg.sender]; withdrawals need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none in trade or cancelOrder (lines 316, 455).
- Ruled out: a fixed gas amount: the builtin ecrecover forwards all gas.
- Ruled out: activity: the dossier shows no call in 90 days; recoveries end at block 5,977,693 (2018).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
