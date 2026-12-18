---
id: contract-2e236496-signed-shortcut-lost
format: 2
title: VOICE holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e2364966267b5d7d2ce6cd9a9b5bd19d9c7c6a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e2364966267b5d7d2ce6cd9a9b5bd19d9c7c6a9#code
  proxy_of: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  copies: 2
  family: 0f206da4a7238ee8e0e0c59344746ba0
  upgradeable: 'yes'
  admin: '0xc06d0f2ef3d22f10639dcee4b464039223f02f53'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x2e2364966267b5d7d2ce6cd9a9b5bd19d9c7c6a9'
  fn: symbol()(string)
  is: VOICE
  says: the token's symbol is VOICE
  for:
  - what
- id: bysig-sel
  selector: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - justification
  - what
- id: bysig-str
  bytecode: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  has: 476f763a3a64656c656761746542795369673a20696e76616c6964207369676e
  says: delegateBySig reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  has: 6020604051602081039080840390855afa
  says: the signature recovery is a STATICCALL given all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sel
  selector: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  fn: delegate(address)
  says: the code has a direct delegate call
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97'
  has: 20c13b0b
  absent: true
  says: the code never asks an account through legacy ERC-1271
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e236496-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The address is an EIP-1967 proxy to unverified code. Its runtime code has the delegateBySig selector
    (0xc3cda520) with Compound-style revert strings (Gov::delegateBySig: invalid signature / invalid nonce / signature
    expired) and one STATICCALL that forwards all gas, which the decompiler places in the ecrecover path. The direct
    delegate(address) (0x5c19a95c) sets the caller''s delegate without a signature. INFORMATIONAL PQ-19 (was LOW);
    a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy to Compound-style VOICE code: delegateBySig recovers the signer by ecrecover only (no ERC-1271, no permit), and a direct delegate(address) exists, so PQ-19 / INFORMATIONAL fits; all checks and header facts pass."
  claims: "eb3236ac8a0988542000edf98ee6a2067eed66a784889c650109a36a6e3bf598"
related: []
---

## What happens

The VOICE token lets a holder delegate its votes with an ECDSA signature (delegateBySig) or with a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- The [token's code](https://etherscan.io/address/0x889d9a1d55de5009a3b3c42f1e66f392e12a9b97#code) recovers the delegateBySig signer with ECDSA and never asks the signer's account.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code. Its runtime code has the delegateBySig selector (0xc3cda520) with Compound-style revert strings (Gov::delegateBySig: invalid signature / invalid nonce / signature expired) and one STATICCALL that forwards all gas, which the decompiler places in the ecrecover path. The direct delegate(address) (0x5c19a95c) sets the caller's delegate without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: fixed gas: the only STATICCALL is fed GAS, not a constant.
- Ruled out: permit: the permit selector is absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
