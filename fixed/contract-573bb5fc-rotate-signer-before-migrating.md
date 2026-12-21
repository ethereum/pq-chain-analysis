---
id: contract-573bb5fc-rotate-signer-before-migrating
format: 2
title: Admin signing key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the admin account moves to real code; the owner can replace that key beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x573bb5fc2553a51101a6be36a7a605dc3684c3c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7b05f27419a8add8094b68038179a3218ef598'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the admin key with setAdmin before the admin account moves to real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  fn: saleLoanOnMarket(uint256,bytes32,uint8,bytes32,bytes32)
  says: the code dispatches selector 0x7e109c75, the function that recovers the signature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so it never asks a signer with code
  for:
  - what
- id: admin
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  fn: admin()(address)
  is: '0x738C30758b22bCe4EE64d4dd2dc9f0dcCd097229'
  says: admin() returns the key the signature is compared with
  for:
  - justification
  - what
- id: adminslot
  storage: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  slot: 1
  is: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: storage slot 1 holds the admin key
  for:
  - what
- id: admineoa
  code: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  is: empty
  says: the admin account has no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  fn: owner()(address)
  is: '0x9b7b05F27419A8ADD8094B68038179a3218eF598'
  says: owner() returns the account that can call setAdmin
  for:
  - action
  - what
- id: ownereoa
  code: '0x9b7b05f27419a8add8094b68038179a3218ef598'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: setnonowner
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: Not Owner
  says: setAdmin(address) refuses a caller that is not the owner
  for:
  - action
  - justification
  - what
- id: setzero
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b7b05F27419A8ADD8094B68038179a3218eF598'
  reverts_with: Bad Admin
  says: from the owner, the function rejects the zero address as an admin, so it is the admin setter
  for:
  - action
  - justification
  - what
- id: setok
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000001234'
  from: '0x9b7b05F27419A8ADD8094B68038179a3218eF598'
  is: 0x
  says: from the owner, setAdmin with a non-zero address does not revert
  for:
  - action
  - justification
  - what
- id: junk
  call: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  data: '0x7e109c7500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000063000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Bad call
  says: a signature that is not the admin's makes the function revert with Bad call
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x437dfca164bc773ff1f6515597c585823773161eb3c16d070f034aba9c997153'
  to: '0x573bb5fc2553a51101a6be36a7a605dc3684c3c3'
  ok: true
  says: a call to 0x7e109c75 succeeded on 2026-10-20
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-573bb5fc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Admin signing key must be replaced before its account moves to real code. Function 0x7e109c75 recovers
    an ECDSA signature and requires the signer to be the stored admin key. The admin is an ordinary account today;
    the owner can replace it with setAdmin. If it moves to real code its signatures stop counting; an EIP-7702 delegation
    keeps working. Replace the admin key with setAdmin before the admin account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Function 0x7e109c75 recovers an ECDSA signature and requires the signer to be the stored admin key. The admin is an ordinary account today; the owner can replace it with setAdmin. If it moves to real code its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x573bb5fc2553a51101a6be36a7a605dc3684c3c3#code): 0x7e109c75 reverts with "Bad call" for a signature that is not the admin's.
- [A call to 0x7e109c75](https://etherscan.io/tx/0x437dfca164bc773ff1f6515597c585823773161eb3c16d070f034aba9c997153) succeeded on 2026-10-20.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the bytecode and a decompiler's output. Function 0x7e109c75(uint256,bytes32,uint8,bytes32,bytes32) takes a hash and v, r, s, recovers the signer with ecrecover (two code paths, both forwarding all gas) and requires it to equal storage slot 1, which admin() (0xf851a440) returns; otherwise it reverts "Bad call". setAdmin(address) (0x704b6c02) requires msg.sender to equal slot 0 (owner(), reverts "Not Owner"), rejects the zero address ("Bad Admin") and writes slot 1. Both keys are accounts with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the code carries no isValidSignature selector, so it never asks the signer.
- Ruled out: a fixed gas amount (PQ-14): both recoveries forward all remaining gas (GAS before STATICCALL), so no gas figure is fixed in the code.
- Ruled out: unused code or an unset key: the contract is in use (two calls in the 90 days before the block, the last on 2026-10-20) and admin() is set.
- Ruled out: the contract holds no ETH and no priced tokens at the block; the real call moved an Otherdeed token out of it, which this card does not value.
- Ruled out: the signature is checked in the same call that uses it, so it is not a signature held by another party and re-checked later (PQ-15).

### Questions

- No verified source: that setAdmin writes the slot admin() returns, and that no other function writes it, rests on a decompiler's reading of the bytecode. A second reading (verified source or a trace of setAdmin) would settle it.
- Who holds the admin key (0x738c...) is not shown; the owner (0x9b7b...) is a different account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
