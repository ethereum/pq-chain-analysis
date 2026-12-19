---
id: poolv3-9396dcbf-signed-shortcut-lost
format: 2
title: kpkWETH holders whose accounts take real code lose permit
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
  address: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0x9396dcbf78fc526bb003665337c5e73b699571ef#code
  copies: 12
  family: 5a51b376fc75c23b5da697811e1e295d
  upgradeable: 'no'
value:
  usd: 613855
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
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
  source: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  file: lib/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: totalSupply()(uint256)
  is: 945125317721211567794
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-a
  call: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: totalSupply()(uint256)
  at: 24000000
  is: 3673815585245136481851
  says: the supply at block 24,000,000 was different
  for:
  - what
- id: supply-b
  call: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 1117914182298867812021
  says: the supply at block 26,000,000 was different again
  for:
  - what
- id: symbol
  call: '0x9396dcbf78fc526bb003665337c5e73b699571ef'
  fn: symbol()(string)
  is: kpkWETH
  says: the token's symbol is kpkWETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20Permit.sol:64-65), no ERC-1271 path; direct approve (ERC20.sol:136) remains, matching PQ-19."
  claims: "346dec0f860f3393b5f5204f35ef15d8819519d55ab78940e40df5997e54ccba"
related: []
---

## What happens

The kpkWETH pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its supply moved between blocks 24,000,000 and 26,438,999. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9396dcbf78fc526bb003665337c5e73b699571ef#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9396dcbf78fc526bb003665337c5e73b699571ef#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 49) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: the supply read at three blocks differs (24,000,000, 26,000,000, 26,438,999).
- Ruled out: a different product from the parent card's token: this address's name, symbol and supply are its own (WETH Market, kpkWETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
