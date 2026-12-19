---
id: fractionai-d5a2d54b-signed-shortcut-lost
format: 2
title: FAI holders whose accounts take real code lose permit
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
  address: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  name: FractionAI
  code: verified
  code_url: https://etherscan.io/address/0xd5a2d54b828b984a5a37ec7e400a96921958970b#code
  copies: 3
  family: f5cb24d5f42cb85da47d545ff802e752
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
  bytecode: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  file: FractionAI.sol
  line: 1798
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  file: FractionAI.sol
  line: 1813
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  file: FractionAI.sol
  line: 1518
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  file: FractionAI.sol
  line: 1814
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xd5a2d54b828b984a5a37ec7e400a96921958970b'
  fn: symbol()(string)
  is: FAI
  says: the token's symbol is FAI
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (FractionAI.sol:1813-1814) checks only an ECDSA signer equal to the owner, with no ERC-1271 path; approve (line 1518) sets the caller's own allowance; no other cards for this address."
  claims: "9aec64a2440b75793f990a36a9c650f1c03c6ff70efcf5ef8cb01e638094ca4f"
related: []
---

## What happens

The FAI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5a2d54b828b984a5a37ec7e400a96921958970b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd5a2d54b828b984a5a37ec7e400a96921958970b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (FractionAI.sol, line 1798) builds its digest and recovers the signer on line 1813; the recovered address must equal the holder (line 1814) before the allowance is set. approve (FractionAI.sol, line 1518) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
