---
id: decentrex-bf296858-signed-shortcut-lost
format: 2
title: DecentrEx makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; the maker can still place orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  name: DecentrEx
  code: verified
  code_url: https://etherscan.io/address/0xbf29685856fae1e228878dfb35b280c0adcc3b05#code
  copies: 9
  family: ca034fbad940b86910db4c68dc623b47
  upgradeable: 'no'
  admin: '0xfeed93432ba27ac818dbc97ec67bc227d8318d4b'
value:
  usd: 59676
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell makers to place orders on chain with order() before their accounts take real code.
evidence_level: source
checks:
- id: trade
  source: '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  file: DecentrEx.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an order stored on chain or signed by the maker with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  file: DecentrEx.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker store an order on chain with a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  file: DecentrEx.sol
  line: 308
  has: orders[msg.sender][hash] ||
  says: a maker can cancel an on-chain order without a signature
  for:
  - what
- id: withdraw
  source: '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  file: DecentrEx.sol
  lines:
  - 219
  - 224
  has: tokens[0][msg.sender]
  says: users withdraw their own deposits by direct call
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf29685856fae1e228878dfb35b280c0adcc3b05'
  is: '33020555458778857586'
  says: the exchange holds about 33 ETH of deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf296858, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DecentrEx (an EtherDelta-style exchange): trade fills a maker''s order either stored on chain
    by order() or signed off chain, recovered with ecrecover; order, cancel and withdraw need no signature. A maker
    whose account takes real code loses only signed orders: a migration notice (PQ-19), re-rated from the old LOW
    to INFORMATIONAL. Still in use (5 calls in 90 days). No ERC-1271 path, no fixed gas. This address only, not
    its 8 copies. The refuter agreed on all 13 attempts. Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (DecentrEx.sol:256) takes orders[user][hash] or an ECDSA recovery equal to user; order() (line 248) stores the same order by direct call, and withdraw uses msg.sender."
  claims: "b2fc2533672eee8fb925f957607a753b0e6c177cc17567c5d265de4af41fe7ff"
related: []
---

## What happens

DecentrEx fills a maker's order if the maker stored it on chain or signed it off chain with an ECDSA key. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working, and on-chain orders, cancels and withdrawals still work.

## Evidence

- [trade](https://etherscan.io/address/0xbf29685856fae1e228878dfb35b280c0adcc3b05#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade (lines 252-262) hashes the order and requires orders[user][hash] (set by the maker's own call to order(), lines 246-250) or ecrecover of the signed hash equal to user. Under EIP-8151 the recovery returns nothing for a maker with real code, so only the on-chain route remains. cancelOrder (line 308) likewise accepts orders[msg.sender][hash]. withdraw/withdrawToken use msg.sender only. The contract holds about 33 ETH of user deposits at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: trade has none (lines 252-262).
- Ruled out: a fixed gas amount for ecrecover: the call is a plain Solidity ecrecover forwarding all gas.
- Ruled out: other copies of this code (9 in the family): not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
