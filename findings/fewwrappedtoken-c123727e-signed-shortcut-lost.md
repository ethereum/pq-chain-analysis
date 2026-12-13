---
id: fewwrappedtoken-c123727e-signed-shortcut-lost
format: 2
title: fwTSLAon holders whose accounts take real code lose permit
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
  address: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xc123727e8bf0d61edc8dcfa66b545929056fa8d0#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(address spender, uint value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  fn: totalSupply()(uint256)
  is: '3207838385366162831897'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xc123727e8bf0d61edc8dcfa66b545929056fa8d0'
  fn: symbol()(string)
  is: fwTSLAon
  says: the token's symbol is fwTSLAon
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FewWrappedToken.sol:124-125) recovers with ecrecover and requires owner equality; approve (line 97) is the direct twin; no ERC-1271, no other signed path."
  claims: "f52b2713700a1ada00c58c576c774d3c128d0279b7385c149c5940af069c9e19"
related: []
---

## What happens

The fwTSLAon token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc123727e8bf0d61edc8dcfa66b545929056fa8d0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc123727e8bf0d61edc8dcfa66b545929056fa8d0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is non-zero at this address and differs from the first copy's, so it is its own deployment (name Few Wrapped Tesla (Ondo Tokenized)).
- Ruled out: a fixed-gas recovery: permit calls ecrecover directly with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
