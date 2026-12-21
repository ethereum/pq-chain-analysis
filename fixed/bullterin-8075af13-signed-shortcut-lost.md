---
id: bullterin-8075af13-signed-shortcut-lost
format: 2
title: BULLTERIN holders whose accounts take real code lose permit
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
  address: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  name: Bullterin
  code: verified
  code_url: https://etherscan.io/address/0x8075af137c051019d21c6632c68cf1aa50d476c1#code
  copies: 5
  family: 205d754a61ef89c6a2937c7e5fe82621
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
  bytecode: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  file: Bullterin.sol
  line: 1798
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  file: Bullterin.sol
  line: 1813
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  file: Bullterin.sol
  line: 1518
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  file: Bullterin.sol
  line: 1814
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x8075af137c051019d21c6632c68cf1aa50d476c1'
  fn: symbol()(string)
  is: BULLTERIN
  says: the token's symbol is BULLTERIN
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit recovers with ECDSA only and requires signer == owner (Bullterin.sol:1813-1814), with no ERC-1271 path; approve (line 1518) still sets the caller's allowance directly."
  claims: "de1037b5b74411f593920f24c0185795d5b3b77315901f68dcdfc62a879073be"
related: []
---

## What happens

The BULLTERIN token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8075af137c051019d21c6632c68cf1aa50d476c1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8075af137c051019d21c6632c68cf1aa50d476c1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Bullterin.sol, line 1798) builds its digest and recovers the signer on line 1813; the recovered address must equal the holder (line 1814) before the allowance is set. approve (Bullterin.sol, line 1518) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
