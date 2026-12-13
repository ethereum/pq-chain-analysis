---
id: fewwrappedtoken-ebc5e4bf-signed-shortcut-lost
format: 2
title: fwMORPHO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220#code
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
  bytecode: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: function approve(address spender, uint value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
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
  source: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  fn: symbol()(string)
  is: fwMORPHO
  says: the token's symbol is fwMORPHO
  for:
  - what
- id: supply
  call: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  fn: totalSupply()(uint256)
  is: '2458940027478647747400728'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-earlier
  call: '0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '1800274454674936205871096'
  says: 'the supply was lower at block 24,000,000: it moved, so the token is in use'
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
  note: "tools/verify_card.py, another model, from --prepare: permit (FewWrappedToken.sol:124-125) uses ecrecover == owner with no ERC-1271; direct approve (line 97) remains; supply moved so in use; no other card."
  claims: "d19fe35d3dbdb8de51b6e2ad44febc6977a6508e03bc33e626b94677dc2b7712"
related: []
---

## What happens

The fwMORPHO token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xebc5e4bf39481d8d3b2e4ede7c834cf7a5177220#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) builds its digest and recovers the signer on line 124; the recovered address must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. The token's supply moved between blocks 24,000,000 and 26,438,999, so it is in use here.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply changed between blocks 24,000,000 and 26,438,999.
- Ruled out: another signed function: permit is the only ecrecover in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
