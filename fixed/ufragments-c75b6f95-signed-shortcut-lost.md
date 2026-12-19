---
id: ufragments-c75b6f95-signed-shortcut-lost
format: 2
title: JOBS holders whose accounts take real code lose permit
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
  address: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  name: UFragments
  code: verified
  code_url: https://etherscan.io/address/0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32ea31175a9b1de5bfcdf4771990b6d7184a5c5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  file: UFragments.sol
  line: 944
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  file: UFragments.sol
  line: 961
  has: require(owner == ecrecover(digest, v, r, s));
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  file: UFragments.sol
  line: 895
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db'
  fn: symbol()(string)
  is: JOBS
  says: the token's symbol is JOBS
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (UFragments.sol:961) requires owner == ecrecover with no 1271 selector in code, and approve (line 895) sets the caller's allowance directly: PQ-19 holds."
  claims: "b726445402adfe793fb769580e4f2a7899c19059298a18edcefab8bece04de99"
related: []
---

## What happens

The JOBS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc75b6f95f99c7fbad96b6e1bbd7ef99fd917f9db#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (UFragments.sol, line 944) builds its digest and recovers the signer on line 961; the recovered address must equal the holder (line 961) before the allowance is set. approve (UFragments.sol, line 895) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
