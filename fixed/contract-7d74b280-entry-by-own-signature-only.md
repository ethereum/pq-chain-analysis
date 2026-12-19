---
id: contract-7d74b280-entry-by-own-signature-only
format: 2
title: Opium order matching shuts out makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Every order needs its maker's ECDSA signature; a maker whose account takes real code can no longer
  trade here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d74b2808d79af9224a8be9afe48c3c50337d7c2#code
  copies: 2
  family: 2e95acfdc8fe4c708aa0cdc59a7e4e59
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Give makers a path without ECDSA, such as ERC-1271 or approving an order by their own call, before they
  move to real code.
evidence_level: bytecode
checks:
- id: create
  selector: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  fn: create((address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes),(address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes),(uint256,uint256,uint256[],address,address,address),bool)
  says: the code has Opium's create function that settles a buy and a sell order
  for:
  - justification
  - what
- id: swap
  selector: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  fn: swap((address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes),(address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes))
  says: the code has Opium's swap function that settles two orders
  for:
  - justification
  - what
- id: cancel
  selector: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  fn: cancel((address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes))
  says: a maker can cancel an order by a direct call
  for:
  - what
- id: withdraw
  selector: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  fn: withdraw()
  says: balances are withdrawn by a direct call
  for:
  - what
- id: ecrecover
  bytecode: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  has: 6001868285856040516000815260200160405260405161301294939291906144ea565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  has: 4d415443483a5349474e41545552455f4e4f545f5645524946494544
  says: the code reverts with MATCH:SIGNATURE_NOT_VERIFIED when an order's signature does not match its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registry
  storage: '0x7d74b2808d79af9224a8be9afe48c3c50337d7c2'
  slot: '0x1'
  is: '0x0000000000000000000000008287ffad78b4d9e2f6dd9650fd0d101088f477bc'
  says: the contract uses the Opium registry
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
- who: r-7d74b280-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified code; read from bytecode. Dispatcher selectors match Opium Match: create(Order,Order,Derivative,bool)
    0x2eb316d0, swap(Order,Order) 0x614aba2e, cancel(Order) 0x28c5858c, withdraw() 0x3ccfd60b. Storage slot 1 holds
    the Opium registry 0x8287ffad78b4d9e2f6dd9650fd0d101088f477bc, whose token spender 0x0ac02bc60653089ee15194a99b6e8c013005d8a6
    lists this address in getWhitelist(). The code calls the ecrecover precompile (address 1) with all remaining
    gas and reverts MATCH:SIGNATURE_NOT_VERIFIED when the recovered address does not equal the order''s maker. INFORMATIONAL
    PQ-21 under entry-by-own-signature-only (was LOW); a candidate on bytecode evidence, as the author found and
    the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks pass at the block; PQ-21 fits (placing a signed order, no direct call places one; cancel/withdraw are different acts), INFORMATIONAL migration-notice is right, format limits hold, and the unverified-code reading is disclosed as an open question on a candidate."
  claims: "3d9ebd7c221b6298e12ed9537da2854e70ab9c93ca4c7633a5a342724d9679fb"
related: []
---

## What happens

This Opium matching contract settles pairs of trade orders through Opium's registry. Each order is accepted only with its maker's ECDSA signature, so a maker with real code cannot trade here; an EIP-7702 delegation keeps working. Cancel and withdraw stay direct calls.

## Evidence

- The [contract code](https://etherscan.io/address/0x7d74b2808d79af9224a8be9afe48c3c50337d7c2#code) recovers the order signer with ecrecover and reverts with MATCH:SIGNATURE_NOT_VERIFIED; it has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code; read from bytecode. Dispatcher selectors match Opium Match: create(Order,Order,Derivative,bool) 0x2eb316d0, swap(Order,Order) 0x614aba2e, cancel(Order) 0x28c5858c, withdraw() 0x3ccfd60b. Storage slot 1 holds the Opium registry 0x8287ffad78b4d9e2f6dd9650fd0d101088f477bc, whose token spender 0x0ac02bc60653089ee15194a99b6e8c013005d8a6 lists this address in getWhitelist(). The code calls the ecrecover precompile (address 1) with all remaining gas and reverts MATCH:SIGNATURE_NOT_VERIFIED when the recovered address does not equal the order's maker. In upstream Opium source, create and swap validate both orders' signatures with no bypass when the maker is the caller; cancel requires msg.sender == maker and withdraw pays msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: Fixed gas: the ecrecover call passes GAS (all remaining gas), not a constant.
- Ruled out: Proxy: the EIP-1967 implementation slot is zero; the code is this address's own.

### Questions

- The code is unverified: the reading of create/swap (no direct path for a maker who is the caller) rests on upstream Opium source of a later version; confirm against a verified copy or decompilation.
- When was this contract last used to settle orders? It needs a log read of its Create/Swap events.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
