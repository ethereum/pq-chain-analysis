---
id: poolv3-f00b548f-signed-shortcut-lost
format: 2
title: Gearbox WETH pool holders whose accounts take real code lose permit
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
  address: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0xf00b548f1b69cb5ee559d891e03a196fb5101d4a#code
  copies: 12
  family: 5a51b376fc75c23b5da697811e1e295d
  upgradeable: 'no'
value:
  usd: 29338
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  file: lib/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  fn: name()(string)
  is: Gearbox WETH v3
  says: the token's name is Gearbox WETH v3
  for:
  - what
- id: supply
  call: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  fn: totalSupply()(uint256)
  is: '15494378501433123799'
  says: the supply at the pinned block
  for:
  - what
- id: supply-early
  call: '0xf00b548f1b69cb5ee559d891e03a196fb5101d4a'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '20509357459438362181'
  says: the supply at block 25,000,000 differs, so it moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (ERC20Permit.sol:64-65); no ERC-1271 selector in code; direct approve (ERC20.sol:136) remains, matching PQ-19."
  claims: "362a96aa5643ed3c83e8f1bb990374c872182c55c04f84897077b17e5c06124d"
related: []
---

## What happens

The Gearbox WETH v3 pool share token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between blocks 25,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0xf00b548f1b69cb5ee559d891e03a196fb5101d4a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf00b548f1b69cb5ee559d891e03a196fb5101d4a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 49) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch.
- Ruled out: an unused copy: the supply at this address moved between blocks 25,000,000 and 26,438,999.
- Ruled out: this address is the pool of Gearbox WETH v3, not the parent card's KPKfrxUSD token; only the code is the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
