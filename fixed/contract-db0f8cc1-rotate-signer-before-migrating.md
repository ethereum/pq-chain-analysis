---
id: contract-db0f8cc1-rotate-signer-before-migrating
format: 2
title: Purchase signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  code: bytecode
  code_url: https://etherscan.io/address/0xdb0f8cc11d9641fbbf37ec1c216cef543810537a#code
  copies: 2
  family: 25134a8442cbb6fd1521aa7e2afb1a3c
  upgradeable: 'no'
value:
  usd: 6721
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sig-vs-slot2
  bytecode: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  has: 5b600254600090611d96906001600160a01b0316
  says: the signature helper loads the signer from slot 2 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  slot: '0x2'
  is: '0x0000000000000000000000004b420c8023dc8cd7fd63a3e9950c470ae0ed94f6'
  says: the stored signer is 0x4b420c8023dc8cd7fd63a3e9950c470ae0ed94f6
  for:
  - what
- id: signer-code
  code: '0x4b420c8023dc8cd7fd63a3e9950c470ae0ed94f6'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: invalid-sig
  call: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x8715f302000000000000000000000000fdf3213bcf8a65a862d28b4a49bd6a69fb0bb277000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000c43353544303341454636393800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c899b9fc8918637dbb1b13a7db6d4dd5e8e3c55d16fdf1c84a4a95e9c9136dc463b0c7ac028c45715857b6c3e3b1ca63995cc398f61fd650580b4aa191aa151d1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID SIGNATURE
  says: a purchase whose signature does not recover the stored signer reverts with INVALID SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: unlocked
  storage: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the purchase lock flag read before the signature check is clear
  for:
  - what
- id: unlock-read
  bytecode: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  has: 5b60095460009060ff161561
  says: the purchase path reads the lock flag from slot 9
  for:
  - notes
- id: owner
  call: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  fn: getCashier()(address)
  is: '0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec'
  says: the owner checked by the setters is 0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec'
  is: 8
  says: the owner has sent transactions
  for:
  - notes
- id: rotate-owner
  call: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  from: '0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec'
  fn: updateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  is: []
  says: updateSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-gate
  call: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  from: '0x1111111111111111111111111111111111111111'
  fn: updateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: NOT OWNER
  says: anyone but the owner gets NOT OWNER
  for:
  - evidence-2
  - justification
  - what
- id: rotate-writes-slot2
  bytecode: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  has: 5b600280546001600160a01b0319166001600160a01b0392909216919091
  says: updateSigner overwrites the signer address in slot 2
  for:
  - action
- id: no-1271
  selector: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: past-purchase
  tx: '0x1b6d78a4937964c4a0a3df43589929bfe9d09b9321eb3c7aa95ed6fd651a3c5d'
  to: '0xdb0f8cc11d9641fbbf37ec1c216cef543810537a'
  ok: true
  says: a signed purchase succeeded at block 14,138,879
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db0f8cc1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. Both purchase functions
    (0x8715f302, 0x0ae49166) compare the ECDSA-recovered address with the one signer in slot 2, with no ERC-1271
    path; the purchase lock is off and sales are below the cap, so the path is open; the owner (no code, 8 transactions)
    can replace the signer with updateSigner. Whose the 3.72 ETH is stays open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover with signer in slot 2 and reverts INVALID SIGNATURE; owner-only updateSigner rewrites slot 2; lock flag slot 9 clear; no ERC-1271 selector"
  claims: "59489c699c92b93083a8ec75983de0c4fe7866e933366d0b73f85b7c5434e13c"
related: []
---

## What happens

This contract accepts a purchase only with a signature recovered with ECDSA that matches one stored signer key. Its purchase lock is off at this block. If the signer's account takes real code, purchases fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xdb0f8cc11d9641fbbf37ec1c216cef543810537a#code) rejects a purchase whose signature does not recover the stored signer with INVALID SIGNATURE.
- The [owner](https://etherscan.io/address/0xb822cc6d35b5d3a0b6e7ab15809ae5a199856cec), an account without code, can call updateSigner; anyone else gets NOT OWNER.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The two purchase functions (selectors 0x8715f302, payable, and 0x0ae49166) first require the lock flag in slot 9 to be clear (offset 0x8e1), check a per-sender counter, then call a helper (offset 0x1d7a) that loads the signer from slot 2 and compares it with the address the ecrecover precompile returns (all gas forwarded, offset 0x28ef); a mismatch reverts with INVALID SIGNATURE. updateSigner (0xa7ecd37e) writes slot 2 (offset 0x1c2b) and is gated on the owner in slot 0 (getCashier), reverting NOT OWNER otherwise. Under EIP-8151 a signer account with real code recovers to nothing, so every purchase reverts until the owner rotates the signer. The signer 0x4b42... has no code and nonce 0 at the block; the owner 0xb822... has no code and nonce 8. The 2022 purchase tx 0x1b6d78a4... succeeded; replaying its calldata from another sender reverts INVALID SIGNATURE, so the signature binds the buyer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before STATICCALL at offset 0x28ee), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the signed path closed: the lock flag in slot 9 is zero and the owner is an account without code that can still call owner-only setters.
- Ruled out: the second address running this code is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
