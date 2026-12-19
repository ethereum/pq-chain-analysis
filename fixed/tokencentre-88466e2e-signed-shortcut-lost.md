---
id: tokencentre-88466e2e-signed-shortcut-lost
format: 2
title: TokenCentre makers whose accounts take real code lose signed orders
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
  address: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  name: TokenCentre
  code: verified
  code_url: https://etherscan.io/address/0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132#code
  copies: 2
  family: 3bcc641193e5a3dec2166c338dae8eef
  upgradeable: 'no'
  admin: '0xe0eb3b20f5ca0f12c77adc6ab288a19420d51e98'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers that signed orders stop once their account takes real code; orders placed with order() keep
  working.
evidence_level: source
checks:
- id: recover
  source: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  file: TokenCentre.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts a stored order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-store
  source: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  file: TokenCentre.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order stores an order for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  file: TokenCentre.sol
  line: 308
  has: ecrecover(sha3(
  says: cancelOrder uses the same stored-or-signed test against the caller
  for:
  - what
- id: withdraw
  source: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  file: TokenCentre.sol
  lines:
  - 219
  - 224
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller from its own balance with no signature
  for:
  - whose
- id: withdraw-token
  source: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  file: TokenCentre.sol
  lines:
  - 234
  - 240
  has: if (!Token(token).transfer(msg.sender, amount)) throw;
  says: withdrawToken pays the caller its own token balance with no signature
  for:
  - whose
- id: no-1271
  bytecode: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132'
  is: 0
  says: the exchange holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-88466e2e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: TokenCentre trades accept an order stored with order() or a maker''s
    ECDSA signature, so a migrated maker loses only the signed route. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts orders[user][hash] or an ECDSA signature recovering user (TokenCentre.sol:256), and order() stores an order for msg.sender without a signature (line 248); no ERC-1271 selector"
  claims: "6daa3469c1cbaee1e0a85a39dbc620247b80dc31a28e09c89705948f27986d0b"
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or placed it on chain with a direct call. A maker whose account takes real code can no longer trade or cancel by signature; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [trade](https://etherscan.io/address/0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132#code) accepts an order stored for the maker or one whose ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x88466e2eab147bcedcc2a5ec8c1b313ac4b50132#code) stores an order for the caller without a signature.

## Reviewer notes

### Mechanism

trade (TokenCentre.sol, lines 252-263) hashes the order and requires orders[user][hash] or an ecrecover of the signed-message hash equal to user (line 256). order (lines 246-250) sets orders[msg.sender][hash] with no signature. cancelOrder (line 308) has the same either/or test against msg.sender; availableVolume (line 292) is a read-only copy of the trade test. Under EIP-8151 the recovery returns nothing for a maker with real code, so its signed orders are refused; orders it places on chain still fill. deposit, withdraw, depositToken and withdrawToken act on msg.sender only, so balances belong to depositors.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: funds locked: withdraw and withdrawToken pay msg.sender with no signature (lines 219-240); withdraw forwards all gas with call.value, not a 2,300-gas transfer.
- Ruled out: a fixed gas amount for the recovery: every CALL in the runtime code takes its gas from GAS minus a constant, and no PUSH2 0x0bb8 (3,000) appears.
- Ruled out: dormancy as a disproof: the address holds 0 ETH at the block and the dossier has no activity leads; idle addresses are filed like any other, and nothing closes the signed path.
- Ruled out: copies: the row names 2 addresses with this code; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
