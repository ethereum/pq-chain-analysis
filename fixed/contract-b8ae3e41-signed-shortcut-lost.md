---
id: contract-b8ae3e41-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed delegation call is lost; the holder's own delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20183a308317f7a991819e6d4061096bca79d37b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Delegate with the direct delegate call before moving an account to real code; do not rely on signed delegations.
evidence_level: bytecode
checks:
- id: sigok
  call: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  is: 0x
  says: a signature by a throwaway key with nonce 0 is accepted
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000d10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bda733d75f491a3587024c7bf8376fa1fcfa30bcd461e3c9b3d7ab623c20c04505362785e8fd8deee2ecd48fac810f886060cabafcac4acfb0fb235803c725ed0'
  for:
  - justification
  - what
- id: badnonce
  call: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  reverts_with: 'NASI::delegateBySig: invalid nonce'
  says: the same signature with nonce 1 reverts on the nonce
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000d10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bda733d75f491a3587024c7bf8376fa1fcfa30bcd461e3c9b3d7ab623c20c04505362785e8fd8deee2ecd48fac810f886060cabafcac4acfb0fb235803c725ed0'
  for:
  - what
- id: directok
  call: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  from: '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  is: 0x
  says: the direct delegate call from an account succeeds
  data: '0x5c19a95c00000000000000000000000000000000000000000000000000000000000000d1'
  for:
  - action
  - justification
  - what
- id: selsig
  selector: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the signed delegation selector is in the runtime code
  for:
  - action
  - evidence-1
  - what
- id: no1271
  selector: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - what
- id: no20c1
  selector: '0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb8ae3e41, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sigok accepts a throwaway-key delegateBySig at nonce 0 (live path), badnonce reverts, directok passes, selsig present, both ERC-1271 selectors absent: all claims backed."
  claims: "b72a29e9ddefc0998b12738292266c724076927db9f31635b3464437797fa58e"
related: []
---

## What happens

An ECDSA-signed delegation is accepted when the signature and nonce are right. The signed call names no signer and no ERC-1271 selector appears in the code, so an account that takes real code stops being accepted there; its own delegate call still works.

## Evidence

- [Contract code](https://etherscan.io/address/0xb8ae3e418e02e772df16e6b6ca0714cfaf28073e#code) has the signed delegation selector and not the ERC-1271 selector.

## Reviewer notes

### Mechanism

sigok: a signature by a throwaway key with nonce 0 is accepted; badnonce: nonce 1 reverts. selsig: the signed call's selector is in the code; no1271 and no20c1: neither ERC-1271 selector is. directok: the direct call works from an account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A branch that asks signers with code: no1271 and no20c1 show neither ERC-1271 selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
