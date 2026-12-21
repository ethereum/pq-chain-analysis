---
id: contract-3a70e873-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed orders on this exchange
status: candidate
severity: INFORMATIONAL
justification: A maker loses signed orders only by moving its account to real code; posting orders on chain still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a70e873a979af5ca1bdb071b065b4a6798f39ba#code
  copies: 2
  family: a3e6ea009698d2e4edf654146b75f448
  upgradeable: 'no'
  admin: '0xb2d2e17addbf654f7a9e4d65975ab715d3022355'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to post orders on chain with order() before moving their accounts to real code, as their signed
  orders stop filling.
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  has: 60ff1680610e2257508573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: trade() skips ECDSA if orders[user][hash] is set, else recovers the signed-message hash and compares it
    with the user
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: trade-gas
  bytecode: '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  has: 60206040516020810390808403906000865af11515610e0157600080fd
  says: trade() calls the recovery precompile with all remaining gas (GAS then CALL), not a fixed amount
  for:
  - evidence-1
- id: order-store
  bytecode: '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  has: 6001600660003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: order() writes true to orders[msg.sender][hash] (slot 6), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: order-sel
  selector: '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order()
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a70e873a979af5ca1bdb071b065b4a6798f39ba'
  is: 0
  says: the contract holds no ETH at the block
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
- who: r-3a70e873, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange, judged from bytecode (candidate): trade() accepts an order
    stored on chain for the maker via order(), else an ECDSA signature recovered to the maker, no ERC-1271. A maker
    whose account takes real code loses only the signed route. A migration notice: INFORMATIONAL PQ-19 (was LOW).
    Correction of the old claim by the author: this code does take on-chain orders. Holds no ETH. Refuter agreed;
    no corrections by the reader.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-or shows trade() accepts orders[user][hash] or an ECDSA signature by the user; order-store/order-sel show order() stores it for msg.sender unsigned; eth reads 0"
  claims: "a314ddfb325a6cc6873116fe7c49a46f81acc313661bd38e08f6282a72b3a9e5"
related: []
---

## What happens

This exchange fills an order if its maker posted it on chain with order() or signed it with ECDSA. A maker whose account takes real code can no longer sign orders but can still post them on chain; an EIP-7702 delegation keeps signing. It holds no ETH at the block.

## Evidence

- trade() in the [contract code](https://etherscan.io/address/0x3a70e873a979af5ca1bdb071b065b4a6798f39ba#code) accepts an order stored on chain for the maker, or else an ECDSA signature recovered to the maker.
- order() in the [contract code](https://etherscan.io/address/0x3a70e873a979af5ca1bdb071b065b4a6798f39ba#code) stores the order for the caller, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. trade() (selector 0x0a19b14a, body at 0x0bb1) hashes the order with sha256(this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce), reads orders[user][hash] (mapping slot 6) and, only if it is false, calls the ecrecover precompile with all remaining gas on the Ethereum Signed Message hash and compares the result with the user argument; it then requires block.number <= expires and orderFills[user][hash] (slot 7) plus the amount to stay within amountGet. order() (0x0b927666, body at 0x10be) computes the same hash and sets orders[msg.sender][hash] = true, then logs Order. cancelOrder() (0x278b8c0e, body at 0x143a) accepts orders[msg.sender][hash] or an ECDSA signature recovered to msg.sender. availableVolume() (a view) repeats the trade test. A maker whose account takes real code stops recovering under EIP-8151, so its signed orders stop filling, while order() keeps working because it checks only the caller. No ERC-1271 call is on these paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: trade() passes all remaining gas to the precompile (GAS before CALL), so nothing fails with nobody migrating.
- Ruled out: the old note that this code has no on-chain orders: order() stores orders[msg.sender][hash] and trade() reads it before trying ECDSA.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no upgrade selector; successor() reads zero at the block.
- Ruled out: other copies of this code (the family counts 2): the dossier names none, so none was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
