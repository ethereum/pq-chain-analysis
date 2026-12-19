---
id: curvetricryptooptimizedweth-8cd52ee2-signed-shortcut-lost
format: 2
title: GHOBTCwstE holders whose accounts take real code lose permit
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
  address: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  name: CurveTricryptoOptimizedWETH
  code: verified
  code_url: https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code
  copies: 128
  family: 46920cb9d0cfac0ff3f44d8e967a945c
  upgradeable: 'no'
value:
  usd: 3049
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1540
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  file: CurveTricryptoOptimizedWETH.vy
  line: 1478
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  fn: totalSupply()(uint256)
  is: '1897463991779097039'
  says: the supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  fn: totalSupply()(uint256)
  at: 25500000
  is: '1897463991779097039'
  says: the same supply at block 25,500,000
  for:
  - what
- id: symbol
  call: '0x8cd52ee292313c4d851e71a7064f096504ab3ee9'
  fn: symbol()(string)
  is: GHOBTCwstE
  says: the token's symbol is GHOBTCwstE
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == _owner (vy:1580), no ERC-1271 selector, direct approve (vy:1478) remains: fits PQ-19."
  claims: "aeda1949930371bc53403225c88a36325dc50737d8e928a5dd73bb2fa1277883"
related: []
---

## What happens

The GHOBTCwstE pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply is the same at blocks 25,500,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTricryptoOptimizedWETH.vy, line 1540) recovers the signer on line 1580 and requires it to equal the holder before setting the allowance. approve (line 1478) sets the caller's own allowance. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: a different code: this address runs a 21,789-byte build of the same Vyper source; its permit and approve selectors are in its own code.
- Ruled out: a signer set or owner: the contract has no owner() answer and no proxy slots.
- Ruled out: the token's use today: the supply is the same at blocks 25,500,000 and 26,438,999, so it may be idle; it did differ at block 24,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
