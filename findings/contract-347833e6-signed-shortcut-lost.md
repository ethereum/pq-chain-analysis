---
id: contract-347833e6-signed-shortcut-lost
format: 2
title: LP token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7#code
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
  selector: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - notes
- id: typehash
  bytecode: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the permit digest uses the EIP-2612 permit type hash
  for:
  - what
- id: ecrecover-all-gas
  bytecode: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  has: 82805260015afa156105d75773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105cd57
  says: the ecrecover STATICCALL forwards all gas, and the recovered address must be non-zero
  for:
  - evidence-1
  - justification
  - what
- id: recovered-eq-owner
  bytecode: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  has: 5b149050388061055c56
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig-string
  bytecode: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: erc1271-absent
  selector: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: approve-direct
  call: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP token's total supply
  for:
  - evidence-2
  - what
- id: zero-lp
  call: '0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum liquidity sits at the zero address
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-347833e6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "328ed4b7ee89a6f8690903a6cfad73c7004f9e9c1905b45192229365de98a7bf"
related: []
---

## What happens

This pair's LP token permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works. Its only liquidity is the 1,000-unit minimum held at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x347833e602e9793671a2b9ea4d3aa02cdaeb66f7#code) whole supply is the 1,000-unit minimum liquidity, held at the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair; name() returns the constant "Uniswap V2" (pc 0x1a3d). permit (0xd505accf, pc 0x039f) checks the deadline, increments nonces[owner] (slot 4), builds the EIP-712 digest with the 0x1901 prefix, DOMAIN_SEPARATOR (slot 3) and PERMIT_TYPEHASH 0x6e71edae..., STATICCALLs the ecrecover precompile with all gas (pc 0x531-0x534), then requires recovered != 0 and recovered == owner (pc 0x553-0x55f, 0x5cd), else reverts 'UniswapV2: INVALID_SIGNATURE', and calls the internal approve (pc 0x28fc). approve (0x095ea7b3, pc 0x1921) calls the same internal approve with CALLER as owner, no signature. No isValidSignature selector (0x1626ba7e) or code-size branch on the path. token0 is slot 0x0b, token1 slot 0x0c, factory slot 0x0a. Use: the dossier counts no call in the 90 days before the block (not backed by a check, so not on the card).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none; after the recovery it only compares with the owner argument (pc 0x553-0x5d6).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x533), so the price change breaks nothing by itself.
- Ruled out: calling it Uniswap's pair: name() is a constant string; Uniswap's factory getPair was not read, so the card does not say it.
- Ruled out: outside this card: the pair's internal token transfer (pc 0x24ce-0x2593) has a second branch that, depending on a list in mapping slot 7 and conditions on the block and transaction (pc 0x2a04), routes part of a payout to the address in slot 8; the list setter 0x44d931c2 is callable only by the slot-8 address. No signature is involved; the pair's supply is only the 1,000-unit minimum at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
