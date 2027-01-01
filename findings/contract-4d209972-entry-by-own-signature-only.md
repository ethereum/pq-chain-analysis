---
id: contract-4d209972-entry-by-own-signature-only
format: 2
title: Orders stop being placed when a user's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner sends the signed swap order; a user whose account takes real code cannot vouch there.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198#code
  proxy_of: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7cac404dfd9203e7e4f701061a17f8bccee25750'
value:
  usd: 226
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell users to finish placing orders before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  says: the EIP-1967 implementation slot holds 0x3c1a0ce9... at the block
  for:
  - evidence-1
  - what
- id: sel
  bytecode: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  has: 63ebedad7a
  says: the implementation code has the 0xebedad7a selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  has: 5b519020938a51948552878501528984015282015282805260015afa1561
  says: the signature check calls ecrecover with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: invalid-sig
  bytecode: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  has: 51638baa579f60e01b8152fd
  says: a failed or empty recovery reverts with InvalidSignature (0x8baa579f)
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198'
  fn: owner()(address)
  args: []
  is: '0x7cac404dfd9203e7e4f701061a17f8bccee25750'
  says: owner() returns 0x7cac404d... at the block
  for:
  - justification
  - what
- id: tx
  tx: '0xaac2ebe5c1f988062a9c2d5c7c86f38d5ad4a6b260ed69c9cb06f0377cda0ecd'
  to: '0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198'
  ok: true
  says: a real order transaction to the proxy succeeded at block 18,067,002
  for:
  - evidence-2
  - whose
- id: no-1271
  bytecode: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb'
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
- who: r-4d209972, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. The EIP-1967 proxy 0x4d209972
    runs unverified 0x3c1a0ce9 (slot 0x360894a1...bbc): selector 0xebedad7a loops over signed items, builds the
    EIP-712 digest, calls ecrecover with all gas (STATICCALL 0x4a5f) and reverts InvalidSignature (0x8baa579f) when
    it returns nothing. owner() returns 0x7cac404d..., the account that sent the real order tx 0xaac2ebe5... at
    block 18,067,002. No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "9be57cf3e8fd8ab8d9d740dee2e9c150c808a9167ccdbed26e0e77475d04940f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation recovers the order signer and reverts InvalidSignature on an empty recovery; the owner sends the order, not the signer; a real order succeeded."
  claims: "dd5a8e5bf3e4f32fdcdb34941f96deb7ab04da84a8618465cfb106fac3a8f376"
related: []
---

## What happens

The proxy runs implementation 0x3c1a0ce9, whose selector 0xebedad7a recovers the order signer with ecrecover and reverts InvalidSignature when it returns nothing. The owner sends the order, so a signer with real code cannot vouch; a 7702 delegation still works.

## Evidence

- The [proxy](https://etherscan.io/address/0x4d209972f07a1bf9fb353ae26c8d95a6a2a25198#code) delegates to 0x3c1a0ce9, which exposes 0xebedad7a and calls ecrecover.
- The [implementation](https://etherscan.io/address/0x3c1a0ce9c17162c572be1e2ac42047d0cd0e8ffb#code) reverts InvalidSignature when ecrecover returns nothing, and a real order transaction to the proxy succeeded.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The 209-byte EIP-1967 proxy 0x4d209972 delegates to implementation 0x3c1a0ce9 (22,215 bytes, unverified) through the slot 0x360894a1...bbc. The implementation exposes selector 0xebedad7a, a payable order function that loops over signed items, checks each item's deadline against block.timestamp, builds the EIP-712 digest (0x1901 prefix at 0x4a26) and calls ecrecover with all remaining gas (STATICCALL at 0x4a5f), reverting InvalidSignature (0x8baa579f) when it returns nothing. The implementation is an EIP-1967/UUPS contract with Ownable (owner() returns 0x7cac404d... at the block) and the Universal Router selectors 0x24856bc3 and 0x3593564c for the swap. The owner account 0x7cac404d sent the real order transaction at block 18,067,002; the signer is the user named in the order, not the sender. No ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the order reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: A direct path: placing an order needs the signed item; the owner only submits it.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that runs the order.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: An unused address: a real order transaction succeeded and the proxy holds 0.125 ETH (tx).
- Ruled out: Admin: the proxy is upgradeable and the owner 0x7cac404d can change the implementation; the action names the fix.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
