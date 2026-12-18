---
id: contract-bf39fc2f-signed-shortcut-lost
format: 2
title: Dot Dex Reserve permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the off-chain permit signature is lost; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf39fc2f3b4563229e050db15e6aec18609119c7'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf39fc2f3b4563229e050db15e6aec18609119c7#code
  proxy_of: '0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x52579978331659b74640ac7084291287c4623897'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly instead of signing permits before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbf39fc2f3b4563229e050db15e6aec18609119c7'
  fn: name()(string)
  is: Dot Dex Reserve
  says: the token is named Dot Dex Reserve
  for:
  - what
- id: implslot
  storage: '0xbf39fc2f3b4563229e050db15e6aec18609119c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
- id: permit
  selector: '0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has a permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  fn: approve(address,uint256)
  says: a direct approve exists
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  has: 60015afa
  says: the code calls precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check function in the implementation
  for:
  - evidence-1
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
- who: r-bf39fc2f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): unverified code: permit recovers with the ecrecover
    precompile and no ERC-1271 selector is in the bytecode; stays a candidate at bytecode level.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit(0xd505accf), approve and precompile-1 STATICCALL (60015afa) present in implementation behind EIP-1967 slot; isValidSignature 0x1626ba7e absent; no other card; fits PQ-19."
  claims: "9c0174582c8b7cb6ed30d87a6fd06b31a4e90b5d5f124372ae4a0a84e3d518d0"
related: []
---

## What happens

Dot Dex Reserve is an ERC-20 token with a permit function that recovers the holder's signature with ecrecover. It has no ERC-1271 path, so a holder whose account takes real code can no longer sign permits; an EIP-7702 delegation keeps working. Direct approve calls are unaffected.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x530dcaf32a29d65dd928609baa8e1a7897bf0bb1#code) has permit and calls the ecrecover precompile; the ERC-1271 selector is absent.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode. The proxy (EIP-1967) runs an implementation containing permit(address,address,uint256,uint256,uint8,bytes32,bytes32), one STATICCALL to precompile 0x01 forwarding all gas (PUSH1 1, GAS, STATICCALL), and no isValidSignature selector 0x1626ba7e. approve 0x095ea7b3 is present. Not read: the exact comparison after recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover (PQ-14): the call forwards all gas (bytes 60015afa).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
