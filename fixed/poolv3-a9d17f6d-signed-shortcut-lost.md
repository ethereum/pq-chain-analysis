---
id: poolv3-a9d17f6d-signed-shortcut-lost
format: 2
title: kpkwstETH holders whose accounts take real code lose permit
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
  address: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0xa9d17f6d3285208280a1fd9b94479c62e0aaba64#code
  copies: 12
  family: 5a51b376fc75c23b5da697811e1e295d
  upgradeable: 'no'
value:
  usd: 1593375
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  file: lib/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  fn: totalSupply()(uint256)
  is: 3510943103474039003945
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 3825403813352550388158
  says: the supply was different at block 26,000,000, so it moved
  for:
  - what
- id: symbol
  call: '0xa9d17f6d3285208280a1fd9b94479c62e0aaba64'
  fn: symbol()(string)
  is: kpkwstETH
  says: the token's symbol is kpkwstETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:64-65) recovers via ECDSA and requires signer==owner with no ERC-1271; direct approve (ERC20.sol:136) remains; supply moved, no duplicate."
  claims: "65fe915e012c068e3134804860594023acc656620a06ecfb3e9d8c17a2720c7c"
related: []
---

## What happens

The kpkwstETH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved before the block, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0xa9d17f6d3285208280a1fd9b94479c62e0aaba64#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa9d17f6d3285208280a1fd9b94479c62e0aaba64#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 49) recovers the signer on line 64 and requires it to equal the holder (line 65) before setting the allowance. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. Same code hash as the family; state read here: name wstETH v3, symbol kpkwstETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply changed between blocks 26,000,000 and 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
