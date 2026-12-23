---
id: contract-2136bbba-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer post orders here
status: candidate
severity: INFORMATIONAL
justification: Only a maker that moves its account to real code loses order-making; deposits stay withdrawable.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  code: bytecode
  code_url: https://etherscan.io/address/0x2136bbba2edca21afdddee838fff19ea70d10f03#code
  copies: 10
  family: 01b15f7ac572c67c33732141be4d4f79
  upgradeable: 'no'
value:
  usd: 5394
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post and settle orders, or withdraw, before moving a maker account to real code; withdrawals need no signature.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 600160a060020a038916926001926080818101939182900301816000866161da5a03f11561000257505060405151600160a060020a03161480156104ee5750874311155b
  says: trade calls precompile 1 with all gas but 25,050, compares the recovered address with the maker and checks
    the expiry block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade
  selector: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the code has the signed-order trade function
  for:
  - evidence-1
  - what
- id: no-order
  selector: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: there is no function that posts an order on chain
  for:
  - justification
- id: cancel
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 600160a060020a038581163390911614610b4557610002565b6000818152600160209081526040918290208c9055
  says: the cancel function requires the maker to be the caller and marks the order filled, with no signature
  for:
  - what
- id: withdraw
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 33600160a060020a03166000908152600080516020610ed583398151915260205260409020548190101561
  says: withdraw checks the caller's own ETH balance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wcall
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 33600160a060020a03166000818152600080516020610ed58339815191526020526040808220939093559151909183919081818185876185025a03f1
  says: withdraw lowers the caller's balance and sends the ETH to the caller with all gas but 34,050
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 33600160a060020a03166000908152600080516020610ed58339815191526020526040902054610ddf9034
  says: deposit adds the sent ETH to the caller's own balance
  for:
  - whose
- id: fee-account
  call: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  fn: feeAccount()(address)
  is: '0x1ed014aec47fae44c9e55bac7662c0b78ae61798'
  says: the fee account
  for:
  - whose
- id: fee-balance
  call: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x1ed014aec47fae44c9e55bac7662c0b78ae61798'
  is: 0
  says: the fee account holds no ETH balance in the exchange
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  is: 2988962059566302094
  says: the exchange holds about 2.99 ETH
  for:
  - whose
- id: order-sel
  selector: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  fn: order(address,uint256,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: an order() function with signature arguments is in the code
  for:
  - evidence-1
  - what
- id: order-log
  bytecode: '0x2136bbba2edca21afdddee838fff19ea70d10f03'
  has: 331660c082015260ff851660e08201526101008101849052610120810183905290517f91daf02b6d1454acd74c097a67e389a9d9371da3ff51366947022dc36748ce4d918190036101400190a1
  says: order() logs Order(...) with the caller as user and v,r,s, and writes no storage
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2136bbba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1: an order() function (selector 0x93f0bb51) exists and logs the signed order
    on chain; the card should say order() only broadcasts a signed order and trade() still requires the maker''s
    signature, not that no order() function exists. (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to entry-by-own-signature-only (PQ-21, INFORMATIONAL), candidate on bytecode.
    The exchange fills an order only when ecrecover returns the maker, with no ERC-1271 path; withdrawals and cancels
    need no signature, and withdrawals forward all gas, so nothing locks. Correction by the reader, on the refuter''s
    objection: the card said no on-chain order function exists, but order() (0x93f0bb51) exists and only emits an
    Order event that trade() never reads; What happens and the first Evidence bullet now say so, with the refuter''s
    order-sel and order-log checks. The fee account (EtherDelta''s admin elsewhere) holds no ETH here, so the 2.99
    ETH is depositors''; project empty.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks and disassembly show trade() requires ecrecover == user with no orders-mapping alternative; order() (0x93f0bb51) only emits a log; withdraw needs no signature."
  claims: "d987912f2f44542ff07d0a79b4aaa9eace66e01b4fded4875062d411a540040f"
related: []
---

## What happens

This exchange fills an order only when the maker's ECDSA signature recovers to the maker; its order() only logs one, which trade() never reads. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. Withdrawals and cancels need no signature.

## Evidence

- [Contract code](https://etherscan.io/address/0x2136bbba2edca21afdddee838fff19ea70d10f03#code): trade() checks the order's ecrecover signer against the maker; order() only emits an event.
- [Contract code](https://etherscan.io/address/0x2136bbba2edca21afdddee838fff19ea70d10f03#code): withdraw() debits the caller's balance and pays the caller, with no signature.

## Reviewer notes

### Mechanism

Unverified 2016-style exchange (old solc). trade(0x0a19b14a) hashes the order with sha256(tokenGet, amountGet, tokenGive, amountGive, expires, nonce), calls precompile 1 with all gas but 25,050 and requires the recovered address to equal the user argument, block.number <= expires, and the order's filled amount plus the trade to stay within amountGet; then it moves balances. There is no orders mapping set by a direct call: the selector of order(address,uint256,address,uint256,uint256,uint256) is absent. Selector 0x74e60a48 recomputes the hash, requires user == caller and marks the order filled (a cancel without signature). Selector 0x93f0bb51 only emits an event. deposit(), depositToken, withdraw and withdrawToken act on the caller's own balance with no signature; withdraw sends ETH with all gas but 34,050. A maker that moves its account to real code keeps its funds and can still take others' orders, but cannot make orders.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: every call gives GAS minus 25,050, so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch: trade has no other call before the comparison with the maker.
- Ruled out: a direct way to place an order: no order() selector in the code; 0x93f0bb51 only logs.
- Ruled out: locked funds: withdraw and withdrawToken need no signature and forward all but 34,050 gas.
- Ruled out: the fee account 0x1ed014aec47fae44c9e55bac7662c0b78ae61798 is the address that is EtherDelta's admin elsewhere; it is a lead only, no project is named. It holds no ETH balance here, so the ETH is depositors'.
- Ruled out: nine other addresses run this code; this card is this address's own state. The dossier counts 0 calls in the 90 days to the block.
- Ruled out: A direct way to post an order: order() (selector 0x93f0bb51) exists but only emits an Order event and writes no storage; trade() never reads it, so filling still needs the maker's signature (PQ-21, not PQ-19). The no-order check tests only the later 6-argument order() selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
