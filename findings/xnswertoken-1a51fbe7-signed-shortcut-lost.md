---
id: xnswertoken-1a51fbe7-signed-shortcut-lost
format: 2
title: XnswerToken holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed vote delegation stops for a holder that moves to real code; a direct call still delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  name: XnswerToken
  code: bytecode
  code_url: https://etherscan.io/address/0x1a51fbe705dd09389a7deec65df98507ba5162fb#code
  copies: 3
  family: 602eea450055ce4463f79fba2db2e74f
  upgradeable: 'no'
  admin: '0x5c66587aea90bdae3c249a5bd4cfa4bc1f50ad43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to delegate votes by calling delegate themselves, not by signature.
evidence_level: bytecode
checks:
- id: name
  call: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  fn: name()(string)
  is: XnswerToken
  says: the token names itself XnswerToken on chain
  for:
  - name
  - what
- id: recover
  bytecode: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  has: 0390855afa15801561
  says: the code calls the ecrecover precompile with STATICCALL forwarding all remaining gas
  for:
  - justification
  - what
- id: sig-ok
  call: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cff2011a6822cb77e575d11055e9851ca467eb915cd75253c862bbf6f3c8456194f3d3dc31bd8d7414b7ec35e417ff89bead3f60f604ce0a1676a838df9202132'
  is: 0x
  says: delegateBySig accepts a delegation to 0xdead signed with ECDSA by a fresh key 0xb7b2108f9ef3ed08b0b71f1173c672d994e30133
    (nonce 0)
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Answer::delegateBySig: invalid signature'
  says: delegateBySig rejects a signature that recovers to nothing
  for:
  - evidence-1
- id: direct
  call: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb7b2108f9ef3ed08b0b71f1173c672d994e30133'
  is: 0x
  says: delegate(address) called by the holder itself succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-oz
  bytecode: '0x1a51fbe705dd09389a7deec65df98507ba5162fb'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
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
- who: r-1a51fbe7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified XnswerToken (XNSR; bytecode evidence, candidate): delegateBySig recovers the holder''s
    ECDSA signature with all gas forwarded, and the code has no ERC-1271 selector in either form and no permit.
    A holder can still call delegate directly, shown by calls at the block. A holder whose account takes real code
    loses only the signed delegation: a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s
    LOW). The token has its own supply of about 17,842 XNSR. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover STATICCALL in bytecode; delegateBySig accepts a fresh-key signature and rejects junk with 'invalid signature'; delegate(0xdead) from the holder succeeds; no ERC-1271 selector"
  claims: "b60edd8573901d3144e7596a21f0953b66453c0e22aab01e916a0c35799588e5"
related: []
---

## What happens

XnswerToken lets a holder delegate its votes by calling delegate, or by an ECDSA signature anyone submits to delegateBySig. A holder whose account takes real code loses the signed path; the direct call still works, and an EIP-7702 delegation keeps both.

## Evidence

- The [contract code](https://etherscan.io/address/0x1a51fbe705dd09389a7deec65df98507ba5162fb#code) accepts a delegation signed by a fresh key through delegateBySig and rejects a bad signature.
- The [contract code](https://etherscan.io/address/0x1a51fbe705dd09389a7deec65df98507ba5162fb#code) has no ERC-1271 call, and delegate called by the holder itself succeeds.

## Reviewer notes

### Mechanism

Unverified bytecode with Compound/Sushi-style vote delegation (revert strings 'Answer::delegateBySig: invalid signature', 'invalid nonce', 'signature expired'). delegateBySig (0xc3cda520) builds the EIP-712 digest from DOMAIN_TYPEHASH, keccak(name), chain id and this address, and DELEGATION_TYPEHASH (delegatee, nonce, expiry), recovers the signer with the ecrecover precompile (single STATICCALL at 0x1810, forwarding all remaining gas), requires a non-zero signer, its nonce and the expiry, then delegates the signer's votes. delegate(address) (0x5c19a95c) does the same for msg.sender without a signature. An eth_call at the block with a signature by a fresh key (nonce 0, delegatee 0xdead) returns success; the same with random r,s reverts with 'invalid signature'; delegate(0xdead) from the fresh key's address returns success. Under EIP-8151 a holder whose account has real code recovers to nothing, so delegateBySig reverts for it; delegate stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the shifted 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount: the only STATICCALL in the code (the recovery) forwards GAS, so the change breaks nothing by itself.
- Ruled out: a permit: the code has no permit selector; the only signed function is delegateBySig.
- Ruled out: proxy or upgrade: the tool reads no proxy and upgradeable no, and the code has no DELEGATECALL; the owner at the block is a contract (a staking pool that mints the token).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
