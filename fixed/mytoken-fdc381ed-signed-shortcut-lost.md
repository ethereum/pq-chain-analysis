---
id: mytoken-fdc381ed-signed-shortcut-lost
format: 2
title: QCDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0xfdc381edc0b2028693c5a3825621316bc2880275#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d6fa402a8d652e5433aa4d7cdb039547e6ae0df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; calling approve directly keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  file: MyToken.sol
  line: 2386
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  file: MyToken.sol
  line: 2403
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  file: MyToken.sol
  line: 2404
  has: if (signer != owner) {
  says: permit requires the signer to be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  file: MyToken.sol
  line: 434
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  file: MyToken.sol
  line: 435
  has: address owner = _msgSender();
  says: approve sets the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xfdc381edc0b2028693c5a3825621316bc2880275'
  fn: symbol()(string)
  is: QCDT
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
- who: r-fdc381ed, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyToken named QCDT, used at its own address: permit (MyToken.sol 2386) recovers the signer with
    ECDSA.recover (2403), which calls ecrecover (1155), and requires the signer to be the holder (2404); approve
    (434) sets the allowance of _msgSender() (435), so a holder whose account takes real code loses only permit.
    No ERC-1271 selector in the runtime code; not a proxy; totalSupply is 0 at block 26438999, and an idle address
    is filed like any other. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified
    source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (MyToken.sol 2386) recovers the signer with ECDSA.recover (2403) and requires it to be the holder (2404); approve (434) sets the allowance of _msgSender() (435), so a holder with real code loses only permit"
  claims: "bdfb8a3f82c49802ab1689f8c955ce542f4db5d64d871afe3baefea80f9ba914"
related: []
---

## What happens

The QCDT token (MyToken) lets a holder approve a spender by permit, an ECDSA-signed approval, or by calling approve directly. A holder whose account takes real code loses permit, but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xfdc381edc0b2028693c5a3825621316bc2880275#code) recovers the signer with the ecrecover precompile and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfdc381edc0b2028693c5a3825621316bc2880275#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (MyToken.sol, line 2386) recovers the signer with ECDSA.recover (2403), which calls ecrecover (1155), and requires the signer to be the holder (2404) before the allowance is set (2407). approve (434) sets the allowance of _msgSender() (435). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a proxy: the dossier finds no proxy and no DELEGATECALL; totalSupply is 0 at this address, and an idle address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
