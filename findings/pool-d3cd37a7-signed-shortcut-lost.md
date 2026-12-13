---
id: pool-d3cd37a7-signed-shortcut-lost
format: 2
title: MPL-mcUSDC2 holders whose accounts take real code lose permit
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
  address: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xd3cd37a7299b963bbc69592e5ba933388f70dc88#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 195798
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  file: modules/erc20/contracts/ERC20.sol
  line: 75
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  file: modules/erc20/contracts/ERC20.sol
  line: 96
  has: address recoveredAddress = ecrecover(digest, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  file: modules/erc20/contracts/ERC20.sol
  line: 60
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  file: modules/erc20/contracts/ERC20.sol
  line: 98
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  fn: name()(string)
  is: M11 Credit Maple Pool USDC2
  says: the token's name
  for:
  - what
- id: symbol
  call: '0xd3cd37a7299b963bbc69592e5ba933388f70dc88'
  fn: symbol()(string)
  is: MPL-mcUSDC2
  says: the token's symbol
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:96,98), no isValidSignature selector, direct approve exists (line 60): PQ-19 fits."
  claims: "0d9a7a4ad350e0406ccf605ef9f8448b9e0cb508a66512ea431d5e06bb5e3122"
related: []
---

## What happens

The M11 Credit Maple Pool USDC2 share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd3cd37a7299b963bbc69592e5ba933388f70dc88#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd3cd37a7299b963bbc69592e5ba933388f70dc88#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (modules/erc20/contracts/ERC20.sol, line 75) builds its digest and recovers the signer on line 96; the recovered address must equal the holder (line 98) before the allowance is set. approve (line 60) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in this address's code and permit has no such branch (lines 75-102).
- Ruled out: an unused copy: totalSupply() is non-zero at this address (read here, not copied from the parent card; the parent is a different pool, MPLdirUSDC1).
- Ruled out: another signed function: the only ecrecover in the source is in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
