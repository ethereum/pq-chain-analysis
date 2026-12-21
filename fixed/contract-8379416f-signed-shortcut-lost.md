---
id: contract-8379416f-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  code: bytecode
  code_url: https://etherscan.io/address/0x8379416f53582f09385b9456f82d3c0d39645d41#code
  copies: 2
  family: 0c75da8937aeb443c30fd36e1eee0e07
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: recover
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 838052039060015afa15
  says: permit calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 6000511680151590816118b9575b5061246d
  says: the recovered address must be nonzero and equal to the holder, else the INVALID_SIGNATURE revert
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: deadline
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 60c43590611722428210156123d6
  says: 'permit''s first guard is the deadline against the block time (UniswapV2: EXPIRED)'
  for:
  - what
- id: approve-body
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 6024359033612ed4
  says: approve passes the caller as owner to the same allowance routine permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: factory
  call: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: factory()(address)
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: the token reports the Uniswap V2 factory
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: the Uniswap V2 factory lists another address as its WETH/USDT pair
  for:
  - notes
- id: supply
  call: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the share supply is 1000 units
  for:
  - what
- id: zero-bal
  call: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the whole supply
  for:
  - what
- id: permit-set
  bytecode: '0x8379416f53582f09385b9456f82d3c0d39645d41'
  has: 61246d565b612ed4
  says: after the signature check permit jumps to the allowance routine 0x2ed4 that approve also uses
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8379416f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified imitation Uniswap V2 WETH/USDT pool: permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed;
    no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via the only ecrecover call and must match the holder; approve-body shows direct approve uses the same routine; no 1271 selector; deadline only guard, live"
  claims: "c316fef6d4cce84f02116da02abbd900f5ca6e6e9e3aa04d5ca178399a1b9cf8"
related: []
---

## What happens

This WETH/USDT pool share token lets a holder approve a spender by an ECDSA permit or by a direct approve call, and never asks a holder with real code through ERC-1271. Permit is live, with no pause, but only the zero address holds shares.

## Evidence

- [permit](https://etherscan.io/address/0x8379416f53582f09385b9456f82d3c0d39645d41#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x8379416f53582f09385b9456f82d3c0d39645d41#code) sets an allowance for the caller directly, without a signature.

## Reviewer notes

### Mechanism

Unverified code. permit (selector d505accf) checks the deadline (UniswapV2: EXPIRED), increments the holder's nonce, hashes the EIP-712 permit with the Uniswap V2 permit typehash, and makes the code's only call to the ecrecover precompile with all remaining gas; it requires the recovered address to be nonzero and equal to the holder (UniswapV2: INVALID_SIGNATURE), then sets the allowance through the same internal routine approve uses for the caller. The token reports factory 0x5c69bee7 (Uniswap V2), token0 WETH and token1 USDT, but that factory lists another pair for WETH/USDT. Its whole supply of 1000 units sits at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the code holds neither the final nor the legacy isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the only call to the precompile forwards all remaining gas.
- Ruled out: a pause or other guard on permit: besides the signature, permit checks only the deadline before setting the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
