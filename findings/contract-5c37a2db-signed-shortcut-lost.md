---
id: contract-5c37a2db-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c37a2db518af03c86cf67199975916031810ae7'
  code: bytecode
  code_url: https://etherscan.io/address/0x5c37a2db518af03c86cf67199975916031810ae7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - what
- id: no-1271
  selector: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
- id: ec-gas
  bytecode: '0x5c37a2db518af03c86cf67199975916031810ae7'
  has: 60015afa15610ec057
  says: the STATICCALL to the ecrecover precompile forwards all gas and its failure reverts
  for:
  - evidence-1
  - what
- id: bad-sig
  bytecode: '0x5c37a2db518af03c86cf67199975916031810ae7'
  has: 8015159081611ac1575b506120cd565b612c2d565b905073ffffffffffffffffffffffffffffffffffffffff83161438611ab656
  says: the recovered address must be nonzero and equal the owner argument before the internal approve runs
  for:
  - evidence-1
  - justification
  - what
- id: sig-msg
  bytecode: '0x5c37a2db518af03c86cf67199975916031810ae7'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a signature that fails the check reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve-code
  bytecode: '0x5c37a2db518af03c86cf67199975916031810ae7'
  has: 6024359033612c2d56
  says: approve passes CALLER and the amount to the same internal approve, with no signature
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the pair token's total supply is the 1,000-unit minimum liquidity
  for:
  - evidence-2
  - what
- id: zero-lp
  call: '0x5c37a2db518af03c86cf67199975916031810ae7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum liquidity
  for:
  - evidence-2
  - what
- id: code-here-notes
  code: '0x5c37a2db518af03c86cf67199975916031810ae7'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c37a2db, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Refuter agreed. Reader added a code check so the reviewer notes are
    backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and must equal owner (bad-sig, sig-msg, ec-gas, no 1271) while approve takes CALLER unsigned (approve-code, approve-direct true); supply 1000 at 0x0, dormant"
  claims: "da0d5bdd88308e467c9c605e3109972bdc575d0299ef0cfbc958be91e00891a0"
related: []
---

## What happens

This pair token's permit sets an allowance when the ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works. Its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5c37a2db518af03c86cf67199975916031810ae7#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x5c37a2db518af03c86cf67199975916031810ae7#code) total supply is the 1,000-unit minimum liquidity, held by the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair (its creation code builds the EIP-712 domain from the name 'Uniswap V2'; the pair is not claimed to be Uniswap's). permit (0xd505accf, entry pc 0x18ba) requires deadline >= now (UniswapV2: EXPIRED), increments nonces[owner] (slot 4), builds the 0x1901 digest with DOMAIN_SEPARATOR (slot 3) and PERMIT_TYPEHASH 0x6e71edae..., STATICCALLs the ecrecover precompile with all gas (pc 0x1a84-0x1a87), requires recovered != 0 and recovered == owner (pc 0x1aa9-0x1adb), else reverts 'UniswapV2: INVALID_SIGNATURE' (pc 0x20cd), then calls the internal approve (pc 0x2c2d). approve (0x095ea7b3, pc 0x05a6) calls the same internal approve with CALLER and no signature. No ERC-1271 selector (0x1626ba7e) in the runtime code. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: the only supply is the minimum liquidity locked at mint, so no holder can use permit or approve today; the pair is dormant, not closed, since anyone can add liquidity through mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares only with the owner argument after the recovery (pc 0x1ac4-0x1adb) and 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x1a86), so the change in price breaks nothing by itself.
- Ruled out: paths only the address in slot 5 can use (the one initialize checks, 'UniswapV2: FORBIDDEN'): selector 0x9bc5d0ef replaces the address in slot 6 that swap pays to; 0x93754458 toggles a flag in slot 0x11 that, with a per-address mapping in slot 0x10 keyed by tx.origin, gates swap; 0x61132f21 clears and 0x29269f17 reads that mapping; skim (0xbc25cf77) ignores its argument and sends the excess above the reserves to the slot-5 address. factory() returns slot 7, not slot 5. None of these touches permit or approve.
- Ruled out: a second recovery: the code has one call to the precompile (60015afa occurs once); the other STATICCALLs are balanceOf reads on the pair's tokens.
- Ruled out: retirement: no function closes permit; a later mint (0x6a627842) can create holders again, so the pair is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
