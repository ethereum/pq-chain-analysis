---
id: contract-a3726a81-entry-by-own-signature-only
format: 2
title: Market takes ECDSA-signed orders; traders moving to real code stop trading
status: candidate
severity: INFORMATIONAL
justification: A trader that moves to real code can no longer place orders here; the contract has no ERC-1271 path.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3726a81004ba90786f71ec9b4c3a39054cb6b00'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3726a81004ba90786f71ec9b4c3a39054cb6b00#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 19867
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xa3726a81004ba90786f71ec9b4c3a39054cb6b00'
  has: 5b600080600061247b89898989611049565b905060018161248a888a614892565b60408051600080825260208083018085529590955260ff90931681830152606081018a905260808101899052905160a08083019493601f198301938390039091019190865af115
  says: the order-signature helper builds a four-word input and calls address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xa3726a81004ba90786f71ec9b4c3a39054cb6b00'
  has: 600160a060020a0316600160a060020a031684600160a060020a031614604080519081016040528060168152602001
  says: the recovered signer is compared with an address read from the call's order data, ahead of the error text
    'MF matchOrders bad sig'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xa3726a81004ba90786f71ec9b4c3a39054cb6b00'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector never appears in the code
  for:
  - evidence-2
  - justification
  - what
- id: no1271b
  bytecode: '0xa3726a81004ba90786f71ec9b4c3a39054cb6b00'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector never appears in the code
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3726a81, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card never says the contract is dormant: all 13 markets are in their last phase and the last
    recoveries were in 2018 (block 6,905,219); What happens or the justification should say no market is open for
    orders today and that the owner (an EOA) can re-point the token to restart it; what-2 says ''the trader named
    in it [the order]''; the code compares with an address passed in the call''s data, so ''named in the call''
    is what the check shows (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified order market (bytecode): matchOrders recovers each order signature and requires it to
    equal an address in the call data, no ERC-1271 selector; the author found no direct order-placing path (not
    provable by one check, so a candidate) and moved it from PQ-19 to PQ-21. The refuter objected to the wording
    (''named in the call data'', fixed) and to the missing dormancy (all 13 markets in the last phase, no recoveries
    since ~block 6.9M, owner a live plain account that could restart one): no single re-runnable check backs a sentence
    about it, so it is in the reviewer notes and the header shows 0 calls in 90 days. Candidate INFORMATIONAL PQ-21.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ecrec, cmp, no1271 pass; ecrecover result compared with calldata maker, no ERC-1271 selector"
  claims: "e52b9715e7441cd5bec1917c27bf625c3e25f1bc650651172612a64082b5760d"
related: []
---

## What happens

Traders place orders in this market by signing them; the contract recovers each signer with ECDSA. It rejects an order unless the signer is the trader in the call data; no signer contract is asked. A trader whose account takes real code can no longer place orders; an EIP-7702 delegation still works.

## Evidence

- [The bytecode](https://etherscan.io/address/0xa3726a81004ba90786f71ec9b4c3a39054cb6b00#code) recovers the signer with the ecrecover precompile and holds the text "MF matchOrders bad sig".
- [The same bytecode](https://etherscan.io/address/0xa3726a81004ba90786f71ec9b4c3a39054cb6b00#code) contains neither ERC-1271 selector, so a signer contract is never asked.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Dispatcher entry 0x502f3fc9 takes two orders; for each it builds the order hash (internal 0x1049), recovers the signer with a CALL to address 1 (helper at 0x246a, called at 0x1458) and compares it with the maker address named in the calldata (0x1476-0x1492, EQ); a mismatch emits the contract's Error event with 'MF matchOrders bad sig' and skips the order. Under EIP-8151 the recovery returns nothing for a maker with real code, the output word stays zero and the comparison fails. The code has no STATICCALL and no ERC-1271 selector. A walk of every dispatcher entry shows that only 0x502f3fc9 reaches the 'MF createPos' (position) code; 8a75eb04 (unlockFunds), 882f3e16 (forceWithdraw) and bfbb0d11 (claimPayout) are direct calls reaching other code. Not shut down at the block (slot 1 holds only the owner address); owner and admin slots 0 and 1 are the same EOA. State: the refuter read all 13 markets as being in their last phase, with no recoveries since about block 6.9M; the live owner (a plain account) could restart one by re-pointing the token setter. No single re-runnable check backs a sentence about the 13 markets, so the card's header (0 calls in 90 days) carries it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (signed shortcut beside a direct call): no direct call reaches the position-creating code (dispatcher walk).
- Ruled out: PQ-14 (fixed gas): the precompile is called with all remaining gas (GAS opcode, 0x24cf).
- Ruled out: PQ-17: the signer is compared with the maker named in the order, not with a stored key.

### Questions

- Does any direct call place or change an order or position? The dispatcher walk says no, but a check cannot show an absence; a second reading of the bytecode should confirm it.
- Whose is the 11 ETH held, and does unlockFunds pay a trader back to the caller? The lockFunds events (logs) would show who deposited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
