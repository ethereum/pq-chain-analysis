---
id: contract-1dcf4212-signed-shortcut-lost
format: 2
title: Vote-escrowed UB signed delegation stops once an account takes real code
status: candidate
severity: INFORMATIONAL
justification: An account loses only the signed delegation; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x1dcf42120d5ec02730c454f5f13142e285d680a8#code
  proxy_of: '0x12d3a690c47926b90176c442d2867fc1b5416844'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell accounts to delegate with a direct call before they take real code; the signed way stops.
evidence_level: bytecode
checks:
- id: name
  call: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  fn: name()(string)
  is: Vote-escrowed UB
  says: the token's name
  for:
  - what
- id: supply
  call: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  fn: totalSupply()(uint256)
  is: '8713500000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: no-1271
  bytecode: '0x12d3a690c47926b90176c442d2867fc1b5416844'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12d3a690c47926b90176c442d2867fc1b5416844'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sig-fn
  selector: '0x12d3a690c47926b90176c442d2867fc1b5416844'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a delegation by signature function
  for:
  - evidence-1
  - what
- id: delegate-fn
  selector: '0x12d3a690c47926b90176c442d2867fc1b5416844'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - evidence-2
  - what
- id: signed-live
  call: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  data: '0xc3cda520000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff70000000000000000000000000000000000000000000000000000000000000007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cc904fd07f4f3a0da25a472c4890b037978578c8abc8e217149c9ac251bbc4cf8512c9c938d0068542053ce6dbf25fdb587eddfa78e6e4c3bc011be2d3f17874b'
  is: ''
  override:
    '0x1dcf42120d5ec02730c454f5f13142e285d680a8':
      stateDiff:
        '0x53e3f1ba0ab432cf9d0b61570c07b49d1fc8d04838440b62098df78b98da2a87': '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: a delegation signed by a throwaway key succeeds when that key's nonce is the one it signed
  for:
  - what
- id: signed-recovers
  call: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  data: '0xc3cda520000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff70000000000000000000000000000000000000000000000000000000000000007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cc904fd07f4f3a0da25a472c4890b037978578c8abc8e217149c9ac251bbc4cf8512c9c938d0068542053ce6dbf25fdb587eddfa78e6e4c3bc011be2d3f17874b'
  reverts_with: '0x752d88c0000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7'
  says: the same call with no state change reverts naming the signing key and its nonce, so the recovered key is
    the one checked
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x1dcf42120d5ec02730c454f5f13142e285d680a8'
  data: '0x5c19a95c000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: ''
  says: a direct delegate call from an account succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1dcf4212, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only delegation/permit signature (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call still works; unverified code stays a
    candidate at bytecode level; the card states its live or dormant state from guards read; refuter agreed, no
    objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-live and signed-recovers show delegateBySig runs and checks the recovered key's nonce; no-1271 checks show no isValidSignature selector; direct succeeds"
  claims: "46b2297674e4610dc1d36598a668d2196d48e1b74a7f239410abc2650ef17a13"
related: []
---

## What happens

The Vote-escrowed UB token lets an account delegate its votes by ECDSA signature or by a direct call. The signed way names no signer and the code holds no ERC-1271 selector, so an account that takes real code cannot use it; the direct call still works.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x12d3a690c47926b90176c442d2867fc1b5416844#code) holds the signed delegation function and holds neither isValidSignature selector.
- [Implementation bytecode](https://etherscan.io/address/0x12d3a690c47926b90176c442d2867fc1b5416844#code) also holds a direct delegate function, which an account calls itself.

## Reviewer notes

### Mechanism

signed-live: the signed delegation call succeeds when the nonce of the key that signed it is 7, the nonce it signed. signed-recovers: the same call without that one state change reverts with the nonce of that key, so the key recovered from the signature is the one checked. no-1271 and no-1271-legacy: neither selector is in the implementation code. direct: a direct delegate call from an account succeeds. supply: the token has a supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with real code: no-1271 and no-1271-legacy show neither selector in the code; unverified source, so the card stays a candidate.
- Ruled out: a dormant path: supply shows the token has a supply and signed-live shows the signed call runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
