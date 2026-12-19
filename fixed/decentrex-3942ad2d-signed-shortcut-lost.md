---
id: decentrex-3942ad2d-signed-shortcut-lost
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
  address: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  name: DecentrEx
  code: verified
  code_url: https://etherscan.io/address/0x3942ad2dd8ba70154844d9679dc50bab497dc1e6#code
  copies: 7
  family: 7b79c0b550fd2287d2b55bd8fd093c9c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to place orders on chain with order() before their accounts take real code.
evidence_level: source
checks:
- id: trade
  source: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  file: DecentrEx.sol
  line: 257
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an order stored on chain or signed by the maker with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  file: DecentrEx.sol
  line: 249
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker store an order on chain with a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  file: DecentrEx.sol
  line: 309
  has: orders[msg.sender][hash] ||
  says: a maker can cancel an on-chain order without a signature
  for:
  - what
- id: withdraw
  source: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  file: DecentrEx.sol
  lines:
  - 220
  - 225
  has: tokens[0][msg.sender]
  says: users withdraw their own deposits by direct call
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  is: '0'
  says: the exchange holds no ETH
  for:
  - what
- id: admin
  call: '0x3942ad2dd8ba70154844d9679dc50bab497dc1e6'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the admin is the zero address, so no admin setting can change
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r46-3942ad2d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DecentrEx: trade fills orders stored by order() or signed by the maker; order() is the direct
    path. PQ-19, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade fills orders stored by order() (line 249) or recovered to the maker (line 257), no 1271; admin zero"
  claims: "f02cb731efe9f24bba4667436e16daa46671eaba60f96a8ded39ba91c0c9287e"
related: []
---

## What happens

This DecentrEx exchange fills a maker's order if the maker stored it on chain or signed it off chain with an ECDSA key. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working, and on-chain orders, cancels and withdrawals still work. It holds no ETH.

## Evidence

- [trade](https://etherscan.io/address/0x3942ad2dd8ba70154844d9679dc50bab497dc1e6#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade (lines 253-264) hashes the order and requires orders[user][hash] (set by the maker's own direct call to order(), lines 247-251) or ecrecover of the signed hash equal to user, with no pause or flag on the path. Under EIP-8151 the recovery returns nothing for a maker with real code, so only the on-chain route remains for that maker. availableVolume (line 293) uses the same test. cancelOrder (line 309) also accepts orders[msg.sender][hash]. withdraw and withdrawToken (lines 220-241) use msg.sender only. At the block the admin, feeAccount and accountLevelsAddr are the zero address and the fees are zero, so no admin can change any setting; none of this affects the trade path. The address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: trade has none (lines 253-264); the recovery is in this address's own code, a plain Solidity ecrecover forwarding all gas, so no fixed gas amount.
- Ruled out: a proxy or implementation never used alone: the address is standalone code with no DELEGATECALL; its own state (admin zero) is read here.
- Ruled out: a pause or flag that closes trade: none exists in the code (lines 253-264), so the signed path can still succeed for makers without real code.
- Ruled out: other addresses running similar code (the old family names 7 copies): not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
