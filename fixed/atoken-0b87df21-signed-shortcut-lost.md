---
id: atoken-0b87df21-signed-shortcut-lost
format: 2
title: rLINK holders whose accounts take real code lose permit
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
  address: '0x0b87df21f2e093f779f846fe388d9688c343d5e7'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code
  proxy_of: '0x30d06a9a992473a6a5d8b54f56bf457fa020794d'
  copies: 21
  family: 141aaada121736923ee942bc98d9e348
value:
  usd: 1926
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x0b87df21f2e093f779f846fe388d9688c343d5e7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000030d06a9a992473a6a5d8b54f56bf457fa020794d'
  says: the EIP-1967 implementation slot names the AToken implementation the parent card also runs
  for:
  - notes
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
  - justification
- id: supply
  call: '0x0b87df21f2e093f779f846fe388d9688c343d5e7'
  fn: totalSupply()(uint256)
  is: '209949396820184508072'
  says: the token has a supply at this address
  for:
  - what
- id: supply-earlier
  call: '0x0b87df21f2e093f779f846fe388d9688c343d5e7'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '279450154059299673662'
  says: the supply was different at block 25,000,000, so this address has been used
  for:
  - what
- id: symbol
  call: '0x0b87df21f2e093f779f846fe388d9688c343d5e7'
  fn: symbol()(string)
  is: rLINK
  says: the token's symbol is rLINK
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:349) with no isValidSignature; approve (IncentivizedERC20.sol:106) stays direct, as PQ-19 describes."
  claims: "7461d9ac6d47ce93e42d97582e71fc8dc5dd12c56177c500c42f1d4dd8f15a75"
related: []
---

## What happens

The rLINK token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x30d06a9a992473a6a5d8b54f56bf457fa020794d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy whose implementation (slot read below) is the same AToken code as the parent card's. permit (AToken.sol, lines 329-351) builds its digest and requires the recovered address to equal the holder (line 349) before setting the allowance. approve (IncentivizedERC20.sol, line 106) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation, and permit has no such branch.
- Ruled out: a copy not in use: this token's totalSupply is nonzero at the block and differs from its value at block 25,000,000, so it moved.
- Ruled out: a different product from the parent: this one is rLINK (Radiant), the parent is rWETH; the code is the same implementation, the state is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
