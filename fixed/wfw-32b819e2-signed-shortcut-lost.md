---
id: wfw-32b819e2-signed-shortcut-lost
format: 2
title: WFW holders whose accounts take real code lose permit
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
  address: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  name: WFW
  code: verified
  code_url: https://etherscan.io/address/0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a#code
  copies: 2
  family: 5d8eadd778c9b7a96090e9d73e93b634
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
  bytecode: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  file: WFW.sol
  line: 128
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  file: WFW.sol
  line: 159
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  file: WFW.sol
  line: 73
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  file: WFW.sol
  line: 162
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  fn: totalSupply()(uint256)
  is: 69420420000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a'
  fn: symbol()(string)
  is: WFW
  says: the token's symbol is WFW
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (WFW.sol:159-162) requires ecrecover to equal the owner and has no ERC-1271 path; approve (line 73) sets the caller's allowance directly; all checks passed on the node."
  claims: "1f7a83e22d60feb6539128cb20c7fa99a98b37506523380bc4e9c56edcca50c9"
related: []
---

## What happens

The WFW token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x32b819e2306e77dcb1c4a6fb7a796da69b9e356a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (WFW.sol, line 128) builds its digest and recovers the signer on line 159; the recovered address must equal the holder (line 162) before the allowance is set. approve (WFW.sol, line 73) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 69,420,420,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
