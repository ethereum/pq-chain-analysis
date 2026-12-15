---
id: contract-226fb6ef-signed-shortcut-lost
format: 2
title: LP token holders whose accounts take real code would lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  code: bytecode
  code_url: https://etherscan.io/address/0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b#code
  copies: 2
  family: 84ac56a62cb2af4922df5ba2513a2dce
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: ec-call
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 82805260015afa156105d7
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas and reverts if the call fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 73ffffffffffffffffffffffffffffffffffffffff8551169081151591826105cd57
  says: the recovered address is loaded and must be non-zero before it is compared
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq2
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 5b149050388061055c56
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
- id: permit-err
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' error text'
  for:
  - evidence-1
- id: approve-body
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 61195c61220d565b602435903361290856
  says: approve passes the caller as owner to the internal approve that permit also uses
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the total LP supply is 1,000 units
  for:
  - what
- id: opr-gate
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 6009541633146124c856
  says: skim, sync and burn compare the caller with the address in slot 9 and revert with 'OPR' otherwise
  for:
  - notes
- id: redirect
  bytecode: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  has: 5b600182111561256e57506125779173ffffffffffffffffffffffffffffffffffffffff6008541690612aff56
  says: the swap payout helper sends amounts above 1 to the address in slot 8 when its condition holds
  for:
  - notes
- id: burned-min
  call: '0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 'the whole supply is the 1,000-unit minimum locked at the zero address: no holder has liquidity'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-226fb6ef, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "68dc5f0d127e571922cb15508172561aa68fdd98c6b8d7dbf2b64bf430ad2ee4"
related: []
---

## What happens

This pair's LP token can be approved with an ECDSA-signed permit or a direct approve call; a holder whose account takes real code loses permit, while an EIP-7702 delegation keeps working. The pair is dormant: its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x226fb6ef0e10046b83c0847c0a7682137c3e2a1b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (selector d505accf, runtime offset 0x39f) requires the deadline not to have passed, reads and increments the holder's nonce, builds the EIP-712 digest from the stored domain separator and the Permit typehash, and calls the ecrecover precompile at address 1 with all remaining gas (offset 0x531). The recovered address must be non-zero and equal the owner argument (0x53a-0x5d6), else the call reverts with 'UniswapV2: INVALID_SIGNATURE'; on success it sets the allowance through the same internal approve that the direct approve(address,uint256) uses with the caller as owner (0x1955-0x1965). No isValidSignature selector, legacy or final, is in the code, so a holder whose account has real code has no signed path under EIP-8151; it still calls approve itself. Not part of this card: burn, skim and sync revert with 'OPR' unless the caller is the address stored in slot 9 (set by the constructor to the deployer), and swap pays out through a helper that, for a recipient not on a list kept by the slot-8 address and under conditions it reads from the block (base fee, gas left, prevrandao, gas price, chain id, block hashes), sends amounts above 1 to the slot-8 address instead. At the block the LP supply is 1,000 units, all held by the zero address, so no holder has liquidity; name() returns 'Uniswap V2', but the pair's factory was not checked, so the card does not name the project.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: the only call to address 1 is preceded by GAS, so it forwards all remaining gas (one occurrence of 60015afa).
- Ruled out: another signed function: the code calls the precompile once, inside permit; the scanner counts one recovery site.
- Ruled out: a voucher another party holds (PQ-15): the signature is checked in the same call that uses it.
- Ruled out: the operator-only burn, skim and sync and the swap payout redirection are faults of another kind, not effects of EIP-8151; they are described in the mechanism for the reader and are not on the card.
- Ruled out: an uninitialized or unused address: totalSupply is 1,000 and balanceOf(0x0) is 1,000, so the pair was initialized and minted once but holds only the locked minimum; it is filed as dormant, since anyone can still add liquidity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
