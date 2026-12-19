---
id: fewwrappedtoken-76107dac-signed-shortcut-lost
format: 2
title: fwZRX holders whose accounts take real code lose permit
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
  address: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x76107daca41c995e9d94af27314818bc99cbdc80#code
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
  bytecode: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x76107daca41c995e9d94af27314818bc99cbdc80'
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
  source: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(address spender, uint value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  fn: symbol()(string)
  is: fwZRX
  says: the token's symbol is fwZRX
  for:
  - what
- id: supply
  call: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  fn: totalSupply()(uint256)
  is: '2819496827267291772643497'
  says: supply at the pinned block
  for:
  - what
- id: supply-a
  call: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '3254854689467214602868490'
  says: supply at block 24,000,000 differs
  for:
  - what
- id: supply-b
  call: '0x76107daca41c995e9d94af27314818bc99cbdc80'
  fn: totalSupply()(uint256)
  at: 25500000
  is: '3196455121405639729983767'
  says: supply at block 25,500,000 differs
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (FewWrappedToken.sol:124-125), no ERC-1271; direct approve (line 97) remains, matching PQ-19."
  claims: "34138f8058e0d66314b22be5028f63aa8174b1b2ddb21aaa971fef73f95eacc9"
related: []
---

## What happens

The fwZRX token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply changes over time.

## Evidence

- [permit](https://etherscan.io/address/0x76107daca41c995e9d94af27314818bc99cbdc80#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x76107daca41c995e9d94af27314818bc99cbdc80#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() differs at blocks 24,000,000, 25,500,000 and 26,438,999.
- Ruled out: a second signed function: only permit recovers a signature in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
