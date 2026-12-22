---
id: pool-fa0f3077-signed-shortcut-lost
format: 2
title: Stargate Frax-LP holders whose accounts take real code lose permit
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
  address: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xfa0f307783ac21c39e939acff795e27b650f6e68#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 3321
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  fn: name()(string)
  is: Frax-LP
  says: this address is the Frax-LP token
  for:
  - what
- id: supply
  call: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  fn: totalSupply()(uint256)
  is: '57128581091'
  says: 'the token has a supply here: it is in use'
  for:
  - what
- id: no-1271
  bytecode: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  file: contracts/LPTokenERC20.sol
  line: 113
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xfa0f307783ac21c39e939acff795e27b650f6e68'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the holder
  for:
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (LPTokenERC20.sol:130-131), no ERC-1271 in code; direct approve (line 81) remains, which is PQ-19."
  claims: "77d533cb088a71d3b7debe243d19fad5a5f8e33b0b3f8a7379e72be4c81e6b2d"
related: []
---

## What happens

The Frax-LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfa0f307783ac21c39e939acff795e27b650f6e68#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfa0f307783ac21c39e939acff795e27b650f6e68#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 131) before the allowance is set. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: this address is the Frax-LP pool with its own supply, read here.
- Ruled out: its code hash differs from the parent Metis pool's (constructor arguments); the source lines checked here are the same ones.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
