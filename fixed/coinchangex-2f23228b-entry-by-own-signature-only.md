---
id: coinchangex-2f23228b-entry-by-own-signature-only
format: 2
title: Coinchangex makers whose accounts take real code can no longer post orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; ETH leaves only by a 2,300-gas transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  name: Coinchangex
  code: verified
  code_url: https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2d2e17addbf654f7a9e4d65975ab715d3022355'
value:
  usd: 31305
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: Tell traders to withdraw their ETH before moving to real code, unless the new code accepts a 2,300-gas transfer.
evidence_level: source
checks:
- id: trade
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 325
  has: (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) &&
  says: an order fills only if its signature recovers to its maker
  for:
  - evidence-1
  - justification
  - what
- id: ethout
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 231
  has: msg.sender.transfer(amount);
  says: ETH is paid out with a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: deposit
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 218
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
  says: the ETH held is traders' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2f23228b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Coinchangex: trade and cancelOrder need the maker''s own ECDSA signature with no on-chain order
    path; ETH leaves only by a 2,300-gas transfer (the admin, a no-code EOA, has only setters): funds-locked. Moved
    to entry-by-own-signature-only, PQ-21, INFORMATIONAL. Refuter agreed.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "abcfb7ce2023aa89659bc3777ac198bacd1a9657e04a4b0a2fa95592a691879d"
related: []
---

## What happens

Coinchangex fills an order only if its ECDSA signature recovers to the maker named in it, and has no on-chain way to post one. A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working. Deposited ETH leaves only by a 2,300-gas transfer to the trader.

## Evidence

- [trade](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) requires ecrecover of the order hash to return the maker.
- [withdraw](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) pays ETH with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

trade (Coinchangex.sol, lines 322-332) hashes the order and requires ecrecover of its signed-message hash to equal user; there is no order() function that stores an order, so a maker can only post by signature. cancelOrder (lines 482-487) also requires ecrecover == msg.sender, but a maker with real code has no live orders to cancel since trade rejects them. A taker trades by its own call. withdraw (lines 228-233) pays msg.sender with transfer; withdrawToken (lines 280-286) calls the token's transfer with all gas. The admin functions only set the admin, fee account and fees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct order path (signed-shortcut-lost): the contract has no function that posts or stores an order; trade and availableVolume accept only a recovered signature.
- Ruled out: an admin exit for user funds: admin functions only change admin, fee account and fee rates.
- Ruled out: an ERC-1271 path: trade has none (line 325).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
