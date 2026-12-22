---
id: unibroshook-f2747799-signed-shortcut-lost
format: 2
title: BROS holders whose accounts take real code lose permit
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
  address: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  name: UnibrosHook
  code: verified
  code_url: https://etherscan.io/address/0xf274779920bbc785d55c192c046c16b4d2cbd5c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07929c448b75265a63754cfc81043a5111235d91'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  file: solady/src/tokens/ERC20.sol
  line: 303
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  file: solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  file: solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered signer must be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  file: solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xf274779920bbc785d55c192c046c16b4d2cbd5c0'
  fn: symbol()(string)
  is: BROS
  says: the token's symbol is BROS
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
- who: r-f2747799, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: UnibrosHook token BROS, used at its own address: permit (solady ERC20.sol 303) recovers
    the signer with the ecrecover precompile (351) and requires it to be the holder (357); approve (172) sets the
    caller''s own allowance, so a holder whose account takes real code loses only permit. No ERC-1271 selector in
    the runtime code. totalSupply is 5e21 and the symbol BROS at this address; not a proxy. INFORMATIONAL PQ-19
    notice, not LOW. Draft written by the reader from the verified source; the refuter agreed with no objection,
    and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder with the ecrecover precompile at solady ERC20.sol 351 and compares it with owner at 357; approve at 172 is the direct twin; no ERC-1271 selector; supply 5e21"
  claims: "94191e9e4310fd64db7b4a539b77713acbb8109cfd7dd1bb1514d7c37d5c9df7"
related: []
---

## What happens

The Unibros (BROS) hook token lets a holder approve a spender with a signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf274779920bbc785d55c192c046c16b4d2cbd5c0#code) recovers the signer with the ecrecover precompile and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf274779920bbc785d55c192c046c16b4d2cbd5c0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (solady/src/tokens/ERC20.sol, line 303) recovers the signer by a staticcall to the ecrecover precompile on line 351 and requires the recovered address to equal owner on line 357 before the allowance is set. approve (line 172) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: not a proxy, and totalSupply is 5e21 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
