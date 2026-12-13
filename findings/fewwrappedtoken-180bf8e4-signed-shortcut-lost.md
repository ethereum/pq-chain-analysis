---
id: fewwrappedtoken-180bf8e4-signed-shortcut-lost
format: 2
title: fwARB holders whose accounts take real code lose permit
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
  address: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x180bf8e4d33a797ebb31c88b33f9892495f568b6#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 75445
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  fn: totalSupply()(uint256)
  is: '1816710444667279592796761'
  says: 'the token has a supply here: in use'
  for:
  - what
- id: symbol
  call: '0x180bf8e4d33a797ebb31c88b33f9892495f568b6'
  fn: symbol()(string)
  is: fwARB
  says: the token's symbol is fwARB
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (FewWrappedToken.sol:124-125), no ERC-1271 selector in code, direct approve (line 97) remains: PQ-19 fits."
  claims: "9735f421cc7e4451cdf811db0a5f170f8cef5cb063e74f94f2d82f9dede37bca"
related: []
---

## What happens

The fwARB token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x180bf8e4d33a797ebb31c88b33f9892495f568b6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x180bf8e4d33a797ebb31c88b33f9892495f568b6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address and differs between blocks 25,000,000 and 26,438,999.
- Ruled out: another signed function: the parent card's reading found none besides permit; this card relies on that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
