---
id: arbcaptoken-fde01064-signed-shortcut-lost
format: 2
title: ARBCAP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  name: ArbcapToken
  code: verified
  code_url: https://etherscan.io/address/0xfde01064bb15d998949b977d6f18dbc990758aa3#code
  copies: 2
  family: fc5186e19e420b38a56312fa969df188
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; calling approve directly keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit requires the recovered address to be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  file: lib/solady/src/tokens/ERC20.sol
  line: 202
  has: mstore(0x00, caller())
  says: approve stores the allowance under the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xfde01064bb15d998949b977d6f18dbc990758aa3'
  fn: symbol()(string)
  is: ARBCAP
  says: symbol or name at this address
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-fde01064, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArbcapToken (Arb Capital, ARBCAP), used at its own address: permit (solady ERC20.sol 389) calls
    the ecrecover precompile by staticcall (448) and requires the recovered address to equal the holder (454); approve
    (186) stores the allowance under caller() (202), so a holder whose account takes real code loses only permit.
    No ERC-1271 selector in the runtime code; not a proxy; totalSupply is 0 at block 26438999, and an idle address
    is filed like any other. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified
    source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (solady ERC20.sol 389) calls the ecrecover precompile (448) and requires the recovered address to equal the holder (454); approve (186) stores the allowance under caller() (202), so a holder with real code loses only permit"
  claims: "7b7ec70e7405eb03651f835cb1bae99d2653f2bd9dd13cca40a64ce9972a0a5e"
related: []
---

## What happens

Arb Capital (ARBCAP) lets a holder approve a spender by permit, an ECDSA-signed approval, or by calling approve directly. A holder whose account takes real code loses permit, but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xfde01064bb15d998949b977d6f18dbc990758aa3#code) recovers the signer with the ecrecover precompile and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfde01064bb15d998949b977d6f18dbc990758aa3#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, line 389) calls the ecrecover precompile by staticcall (448) and requires the recovered address to equal the holder (454) before the allowance is set. approve (186) stores the allowance under caller() (202). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a proxy: the dossier finds no proxy and no DELEGATECALL; totalSupply is 0 at this address, and an idle address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
