---
id: fewwrappedtoken-c4ae7165-signed-shortcut-lost
format: 2
title: fwMSTRon holders whose accounts take real code lose permit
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
  address: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xc4ae7165b8923558528b1067cb4bed45dc249bf6#code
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
  bytecode: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: recover
  source: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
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
  source: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  fn: totalSupply()(uint256)
  is: '100527354891352559959615'
  says: 'the token has a supply here: it is in use'
  for:
  - what
- id: symbol
  call: '0xc4ae7165b8923558528b1067cb4bed45dc249bf6'
  fn: symbol()(string)
  is: fwMSTRon
  says: the token's symbol is fwMSTRon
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (FewWrappedToken.sol:124-125), no ERC-1271 selector, direct approve at line 97 remains: PQ-19 fits."
  claims: "fae6041778040aaaef93ef307b4d11f9282d6f2aeef39b394d3ca4e3025040c6"
related: []
---

## What happens

The fwMSTRon token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc4ae7165b8923558528b1067cb4bed45dc249bf6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc4ae7165b8923558528b1067cb4bed45dc249bf6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) recovers the signer on line 124 and requires it to equal the holder on line 125 before setting the allowance. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 an account with real code recovers nothing, so its permit is refused; a delegated account still recovers. This address's own state: supply and name read here, differing from the parent (fwSOL).

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
