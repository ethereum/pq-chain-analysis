---
id: contract-9cd620ef-rotate-signer-before-migrating
format: 2
title: Coupon payouts stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Coupons fail only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cd620ef47035405de90b536072089e159bf486e'
  code: bytecode
  code_url: https://etherscan.io/address/0x9cd620ef47035405de90b536072089e159bf486e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ad865ba9f06a4bf0063bbbdd9c8e344d8be8ec'
value:
  usd: 344
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the coupon signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x9cd620ef47035405de90b536072089e159bf486e'
  has: 60015afa156101fd575f51600354610785916001600160a01b0390811691161461095756
  says: the claim calls the ecrecover precompile (address 1) with all gas and compares the result with the signer
    in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  bytecode: '0x9cd620ef47035405de90b536072089e159bf486e'
  has: 61038f6109ca565b6001600160a01b031680156103d657600380546001600160a01b031916821790557f
  says: setSigner runs the owner check, rejects the zero address and writes the new signer into slot 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0x9cd620ef47035405de90b536072089e159bf486e'
  has: 5b5f546001600160a01b031633036109dd57565b63118cdaa760e01b
  says: the owner check requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: withdraw-owner
  bytecode: '0x9cd620ef47035405de90b536072089e159bf486e'
  has: 60243590610121826100c6565b6044359161012d6109ca56
  says: withdrawToken runs the owner check before sending the contract's tokens
  for:
  - whose
- id: cancel
  bytecode: '0x9cd620ef47035405de90b536072089e159bf486e'
  has: 600354600435906001600160a01b0316330361050157
  says: cancelCoupon requires the caller to be the signer in slot 3
  for:
  - notes
- id: no-1271
  selector: '0x9cd620ef47035405de90b536072089e159bf486e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - notes
- id: no-upgrade
  selector: '0x9cd620ef47035405de90b536072089e159bf486e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: signer-slot
  call: '0x9cd620ef47035405de90b536072089e159bf486e'
  fn: signer()(address)
  args: []
  is: '0x842d9d611ab16bb888fd96d24db9e0acd2d4209e'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x842d9d611ab16bb888fd96d24db9e0acd2d4209e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: owner-slot
  call: '0x9cd620ef47035405de90b536072089e159bf486e'
  fn: owner()(address)
  args: []
  is: '0x17ad865ba9f06a4bf0063bbbdd9c8e344d8be8ec'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x17ad865ba9f06a4bf0063bbbdd9c8e344d8be8ec'
  min: 208
  says: the owner is an account that has sent 208 transactions
  for:
  - action
  - justification
- id: claim-tx
  tx: '0xec51a316b24b0e57229b6925d452e3658e7f315298ee6f7b3a7bda9e804e3ba7'
  to: '0x9cd620ef47035405de90b536072089e159bf486e'
  ok: true
  says: a coupon claim to this contract succeeded
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cd620ef47035405de90b536072089e159bf486e'
  is: '190377519846174533'
  says: the contract holds about 0.19 WETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9cd620ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified coupon payout contract paying only on coupons ECDSA-signed by the stored signer,
    which the owner (a live key) replaces with setSigner; the signer can already cancel any coupon, so migrating
    takes nothing from coupon holders: INFORMATIONAL under PQ-17 (was LOW). Bytecode, so a candidate. Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via ecrecover (GAS) vs slot 3 signer, no 0x1626ba7e; owner-only setSigner writes slot 3; owner live (208 txs); claim tx calls 0x41a02f65 and succeeded"
  claims: "e3040c60606b9c1ef3cdbaee642f89c13a926ed258a9e1fc3105629b8c3d044c"
related: []
---

## What happens

This contract pays ETH or tokens to holders of coupons that one stored signer key signs with ECDSA; the owner can replace that key. If the signer's account moves to real code, every coupon is refused; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9cd620ef47035405de90b536072089e159bf486e#code) recovers each coupon's signer with ECDSA and requires the stored signer; owner-only setSigner replaces it.
- [A claim](https://etherscan.io/tx/0xec51a316b24b0e57229b6925d452e3658e7f315298ee6f7b3a7bda9e804e3ba7) paid a coupon; the signer key has no code and the contract holds 0.19 WETH.

## Reviewer notes

### Mechanism

Selector 0x41a02f65 (bytes sig, bytes32 coupon, address recipient, uint256 amount, address token, uint256 deadline) takes a reentrancy lock (slot 1), reverts 'Coupon expired' past the deadline and 'Coupon already used' if the coupon id is marked in mapping slot 2, marks it, hashes the fields with the Ethereum signed message prefix, calls the ecrecover precompile with all remaining gas and requires the result to equal the signer in slot 3 ('Invalid signature'). It then sends ETH or the token to the recipient. setSigner (0x6c19e783) is owner-only (slot 0 == caller, else OwnableUnauthorizedAccount), rejects the zero address and writes slot 3. cancelCoupon (0x93f543a8) requires the caller to be the signer and marks a coupon used. withdrawToken and withdrawETH are owner-only. At the block the owner is an EOA with 208 transactions and the signer is an address with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the code, and the only comparison is with slot 3.
- Ruled out: a rated finding for coupons already issued: the signer alone can cancel any coupon with cancelCoupon (caller must be the slot 3 signer), so migrating takes back nothing it could not take back already; a notice.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), not a constant.
- Ruled out: an upgrade path: the code has no upgradeTo function and the tool reads it as not upgradeable.
- Ruled out: a lock of the funds: the owner can withdraw tokens and ETH without any signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
