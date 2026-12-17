---
id: sparktoken-fe74f28b-signed-shortcut-lost
format: 2
title: SparkToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  name: SparkToken
  code: verified
  code_url: https://etherscan.io/address/0xfe74f28beadd608e4876042742991cc57ab7add5#code
  copies: 1
  upgradeable: 'no'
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
  bytecode: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  file: spark/SparkToken.sol
  line: 143
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  file: spark/SparkToken.sol
  line: 154
  has: address signer = ecrecover(
  says: permit recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  file: spark/SparkToken.sol
  line: 158
  has: if (signer == address(0) || signer != owner_) revert InvalidSignature();
  says: permit requires the signer to be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  file: spark/SparkToken.sol
  line: 92
  has: function approve(address spender, uint256 amount) external returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  file: spark/SparkToken.sol
  line: 93
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xfe74f28beadd608e4876042742991cc57ab7add5'
  fn: name()(string)
  is: ''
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
- who: r-fe74f28b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SparkToken implementation: permit (SparkToken.sol 143) recovers the signer with ecrecover (154)
    and requires the signer to be the holder and not zero (158); approve (92) sets the allowance of msg.sender (93),
    so a holder whose account takes real code loses only permit. The constructor sets _initialized (37), which blocks
    direct use. No ERC-1271 selector in the runtime code; name() is empty and totalSupply is 0 at block 26438999,
    and an implementation address is filed like any other. INFORMATIONAL PQ-19 notice, not LOW. Draft written by
    the reader from the verified source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SparkToken.sol 143) recovers the signer with ecrecover (154) and requires it to be the holder (158); approve (92) sets the allowance of msg.sender (93), so a holder with real code loses only permit"
  claims: "aee58362600868e64348102297d3cf85650c04e769404687cb2a72d709aecc8a"
related: []
---

## What happens

SparkToken, a token implementation lets a holder approve a spender by permit, an ECDSA-signed approval, or by calling approve directly. A holder whose account takes real code loses permit, but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xfe74f28beadd608e4876042742991cc57ab7add5#code) recovers the signer with the ecrecover precompile and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfe74f28beadd608e4876042742991cc57ab7add5#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (SparkToken.sol, line 143) recovers the signer with ecrecover (154) and requires the signer to be the holder and not zero (158) before the allowance is set (159). approve (92) sets the allowance of msg.sender (93). The constructor sets _initialized (37), which blocks direct use of the implementation. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused implementation: the constructor sets _initialized (37) to block direct use, and name() is empty with totalSupply 0 at this address; an implementation address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
