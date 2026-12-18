---
id: atoken-473693ec-signed-shortcut-lost
format: 2
title: rsDAI holders whose accounts take real code lose permit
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
  address: '0x473693ecdad05f5002ff5f63880cfa5901fb50e8'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code
  proxy_of: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  copies: 21
  family: 141aaada121736923ee942bc98d9e348
value:
  usd: 2312
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x473693ecdad05f5002ff5f63880cfa5901fb50e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000030d06a9a992473a6a5d8b54f56bf457fa020794d'
  says: the proxy points at the same implementation as the parent card
  for:
  - notes
- id: name
  call: '0x473693ecdad05f5002ff5f63880cfa5901fb50e8'
  fn: name()(string)
  is: Radiant interest bearing sDAI
  says: the token is Radiant's sDAI receipt token
  for:
  - what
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
  call: '0x473693ecdad05f5002ff5f63880cfa5901fb50e8'
  fn: totalSupply()(uint256)
  is: '3162607032200607247793'
  says: the token has a supply at this address at the block
  for:
  - what
- id: supply-before
  call: '0x473693ecdad05f5002ff5f63880cfa5901fb50e8'
  fn: totalSupply()(uint256)
  is: '3466466571243402135294'
  at: 26000000
  says: the supply was different at block 26,000,000, so it has moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (AToken.sol:349); no ERC-1271 selector in code; direct approve remains (IncentivizedERC20.sol:106); supply is live."
  claims: "bddbba536a2adea36c3f5b55b22babb0c6d5d39f210eb4444fab6e40abcfd4e2"
related: []
---

## What happens

The rsDAI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has a live supply.

## Evidence

- [permit](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol, line 329) builds its digest and recovers the signer on line 349; the recovered address must equal the holder before the allowance is set. approve (IncentivizedERC20.sol, line 106) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() moved between block 26,000,000 and the pinned block, so the token is in use here.
- Ruled out: a different deployment of the parent's code: this proxy points at the same implementation as the parent card (storage check), but it is its own token with its own name and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
