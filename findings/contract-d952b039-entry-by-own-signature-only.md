---
id: contract-d952b039-entry-by-own-signature-only
format: 2
title: Relayed calls stop when a user's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A relayer sends the signed requests; a signer whose account takes real code cannot vouch there.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  code: bytecode
  code_url: https://etherscan.io/address/0xd952b039f6741261c411df64eb46c9e9b4ac6bec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish relayed calls before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: '6394051270'
  says: the runtime code has the 0x94051270 selector
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 5b6020604051602081039080840390855afa15
  says: the request check calls ecrecover with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 7f8baa579f00000000000000000000000000000000000000000000000000000000
  says: an empty recovery reverts with InvalidSignature (0x8baa579f)
  for:
  - action
  - evidence-2
  - what
- id: half-order
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code checks the ECDSA s-value against the half-order bound
  for:
  - evidence-2
- id: exec-sel
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 637aa2e8e9
  says: the code holds the 0x7aa2e8e9 selector of the call it makes for each request
  for:
  - what
- id: no-1271
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd952b039f6741261c411df64eb46c9e9b4ac6bec'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d952b039, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed no-vouch. Unverified 0xd952b039 (3,536 bytes):
    selector 0x94051270 checks the ECDSA s-value bound (half-order constant), calls ecrecover with all gas (STATICCALL
    0x738), reverts InvalidSignature (0x8baa579f) when it returns nothing, then calls the recovered account with
    selector 0x7aa2e8e9 (CALL 0x5c4); the value is refunded to msg.sender and coinbase is paid, so a relayer sends
    the batch. No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "9082d3107fa90045dc3bddc2b859462d2e2ff07eda65c3c246bc6da5954c45bd"
related: []
---

## What happens

Selector 0x94051270 takes signed requests, recovers each signer with ecrecover and reverts InvalidSignature when it returns nothing. The request then runs as the recovered account through a call with selector 0x7aa2e8e9; a relayer sends the batch, so the signer cannot vouch. A 7702 delegation works.

## Evidence

- The [code](https://etherscan.io/address/0xd952b039f6741261c411df64eb46c9e9b4ac6bec#code) exposes 0x94051270 and calls ecrecover with all gas.
- The [code](https://etherscan.io/address/0xd952b039f6741261c411df64eb46c9e9b4ac6bec#code) reverts InvalidSignature (0x8baa579f) when ecrecover returns nothing and checks the ECDSA s-value bound.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0xd952b039 (3,536 bytes). It exposes three selectors: 0x3644e515 (DOMAIN_SEPARATOR), 0x53153c28 and 0x94051270. The 0x94051270 body takes signed request items, hashes each request, checks the ECDSA s-value bound (0x7fff...20a0 at the half-order constant), calls ecrecover with all remaining gas (STATICCALL at 0x738) and reverts InvalidSignature (0x8baa579f) when it returns nothing (0x754-0x7b8). For each item it then calls the recovered account with selector 0x7aa2e8e9 and the item's calldata (CALL at 0x5c4). The transaction's msg.value is refunded to msg.sender and block.coinbase is paid (CALLs at 0x1d5 and 0x28a), so a relayer sends the batch. The signer's account is the recovered address, not the sender, so its code does not run first in the transaction. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the recovery reverts and the request does not run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: the batch needs the signed request; the relayer only submits it.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that runs the request.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: An admin fix: the code has no owner or setter selector; only a new deployment changes the check.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
