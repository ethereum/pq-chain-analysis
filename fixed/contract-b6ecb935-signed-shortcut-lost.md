---
id: contract-b6ecb935-signed-shortcut-lost
format: 2
title: XC-Test Pool token permit is lost for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; approve still works for a holder with code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6ecb9355d696840b484042067ca28f7fe287e90#code
  proxy_of: '0x01ad752949daab60bd427dab66ed1366d1c56fa2'
  copies: 136
  family: 30ea0c0232fe8ff9194deaf96004dc11
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly instead of permit before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  fn: name()(string)
  is: XC-Test Pool 2-USD Coin
  says: the token's name
  for:
  - what
- id: supply
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: permit-ok
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c124546d55281a6d0260f49e8c7c074cb3ae7ff27707a1d7114c1c9cc07d3f72f7ea257527f1a6a38ee578a1258e1033bee124dfa83e170b41ceec4280140f57c'
  is: ''
  says: a valid permit signature from a throwaway owner is accepted
  for:
  - what
- id: permit-bad
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b124546d55281a6d0260f49e8c7c074cb3ae7ff27707a1d7114c1c9cc07d3f72f7ea257527f1a6a38ee578a1258e1033bee124dfa83e170b41ceec4280140f57c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a wrong signature is refused
  for:
  - notes
- id: permit-stub
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b124546d55281a6d0260f49e8c7c074cb3ae7ff27707a1d7114c1c9cc07d3f72f7ea257527f1a6a38ee578a1258e1033bee124dfa83e170b41ceec4280140f57c'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same wrong signature is still refused when the owner has code that answers ERC-1271 with the magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve-code
  call: '0xb6ecb9355d696840b484042067ca28f7fe287e90'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an owner that has code
  for:
  - action
  - justification
  - what
- id: no-erc1271
  selector: '0x01ad752949daab60bd427dab66ed1366d1c56fa2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code behind the token has no ERC-1271 selector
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
- who: r-0xb6ecb935, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-stub reverts 'ERC20Permit: invalid signature' with only owner code changed vs permit-bad; approve-code succeeds; supply 0 states the path is dormant."
  claims: "ae407784d71aaf6b1101b7e0e485536a0b21fd6e779fe6d5679b456eff3d6e82"
related: []
---

## What happens

XC-Test Pool 2-USD Coin lets a holder approve a spender by ECDSA signature or by calling approve. The signature path never asks an account with code through ERC-1271, so such holders lose it; approve still works. Total supply is 0, so no holder exists yet and the signed path is dormant.

## Evidence

- [Token contract](https://etherscan.io/address/0xb6ecb9355d696840b484042067ca28f7fe287e90#code) rejects a bad signature even when its owner has code answering ERC-1271.

## Reviewer notes

### Mechanism

permit-ok: a valid signature by a throwaway owner is accepted. permit-bad and permit-stub: a wrong signature reverts the same way with and without code at the owner that answers the ERC-1271 magic value. no-erc1271: the code behind the token lacks the ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: ERC-1271 for owners with code: permit-stub reverts although the owner's code answers the magic value.
- Ruled out: approve-code: the direct approve works from an owner with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
