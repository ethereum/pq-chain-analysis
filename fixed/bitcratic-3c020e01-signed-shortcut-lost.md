---
id: bitcratic-3c020e01-signed-shortcut-lost
format: 2
title: Bitcratic makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses only the signed order route, and only by moving to real code; orders placed on chain
  still trade.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  name: Bitcratic
  label: Bitcratic
  code: verified
  code_url: https://etherscan.io/address/0x3c020e014069df790d4f4e63fd297ba4e1c8e51f#code
  copies: 6
  family: 5182900a2a4e6720ef6f3e93010b1a2d
  upgradeable: 'no'
  admin: '0x71741d9ff85597fd2f11dfa7872424b58afbe992'
value:
  usd: 54393
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Tell makers that signed orders stop once their account takes real code; orders placed with order() keep
  working.
evidence_level: source
checks:
- id: recover
  source: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  file: Bitcratic.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts a stored order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-store
  source: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  file: Bitcratic.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order stores an order for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  file: Bitcratic.sol
  line: 308
  has: ecrecover(sha3(
  says: cancelOrder uses the same stored-or-signed test
  for:
  - what
- id: withdraw
  source: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  file: Bitcratic.sol
  lines:
  - 219
  - 224
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller from its own balance with no signature
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c020e014069df790d4f4e63fd297ba4e1c8e51f'
  is: 29849956490845222888
  says: the exchange holds 29.85 ETH of its users' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c020e01, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bitcratic (an EtherDelta-style exchange): trade and cancelOrder accept a maker''s ECDSA-signed
    order, while order() stores an order for the caller and deposits and withdrawals need no signature. A maker
    whose account takes real code loses only the signed route: a migration notice (PQ-19), re-rated from the old
    LOW to INFORMATIONAL. The ETH held is users'' deposits. This address only, not its 5 copies. The refuter agreed.
    Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade and cancelOrder accept orders[user][hash] or an ECDSA recovery of user (Bitcratic.sol:256, 308); order() stores an order for msg.sender with no signature (line 248); no 1271 selector"
  claims: "440bfc9ddaba043dbbebc02b498db15a6017691b1bb7a13586f22046ff0d97b0"
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or placed it on chain with a direct call. A maker whose account takes real code can no longer trade or cancel by signature; an EIP-7702 delegation keeps working. Deposits and withdrawals need no signature.

## Evidence

- [trade](https://etherscan.io/address/0x3c020e014069df790d4f4e63fd297ba4e1c8e51f#code) accepts an order stored for the maker or one whose ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x3c020e014069df790d4f4e63fd297ba4e1c8e51f#code) stores an order for the caller without a signature.

## Reviewer notes

### Mechanism

trade (Bitcratic.sol, lines 252-263) hashes the order and requires orders[user][hash] or an ecrecover of the signed-message hash equal to user (line 256). order (lines 246-250) sets orders[msg.sender][hash] with no signature. cancelOrder (line 308) has the same either/or test against msg.sender. Under EIP-8151 the recovery returns nothing for a maker with real code, so its signed orders are refused; orders it places on chain still fill. deposit, withdraw and withdrawToken act on msg.sender only.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: funds locked: withdraw and withdrawToken pay msg.sender with no signature (lines 219-240).
- Ruled out: dormancy: the dossier counts 36 transactions to this address in the 90 days to the block; the address holds 29.85 ETH.
- Ruled out: five other addresses run the same code; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
