---
id: sonix-fa122fef-signed-shortcut-lost
format: 2
title: SNX (Sonix) holders whose accounts take real code lose permit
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
  address: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  name: Sonix
  code: verified
  code_url: https://etherscan.io/address/0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1#code
  copies: 2
  family: 7523461ffdb9b0aab16d46158fe82f73
  upgradeable: 'no'
  admin: '0x9a748f09d774d453eee96da383813e63127fc875'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 1883
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 1898
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eq
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 1899
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder
  for:
  - evidence-1
- id: ecrecover-line
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 957
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the ecrecover precompile
  for:
  - evidence-1
- id: approve-body
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 1603
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  file: Sonix.sol
  line: 1604
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - evidence-2
- id: supply
  call: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1'
  fn: symbol()(string)
  is: SNX
  says: the token's symbol is SNX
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
- who: r-fa122fef, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sonix token SNX, used at its own address: permit (Sonix.sol 1883) recovers the signer with ECDSA.recover
    (1898), which ends in the ecrecover precompile (957), and requires signer == owner (1899); approve (1603) sets
    the allowance of _msgSender() (1604), so a holder whose account takes real code loses only permit. No ERC-1271
    selector in the runtime code. symbol() is SNX and totalSupply is 1e27 at block 26438999; not a proxy. INFORMATIONAL
    PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter agreed with no objection,
    and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Sonix.sol 1883) recovers with ECDSA.recover at 1898 and requires signer == owner at 1899; approve (1603) sets the caller's allowance at 1604; no ERC-1271 selector; supply 1e27"
  claims: "96480a2e5c4afefd6ece2bdbcc70d4bcd089d5e24cf192392dee006e638341de"
related: []
---

## What happens

The SNX token (Sonix) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfa122fefc7b7d1b15e3582bdba301eea7ee30aa1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Sonix.sol, line 1883) recovers the signer with ECDSA.recover on line 1898 and requires it to equal owner on line 1899 before the allowance is set; ECDSA.recover ends in the ecrecover precompile (line 957). approve (line 1603) sets the allowance of _msgSender() (1604). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: not a proxy, and totalSupply is 1e27 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
