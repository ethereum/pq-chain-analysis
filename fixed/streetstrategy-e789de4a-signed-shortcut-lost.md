---
id: streetstrategy-e789de4a-signed-shortcut-lost
format: 2
title: STREET holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe789de4a9f6cda9c829e6bb9c96452331738fbfc'
  name: StreetStrategy
  code: verified
  code_url: https://etherscan.io/address/0xae0afddc6559a8d612b0cbd6776039e4bcd49f41#code
  proxy_of: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  copies: 1
  upgradeable: 'yes'
  admin: '0x019817ad02a31b990433542097be29d97613e8cb'
value:
  usd: 911
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xae0afddc6559a8d612b0cbd6776039e4bcd49f41'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xe789de4a9f6cda9c829e6bb9c96452331738fbfc'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has a supply at this proxy: it is in use here'
  for:
  - what
- id: symbol
  call: '0xe789de4a9f6cda9c829e6bb9c96452331738fbfc'
  fn: symbol()(string)
  is: STREET
  says: the token's symbol is STREET
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e789de4a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is a proxy whose EIP-1967 slot names the StreetStrategy implementation; the token
    state is the proxy''s. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds its digest and calls the ecrecover
    precompile with all the gas (line 448); the recovered address must equal the holder (line 454) before the allowance
    is set. approve (line 186) sets the caller''s own allowance. Neither isValidSignature selector is in the implementation''s
    code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused;
    a delegated account still recovers. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: permit recovers through the precompile and must match the holder, with no ERC-1271 path, and a direct approve exists. PQ-19 migration-notice at INFORMATIONAL, with liveness impact and an action that starts with a verb, follows the rules."
  claims: "daa0b3c18cfe0734fc0c57a85ba4a0f295fb1bcc28c077b63403d0608998cf8d"
related: []
---

## What happens

The STREET token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xae0afddc6559a8d612b0cbd6776039e4bcd49f41#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xae0afddc6559a8d612b0cbd6776039e4bcd49f41#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is a proxy whose EIP-1967 slot names the StreetStrategy implementation; the token state is the proxy's. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds its digest and calls the ecrecover precompile with all the gas (line 448); the recovered address must equal the holder (line 454) before the allowance is set. approve (line 186) sets the caller's own allowance. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation's code, and permit has no such branch.
- Ruled out: a fixed gas amount: the recovery gets all the gas (line 448).
- Ruled out: an unused address: totalSupply() through this proxy is 1,000,000,000 tokens of 18 decimals.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
