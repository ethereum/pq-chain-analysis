---
id: contract-81855b52-signed-shortcut-lost
format: 2
title: Signed delegation stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed delegation fails when recovery returns nothing; a direct one from an account with code works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  code: bytecode
  code_url: https://etherscan.io/address/0x81855b523a02c93b8f554806a260c7820ac1d2da#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa93f1e3e6d3a786c9dcaf888fdacb07f54d272d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: name
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: name()(string)
  is: Planet
  says: the token's name reads Planet
  for:
  - notes
- id: supply
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: totalSupply()(uint256)
  is: '513156729999999999999999491'
  says: total supply is 513156729999999999999999491, so tokens exist
  for:
  - what
- id: slot
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: nonces(address)(uint256)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: 5
  override:
    '0x81855b523a02c93b8f554806a260c7820ac1d2da':
      stateDiff:
        '0x4fa92ed06e7763e5ebf8945557cea43e18160e62db27500946a2b7574eab8dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the override sets a throwaway key's signing counter to 5
  for:
  - what
- id: valid
  says: a delegation signed by that key for counter 5 is accepted (the call does not revert)
  is: []
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xfc235f81a51e6cc09239508c990660936da13bb634a80797a7846cb12828785b'
  - '0x24dab549c49abf7e32cbb1fc0ad02fad99c22c6de61b2eda58ca958fb81b8f68'
  override:
    '0x81855b523a02c93b8f554806a260c7820ac1d2da':
      stateDiff:
        '0x4fa92ed06e7763e5ebf8945557cea43e18160e62db27500946a2b7574eab8dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  for:
  - evidence-1
  - what
- id: flip
  says: 'the same call with only the signature''s recovery byte changed reverts: it recovers another account whose
    counter is not 5'
  reverts_with: invalid nonce
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xfc235f81a51e6cc09239508c990660936da13bb634a80797a7846cb12828785b'
  - '0x24dab549c49abf7e32cbb1fc0ad02fad99c22c6de61b2eda58ca958fb81b8f68'
  override:
    '0x81855b523a02c93b8f554806a260c7820ac1d2da':
      stateDiff:
        '0x4fa92ed06e7763e5ebf8945557cea43e18160e62db27500946a2b7574eab8dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  for:
  - what
- id: zero
  says: the same call with an unrecoverable signature reverts as an invalid signature, which is what a recovery
    that returns nothing gives
  reverts_with: invalid signature
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 29
  - '0xfc235f81a51e6cc09239508c990660936da13bb634a80797a7846cb12828785b'
  - '0x24dab549c49abf7e32cbb1fc0ad02fad99c22c6de61b2eda58ca958fb81b8f68'
  override:
    '0x81855b523a02c93b8f554806a260c7820ac1d2da':
      stateDiff:
        '0x4fa92ed06e7763e5ebf8945557cea43e18160e62db27500946a2b7574eab8dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  for:
  - justification
  - what
- id: direct
  call: '0x81855b523a02c93b8f554806a260c7820ac1d2da'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: []
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account that holds code can delegate by a direct call
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x81855b52, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid/zero/direct checks show delegateBySig accepted for a valid signature, reverting 'invalid signature' on unrecoverable v, while delegate() works from an account with code; supply read shows it live"
  claims: "141231b75ffc2ec4ad0996f95ef96eada2993f9a2ec87a09e74d11bfd0dc0c3c"
related: []
---

## What happens

Tokens exist: total supply reads 513156729999999999999999491. A delegation signed with ECDSA is accepted for a matching signer. When recovery returns nothing the signed call reverts, but a direct delegation from an account with code still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x81855b523a02c93b8f554806a260c7820ac1d2da#code) is not verified; the signed delegation call is accepted for a valid signature.

## Reviewer notes

### Mechanism

slot sets a throwaway key's counter; valid accepts the signature for that counter and flip rejects a changed recovery byte; zero rejects an unrecoverable signature; direct shows the direct call works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: valid runs the signed call on the contract's own code, with only a counter override.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
