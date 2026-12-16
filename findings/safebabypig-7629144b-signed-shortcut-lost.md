---
id: safebabypig-7629144b-signed-shortcut-lost
format: 2
title: SafeBabyPig holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to delegate votes is lost; a holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  name: SafeBabyPig
  code: verified
  code_url: https://etherscan.io/address/0x7629144bc82a1d1934c7b8d43820c105612cca95#code
  copies: 2
  family: f44dd590494806c31cfb545a5f7d4288
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call delegate directly instead of signing a delegation once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  file: SafeBabyPig.sol
  lines:
  - 1585
  - 1589
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover, checks only non-zero signer, nonce and expiry, and delegates
    for that signer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  file: SafeBabyPig.sol
  lines:
  - 1536
  - 1538
  has: return _delegate(msg.sender, delegatee);
  says: delegate makes the same delegation for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigcall
  call: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b8cfe2b723ea4c2f67d32df0447bed3d6ddfce10ed0c7cfbc83747ab739ad39ad665ba9973b698fbd7fddbe8bc95ea60dc08ef6c98e36596c141146b127f37a30'
  is: 0x
  says: a delegateBySig signed by a fresh key (0x0f7ff549…b919, nonce 0, no expiry) succeeds at the block
  for:
  - what
- id: directcall
  call: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0f7ff549d3bdf78a6571e5e754c75de50112b919'
  is: 0x
  says: a direct delegate call from an account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pool
  call: '0x85e7d67e84a6f1d997fc8e18b6f1122d6c51d04c'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '516232700977244223637649222498188'
  - '6283106328153737'
  - '1624534431'
  says: the token's Uniswap pair last updated its reserves at 1624534431 (2021-06-24)
  for:
  - what
- id: pair
  call: '0x7629144bc82a1d1934c7b8d43820c105612cca95'
  fn: uniSwapPair()(address)
  is: '0x85e7d67e84a6f1d997fc8e18b6f1122d6c51d04c'
  says: the token's own trading pair is 0x85e7…d04c
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7629144b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SafeBabyPig: delegateBySig accepts only the holder''s ECDSA signature (no ERC-1271); delegate
    stays open, shown by a call from an account with code. Dormant since 2021, holds $0. LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "5cd7b1ce84e56b264bd00758979813e724418bb8eddd970f4e584915f1cee621"
related: []
---

## What happens

SafeBabyPig lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. Its pool last traded in June 2021.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7629144bc82a1d1934c7b8d43820c105612cca95#code) recovers the signer with ecrecover and asks an account with code no other way.
- [delegate](https://etherscan.io/address/0x7629144bc82a1d1934c7b8d43820c105612cca95#code) lets a holder make the same delegation by a direct call.

## Reviewer notes

### Mechanism

delegateBySig (lines 1549-1590) builds an EIP-712 digest over the delegatee, nonce and expiry, recovers the signer with ecrecover (line 1585), requires a non-zero signer, the signer's next nonce and an unexpired deadline (lines 1586-1588), then calls _delegate for the signer. delegate (lines 1536-1538) calls _delegate for msg.sender, the same act without a signature. There is no ERC-1271 branch, pause flag or role check on either path. At the block a fresh signature from a new key and a direct delegate call both succeed in eth_call. Under EIP-8151 a holder whose account takes real code recovers nothing, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 1585-1589).
- Ruled out: a guard that already closes the signed path: only signer, nonce and expiry checks; a fresh signature succeeds at the block (check sigcall).
- Ruled out: a fixed gas amount for the recovery: the Solidity 0.6.12 ecrecover call forwards the gas available, so no constant below the new price.
- Ruled out: a proxy or another implementation: the tool reads no proxy slots and no DELEGATECALL; the verified source is this address's own.
- Ruled out: a permit: the token has no permit function; delegateBySig is its only recovery.
- Ruled out: the operator's own functions (mint, tax and limit settings) need no signature and are not touched by the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
