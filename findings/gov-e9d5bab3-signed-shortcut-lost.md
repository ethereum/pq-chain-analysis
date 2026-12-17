---
id: gov-e9d5bab3-signed-shortcut-lost
format: 2
title: WENODE holders whose accounts take real code lose signed vote delegation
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
  address: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  name: Gov
  code: verified
  code_url: https://etherscan.io/address/0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123#code
  copies: 2
  family: ce59f2cfb3c8a23e5e8457a753e27dbc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - notes
- id: delegate-fn
  selector: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - notes
- id: bysig-body
  source: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  file: Gov.sol
  line: 152
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  file: Gov.sol
  line: 156
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  file: Gov.sol
  line: 160
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  file: Gov.sol
  line: 139
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123'
  fn: symbol()(string)
  is: WENODE
  says: the token's symbol is WENODE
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
- who: r-e9d5bab3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: Gov token WENODE: delegateBySig (Gov.sol 152) recovers the signer with ecrecover (156)
    and delegates that signer''s votes (160); delegate (139) delegates the caller''s own votes, so a holder whose
    account takes real code loses only the signed delegation. No ERC-1271 selector in the code. Supply 1e27 at this
    address, not a proxy. INFORMATIONAL PQ-19 notice, not LOW. Same shape as the reviewed Gov card gov-da8a1f5e.
    Draft written by the reader from the verified source and reads at the block; the refuter agreed with no objection.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer at Gov.sol 156 and delegates its votes at 160, delegate at 139 is the direct twin, no ERC-1271 selector, supply 1e27 at this address"
  claims: "c1b35487642ee163157417ea91a440f81fd200a1edf5b4b87ed4d396202e0915"
related: []
---

## What happens

The WENODE token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xe9d5bab3d6dfbde74dc8f5d7a26587b5165be123#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (Gov.sol, line 152) recovers the signer on line 156 and delegates that signer's votes on line 160. delegate (Gov.sol, line 139) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except delegateBySig.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
