---
id: contract-5f351e4e-signed-shortcut-lost
format: 2
title: Pair's LP token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder with real code loses the signed permit but still sets allowances by calling approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f351e4ed93b49171af68004532ab13eb6873e13#code
  copies: 2
  family: 6d5beb0d388e9aeb40602e77428204e8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve, not permit, before they move their accounts to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: typehash
  bytecode: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the standard EIP-2612 Permit type hash
  for:
  - what
- id: recover
  bytecode: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: permit reverts with INVALID_SIGNATURE when the recovered address is zero or not the owner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-path
  bytecode: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  has: 33612fad
  says: approve passes the caller (CALLER, then PUSH2 0x2fad) to the internal approve that permit also uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pair's whole LP supply at the block is 1,000 units
  for:
  - what
- id: zero-lp
  call: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the LP units held at the zero address (the 1,000-unit minimum locked at the first mint)
  for:
  - what
- id: code-here-notes
  code: '0x5f351e4ed93b49171af68004532ab13eb6873e13'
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
- who: r-5f351e4e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks settle it: permit recovers via ecrecover and reverts unless owner, no 1271 selector, approve hands CALLER to the same internal approve; supply and zero-address LP read 1000"
  claims: "baa9b4d2d04e1650c9f9fafce804a1edb1f63411759bd0cd1e9725d363ad9c50"
related: []
---

## What happens

This pair's LP token takes an ECDSA-signed permit that sets an allowance. Holders whose accounts take real code lose permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working. At the block its LP supply is the 1,000-unit minimum held at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x5f351e4ed93b49171af68004532ab13eb6873e13#code) recovers the signer with ecrecover and reverts unless it is the owner; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x5f351e4ed93b49171af68004532ab13eb6873e13#code) sets the same allowance for the caller, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) checks the deadline (reverts 'UniswapV2: EXPIRED'), builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae... (keccak of the standard Permit type) and the owner's nonce, calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL at 0x18b6), requires the recovered address to be non-zero and equal to the owner argument (else 'UniswapV2: INVALID_SIGNATURE', at 0x2546), then jumps to the internal approve at 0x2fad, which writes allowance[owner][spender] (slot 2 mapping) and emits Approval. approve (0x095ea7b3) jumps to the same 0x2fad with CALLER as owner (0x5a5). There is no ERC-1271 call (neither 0x1626ba7e nor 0x20c13b0b in the code). Under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts; approve from the account itself still sets the allowance. The other STATICCALLs are token balanceOf reads of the pair code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a gas amount fixed for the recovery: the STATICCALL to 0x01 forwards GAS (0x18b8).
- Ruled out: a signature another party already holds and relies on: a permit only sets an allowance, and the holder can set it with approve, so migrating adds nothing.
- Ruled out: swap (0x022c0d9f) takes a second branch (0x294b) when a check of block and transaction properties (0x263b) holds or the transaction origin is listed in a mapping at storage slot 15 (0x2240); this branch does not reach permit or approve and was not followed further.
- Ruled out: that the pair is Uniswap's: name() reads 'Uniswap V2' in the code, but no factory listing was read, so the card does not name a project.
- Ruled out: other LP holders: totalSupply and balanceOf(0x0) are both 1,000 at the block, so no account holds LP units and no permit has an LP balance to act on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
