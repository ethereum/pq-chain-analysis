---
id: contract-5b63655e-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed orders on this exchange
status: candidate
severity: INFORMATIONAL
justification: Only makers who move their accounts to real code lose signed orders; posting the order on chain still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b63655e93e1d805f770aa0f98a99d20c091a9fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6919baa4d921529d45b67e044c2fbc53caa531b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask makers whose accounts take real code to post their orders on chain with order() instead of signing them.
evidence_level: bytecode
checks:
- id: code
  code: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  is: contract
  bytes: 14635
  says: the address runs 14,635 bytes of contract code at the block
  for:
  - what
- id: sel-trade
  selector: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256,address)
  says: the code dispatches a 12-argument trade function
  for:
  - evidence-1
  - what
- id: sel-order
  selector: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code dispatches order(), which posts an order on chain
  for:
  - action
  - evidence-2
  - justification
- id: trade-or-sig
  bytecode: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  has: 60ff168061100557508673ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: trade skips the recovery when orders[user][hash] is set, else recovers the signer of the prefixed order
    hash with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: trade-eq
  bytecode: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16145b8015611011575088431115
  says: the recovered address must equal the order's user, and the block must not be past the order's expiry
  for:
  - evidence-1
  - justification
  - what
- id: order-store
  bytecode: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  has: 6040518051905090506001600b60003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020
  says: order() stores true at orders[msg.sender][hash] (slot 11) after hashing the order, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: code-here-notes
  code: '0x5b63655e93e1d805f770aa0f98a99d20c091a9fc'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b63655e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: an unverified EtherDelta-style exchange fills an order
    the maker stored with order() or signed with ECDSA; a maker whose account takes real code loses only the signed
    route. Bytecode only (candidate). Refuter agreed. Reader added a code check so the reviewer notes are backed;
    Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-or-sig, trade-eq and order-store show trade fills an order posted via order() or signed by its maker, so the direct path stays; no 1626ba7e, no other card for this address"
  claims: "cc05abea9f2b536b63c7543185b0a2e23d9979100c6703d01dc061ecb93c78c0"
related: []
---

## What happens

This unverified exchange contract fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders but can still post them on chain; an EIP-7702 delegation keeps signing.

## Evidence

- The [contract](https://etherscan.io/address/0x5b63655e93e1d805f770aa0f98a99d20c091a9fc#code)'s trade accepts an order if orders[maker][hash] is set or the ECDSA signer of its hash is the maker.
- Its [order](https://etherscan.io/address/0x5b63655e93e1d805f770aa0f98a99d20c091a9fc#code) function sets orders[msg.sender][hash] without a signature, so a maker can post the same order directly.

## Reviewer notes

### Mechanism

Unverified EtherDelta-style exchange (solc 0.4, no proxy, no delegatecall). trade, selector 0x0e9bb90b (EtherDelta's trade with a 12th address argument), body at 0x0d80: hash = sha256(this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce); requires (orders[user][hash] (slot 11) || ecrecover(keccak("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) && block.number <= expires && orderFills[user][hash] + amount <= amountGet (0x0ea2-0x1089), then moves balances in tokens (slot 10). order (0x0b927666, body 0x0af9) builds the same sha256 hash and sets orders[msg.sender][hash] = true (0x0c1b-0x0c8a) with no signature and no guard. cancelOrder (0x278b8c0e) needs orders[msg.sender][hash] or ecrecover == msg.sender (0x1432-0x1539); availableVolume (0xfb6e155f) repeats trade's test as a view. The three recoveries forward all remaining gas minus 25,050 (PUSH2 0x61da GAS SUB CALL). withdraw (0x2e1a7d4d) pays msg.sender its own tokens[0] balance by call; withdrawToken (0x9e281a98) transfers to msg.sender; neither takes a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: all three recovery calls pass the remaining gas minus 25,050, not a constant.
- Ruled out: an ERC-1271 or code-size path for makers with code: the runtime has no 0x1626ba7e and no EXTCODESIZE before the recoveries; the only EXTCODESIZE checks guard the token and account-levels calls.
- Ruled out: funds locked by migrating: withdraw and withdrawToken pay msg.sender without a signature, and order() posts orders directly; a maker's signed orders and their cancellation by signature both stop together, so nothing it signed becomes fillable and uncancellable.
- Ruled out: an owner path that moves funds: the admin (slot 0) can only change the admin, fee account, account-levels address and the four fee rates within bounds; the code's only value-moving CALLs are withdraw, withdrawToken and depositToken's transferFrom.
- Ruled out: a replay: the dossier lists none, and no recovery here reaches a sender-gas or fixed-gas failure.
- Ruled out: copies: the dossier lists none; this is the only address of its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
