---
id: atoken-3c19d9f2-signed-shortcut-lost
format: 2
title: rUSDT holders whose accounts take real code lose permit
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
  address: '0x3c19d9f2df0e25c077a637692da2337d51daf8b7'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code
  proxy_of: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  copies: 21
  family: 141aaada121736923ee942bc98d9e348
value:
  usd: 4806
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  file: contracts/mainnet/lending/tokenization/AToken.sol
  line: 329
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  file: contracts/mainnet/lending/tokenization/AToken.sol
  line: 349
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  file: contracts/mainnet/lending/tokenization/IncentivizedERC20.sol
  line: 106
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x3c19d9f2df0e25c077a637692da2337d51daf8b7'
  fn: totalSupply()(uint256)
  is: '6475317737'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x3c19d9f2df0e25c077a637692da2337d51daf8b7'
  fn: symbol()(string)
  is: rUSDT
  says: the token's symbol is rUSDT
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover at AToken.sol:349, no isValidSignature in source, and direct approve (IncentivizedERC20.sol:106) stays open: PQ-19 fits."
  claims: "ef27f0331f65637bcae24f32f88f3138043807ec0940a5b9e5fa9be2fecaf061"
related: []
---

## What happens

The rUSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol, line 329) builds its digest and recovers the signer on line 349; the recovered address must equal the holder before the allowance is set. approve (IncentivizedERC20.sol, line 106) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. This address is a proxy whose EIP-1967 implementation is the same AToken code as the parent card's rWETH token; its own state (name, symbol, supply) differs.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation.
- Ruled out: an unused copy: totalSupply() at this address is non-zero at the block (checked).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
