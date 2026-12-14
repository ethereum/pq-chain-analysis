---
id: contract-d7ef4da8-signed-shortcut-lost
format: 2
title: OGUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7ef4da8157665bc2ecc99489230d95d1df9f719'
  code: bytecode
  code_url: https://etherscan.io/address/0xd7ef4da8157665bc2ecc99489230d95d1df9f719#code
  proxy_of: '0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: token
  call: '0xd7ef4da8157665bc2ecc99489230d95d1df9f719'
  fn: name()(string)
  is: OGUSD
  says: the proxy is the OGUSD token
  for:
  - what
- id: permit-fn
  selector: '0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ECDSA permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-const
  bytecode: '0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - what
- id: approve-call
  call: '0xd7ef4da8157665bc2ecc99489230d95d1df9f719'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  from: '0x00000000000000000000000000000000000000b2'
  is: 'true'
  says: a direct approve by any holder succeeds at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d7ef4da8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy 0xd7ef4da8 (OGUSD) runs impl with permit(v,r,s) 0xd505accf and approve 0x095ea7b3, no 1626ba7e/0b135d3f in 18,016 bytes; approve call succeeds; no other card."
  claims: "0c8da4721feadc88e468c15bf47f6a0287e21206ca637a8f3c8627d6330a4c39"
related: []
---

## What happens

OGUSD is a token behind a proxy; its permit takes an ECDSA signature and its code holds no ERC-1271 selector. A holder whose account takes real code can no longer sign a permit; approve keeps working. An EIP-7702 delegation keeps working.

## Evidence

- [Implementation code](https://etherscan.io/address/0xcb65734e6cf73bcd52c8074151ee1afb2cb8ed44#code) has permit(v,r,s) and approve, and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code; judged from the deployed bytecode of the implementation (18,016 bytes, named by the proxy's EIP-1967 slot). It has the permit(address,address,uint256,uint256,uint8,bytes32,bytes32) selector, nonces, DOMAIN_SEPARATOR, eip712Domain and approve, and neither 0x1626ba7e nor 0x0b135d3f (its shifted form) appears in it. The permit body was not read, so that it recovers with ecrecover and compares with the owner is inferred from the standard shape; hence the card stays a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A bare implementation: this row's address is the proxy, initialized (slot 0xf0c5...6a00 is 1) with supply and name, so it is in use.
- Ruled out: An ERC-1271 path: no selector 0x1626ba7e or 0x0b135d3f in the code (a scan, not a read of the permit body).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
