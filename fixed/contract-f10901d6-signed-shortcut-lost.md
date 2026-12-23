---
id: contract-f10901d6-signed-shortcut-lost
format: 2
title: EML DEX pool share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  code: bytecode
  code_url: https://etherscan.io/address/0xf10901d68395036020359c2b64edd25765b7ca9e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool share holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: name()(string)
  is: EML DEX
  says: the pool share token is named EML DEX
  for:
  - what
- id: token0
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: token0()(address)
  is: '0xB87cAfB65951f26816eaE8bDD46f61905fb7Ea05'
  says: the pool's first token is 0xb87c…ea05
  for:
  - what
- id: token1
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: supply
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: totalSupply()(uint256)
  is: '38000000000000'
  says: 'pool shares exist at this address: it is in use here'
  for:
  - what
- id: zero-shares
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 pool share units are locked at the zero address
  for:
  - notes
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf10901d68395036020359c2b64edd25765b7ca9e'
  is: '3800000'
  says: the pool holds 3.8 USDT
  for:
  - notes
- id: typehash
  call: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit typehash is EIP-2612's
  for:
  - what
- id: permit-fn
  selector: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  has: 855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  has: 6001600160a01b038116158015906117095750886001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal to the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-error
  bytecode: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  has: 4465783a20494e56414c49445f5349474e4154555245
  says: 'a failed comparison reverts with ''Dex: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf10901d68395036020359c2b64edd25765b7ca9e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f10901d6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EML DEX pair (unverified Uniswap V2 shape, EML/USDT): permit requires the recovered signer non-zero
    and equal to the holder, no ERC-1271; approve stays open. PQ-19, INFORMATIONAL (re-rated from LOW), candidate
    on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero recovered address equal to the holder (compare, sig-error), no 1271 selector; approve from an account with no balance returns true at the block"
  claims: "03b88edacfd30cabcfa82b414357e8d9ee589ad4661f7e44c195c5c98afa39dc"
related: []
---

## What happens

The EML DEX pool of EML and USDT lets a holder of its pool shares approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf10901d68395036020359c2b64edd25765b7ca9e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xf10901d68395036020359c2b64edd25765b7ca9e#code) is a direct call that sets the caller's own allowance, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (8,773 bytes) and has the selectors of a Uniswap V2 style pair: swap, mint, burn, skim, sync, getReserves, token0, token1, factory and the pool share token functions. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (selector d505accf) increments the holder's nonce, hashes the EIP-2612 permit typehash (the same value PERMIT_TYPEHASH() returns) under the domain separator, and makes a STATICCALL that forwards all remaining gas to recover the signer. The result, masked to 160 bits, must be non-zero and equal to the holder argument; otherwise the code reverts with 'Dex: INVALID_SIGNATURE'. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (095ea7b3) is in the dispatcher beside permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code; its two CALLs are the swap callback and the token transfer, not a signature check.
- Ruled out: a fixed gas amount at the recovery: the call is GAS then STATICCALL, which forwards all remaining gas, so no gas fault.
- Ruled out: an unused contract: the pool share supply is 38,000,000,000,000 base units (1,000 of them locked at the zero address) and the pool holds 3.8 USDT at the block. The dossier's lead of no calls in the 90 days to the block was not read transaction by transaction.
- Ruled out: whose money: the pool's tokens belong to its pool share holders, and no check shows who holds the shares, so whose is left empty.
- Ruled out: a team name: the code is unverified and the factory 0xb0d3fa7b53bc46bc73b18423ff6e15ded8bfe540 names no team, so no project is given.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
