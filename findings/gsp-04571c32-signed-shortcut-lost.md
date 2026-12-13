---
id: gsp-04571c32-signed-shortcut-lost
format: 2
title: GLP holders whose accounts take real code lose permit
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
  address: '0x04571c32a4e1c5f39bc3a238cb95b215058c432c'
  name: GSP
  code: verified
  code_url: https://etherscan.io/address/0x78d43a889f42a344fe98c3fb9455791dc8178d55#code
  proxy_of: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  copies: 44
  family: e7a71350dd660be1bc6291e7becfe249
  upgradeable: 'no'
value:
  usd: 232740
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  file: contracts-v2/DODOGasSavingPool/GasSavingPool/impl/GSPVault.sol
  line: 334
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  file: contracts-v2/DODOGasSavingPool/GasSavingPool/impl/GSPVault.sol
  line: 362
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  file: contracts-v2/DODOGasSavingPool/GasSavingPool/impl/GSPVault.sol
  line: 293
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x78d43a889f42a344fe98c3fb9455791dc8178d55'
  file: contracts-v2/DODOGasSavingPool/GasSavingPool/impl/GSPVault.sol
  line: 364
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x04571c32a4e1c5f39bc3a238cb95b215058c432c'
  fn: totalSupply()(uint256)
  is: 111302512691
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x04571c32a4e1c5f39bc3a238cb95b215058c432c'
  fn: symbol()(string)
  is: GLP
  says: the token's symbol is GLP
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (GSPVault.sol:362-364), no ERC-1271, direct approve (line 293) remains; no duplicate at this address."
  claims: "d39a89f8512b4013bd651156bf21a387e4146efbc05b3fad51f1f9b869128a32"
related: []
---

## What happens

This GLP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x78d43a889f42a344fe98c3fb9455791dc8178d55#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x78d43a889f42a344fe98c3fb9455791dc8178d55#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (GSPVault.sol, line 334) builds its digest and recovers the signer on line 362; the recovered address must equal the holder (line 364) before the allowance is set. approve (line 293) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a 45-byte clone of the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 44 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() here is 111,302,512,691 base units and the name is GSP_04571c32.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
