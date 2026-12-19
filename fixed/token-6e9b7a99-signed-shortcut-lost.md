---
id: token-6e9b7a99-signed-shortcut-lost
format: 2
title: LAURA holders whose accounts take real code lose permit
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
  address: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x6e9b7a9933800066f7b5520801d694a4eee7c7f3#code
  copies: 2
  family: cd9070a3be9f97864e53b88666aa0ff1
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
  bytecode: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  file: contracts/NEWGOLDEN.sol
  line: 226
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  file: contracts/NEWGOLDEN.sol
  line: 238
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  file: contracts/NEWGOLDEN.sol
  line: 184
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  file: contracts/NEWGOLDEN.sol
  line: 262
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x6e9b7a9933800066f7b5520801d694a4eee7c7f3'
  fn: symbol()(string)
  is: LAURA
  says: the token's symbol is LAURA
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit recovers via ecrecover (NEWGOLDEN.sol:238) and must equal owner (262), no 1271 selector; direct approve (184) stays open, a PQ-19 migration notice."
  claims: "261e2a6a0c5c4bdee9367b144df44676820cd2516fe2b4549f0c2a6cefc86e05"
related: []
---

## What happens

The LAURA token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6e9b7a9933800066f7b5520801d694a4eee7c7f3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6e9b7a9933800066f7b5520801d694a4eee7c7f3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/NEWGOLDEN.sol, line 226) builds its digest and recovers the signer on line 238; the recovered address must equal the holder (line 262) before the allowance is set. approve (contracts/NEWGOLDEN.sol, line 184) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
