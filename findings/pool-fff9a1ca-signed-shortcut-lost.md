---
id: pool-fff9a1ca-signed-shortcut-lost
format: 2
title: MPL-mcWETH1 holders whose accounts take real code lose permit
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
  address: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 17182
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  file: modules/erc20/contracts/ERC20.sol
  line: 75
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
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
  source: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  file: modules/erc20/contracts/ERC20.sol
  line: 60
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  file: modules/erc20/contracts/ERC20.sol
  line: 98
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  fn: totalSupply()(uint256)
  is: 10835131297001814544
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3'
  fn: symbol()(string)
  is: MPL-mcWETH1
  says: the token's symbol is MPL-mcWETH1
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:96-98) with direct approve at line 60 and no ERC-1271 selector, so PQ-19 fits; no other card."
  claims: "61f632a0121bd3c7fb750c78bd55feac470852d27a3cc0939c2366149ffcdf5b"
related: []
---

## What happens

The MPL-mcWETH1 pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xfff9a1caf78b2e5b0a49355a8637ea78b43fb6c3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (modules/erc20/contracts/ERC20.sol, line 75) builds its digest and recovers the signer on line 96; the recovered address must equal the holder (line 98) before the allowance is set. approve (line 60) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address (a different pool token from the parent card's: this one is MPL-mcWETH1, the parent's MPLdirUSDC1).
- Ruled out: another signed function: no other function in the source recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
